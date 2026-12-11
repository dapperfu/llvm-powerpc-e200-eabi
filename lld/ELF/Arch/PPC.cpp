//===- PPC.cpp ------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "InputFiles.h"
#include "LinkerScript.h"
#include "OutputSections.h"
#include "RelocScan.h"
#include "SymbolTable.h"
#include "Symbols.h"
#include "SyntheticSections.h"
#include "Target.h"
#include "Thunks.h"
#include "Writer.h"
#include "lld/Common/Memory.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/DenseMap.h"
#include <mutex>

using namespace llvm;
using namespace llvm::support::endian;
using namespace llvm::ELF;
using namespace lld;
using namespace lld::elf;

// Undefine the macro predefined by GCC powerpc32.
#undef PPC

namespace {
/*
 * Purpose: Keep one word per symbol for the embedded small-data address relocations.
 * Rationale: PPCEABI puts the symbol address in .sdata or .sdata2 and relocates the instruction with the offset of that word from the matching base.
 * Assumptions: One word is enough for each symbol in one link, and the addend of these two relocations is zero.
 * Constraints: The section is attached after relocation scanning, because its size is not known when output sections are first built.
 * Reference: e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf, Table 4-2
 * Reference: Req: SRS119, plans/20261210_213234_e200-all-llvm-tools.md
 */
struct SdaPointerSection : SyntheticSection {
  SdaPointerSection(Ctx &ctx, StringRef name)
      : SyntheticSection(ctx, name, SHT_PROGBITS, SHF_ALLOC | SHF_WRITE, 4) {}
  bool isNeeded() const override { return !symbols.empty(); }
  size_t getSize() const override { return symbols.size() * 4; }
  void writeTo(uint8_t *buf) override {
    for (size_t i = 0, n = symbols.size(); i != n; ++i)
      write32(ctx, buf + i * 4, symbols[i]->getVA(ctx));
  }
  uint64_t slotVA(const Symbol &sym) const {
    auto it = index.find(&sym);
    if (it == index.end())
      return 0;
    return getVA(it->second * 4);
  }
  bool contains(const Symbol &sym) const { return index.count(&sym) != 0; }
  void add(Symbol &sym) {
    std::lock_guard<std::mutex> lock(mu);
    if (!index.count(&sym)) {
      index[&sym] = symbols.size();
      symbols.push_back(&sym);
    }
  }
  std::mutex mu;
  SmallVector<Symbol *, 0> symbols;
  DenseMap<const Symbol *, size_t> index;
};

class PPC final : public TargetInfo {
public:
  PPC(Ctx &);
  void initTargetSpecificSections() override;
  void finalizeRelocScan() override;
  RelExpr getRelExpr(RelType type, const Symbol &s,
                     const uint8_t *loc) const override;
  RelType getDynRel(RelType type) const override;
  int64_t getImplicitAddend(const uint8_t *buf, RelType type) const override;
  void writeGotHeader(uint8_t *buf) const override;
  void writePltHeader(uint8_t *buf) const override {
    llvm_unreachable("should call writePPC32GlinkSection() instead");
  }
  void writePlt(uint8_t *buf, const Symbol &sym,
                uint64_t pltEntryAddr) const override {
    llvm_unreachable("should call writePPC32GlinkSection() instead");
  }
  void writeIplt(uint8_t *buf, const Symbol &sym,
                 uint64_t pltEntryAddr) const override;
  void writeGotPlt(uint8_t *buf, const Symbol &s) const override;
  template <class RelTy>
  void scanSectionImpl(InputSectionBase &, Relocs<RelTy>, unsigned shard);
  void scanSection(InputSectionBase &, unsigned shard) override;
  bool needsThunk(RelExpr expr, RelType relocType, const InputFile *file,
                  uint64_t branchAddr, const Symbol &s,
                  int64_t a) const override;
  uint32_t getThunkSectionSpacing() const override;
  bool inBranchRange(RelType type, uint64_t src, uint64_t dst) const override;
  void relocate(uint8_t *loc, const Relocation &rel,
                uint64_t val) const override;
private:
  void relaxTlsGdToIe(uint8_t *loc, const Relocation &rel, uint64_t val) const;
  void relaxTlsGdToLe(uint8_t *loc, const Relocation &rel, uint64_t val) const;
  void relaxTlsLdToLe(uint8_t *loc, const Relocation &rel, uint64_t val) const;
  void relaxTlsIeToLe(uint8_t *loc, const Relocation &rel, uint64_t val) const;
  std::unique_ptr<SdaPointerSection> sdaPointers;
  std::unique_ptr<SdaPointerSection> sda2Pointers;
};

// Used to compute outSecOff of .got2 in each object file. This is needed to
// synthesize PLT entries for PPC32 Secure PLT ABI.
struct Got2Section : SyntheticSection {
  Got2Section(Ctx &ctx)
      : SyntheticSection(ctx, ".got2", SHT_PROGBITS, SHF_ALLOC | SHF_WRITE, 4) {
  }
  bool isNeeded() const override;
  size_t getSize() const override { return 0; }
  void writeTo(uint8_t *buf) override {}
  void finalizeContents() override;
};
} // namespace

static uint16_t lo(uint32_t v) { return v; }
static uint16_t ha(uint32_t v) { return (v + 0x8000) >> 16; }

/*
 * Purpose: Apply the VLE and embedded relocation fields from the two ABI manuals.
 * Rationale: The 32-bit linker rejected types 101-116 and 216-233. The field layouts are the ones the PowerPC object writer emits.
 * Assumptions: The object uses RELA, so the implicit addend is zero. A half16 relocation points at the low 16 bits of a big-endian instruction. Small-data bases are the linker-defined symbols.
 * Constraints: PPC64 is unchanged. VLE branches are range-checked here and do not request thunks. A symbol outside the small-data sections is rejected for the relocations that name those sections.
 * Reference: e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf, Table 2-2, Table 2-4, and Table 2-5
 * Reference: e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf, Table 4-2
 * Reference: Req: SRS117, SRS119, plans/20261210_213234_e200-all-llvm-tools.md
 */
static bool isVleOrEmb(RelType type) {
  return (type >= R_PPC_EMB_NADDR32 && type <= R_PPC_EMB_RELSDA) ||
         (type >= R_PPC_VLE_REL8 && type <= R_PPC_VLE_ADDR20);
}

static int64_t baseVA(Ctx &ctx, StringRef name) {
  Symbol *s = ctx.symtab->find(name);
  if (!s || !s->isDefined())
    return 0;
  return s->getVA(ctx);
}

static bool sectionNamed(const Symbol &sym, ArrayRef<StringRef> names) {
  auto *d = dyn_cast<Defined>(&sym);
  if (!d || !d->section)
    return false;
  StringRef in = d->section->name;
  StringRef out;
  if (OutputSection *os = d->section->getOutputSection())
    out = os->name;
  for (StringRef name : names)
    if (in == name || out == name)
      return true;
  return false;
}

static int64_t outputStart(const Symbol &sym) {
  auto *d = dyn_cast<Defined>(&sym);
  if (!d || !d->section)
    return 0;
  if (OutputSection *os = d->section->getOutputSection())
    return os->addr;
  return 0;
}

// split16a: imm[15:11] in instruction bits 11-15, imm[10:0] in bits 21-31.
// split16d: imm[15:11] in instruction bits 6-10, imm[10:0] in bits 21-31.
static void writeSplit16(Ctx &ctx, uint8_t *loc, uint32_t imm, bool isA) {
  uint32_t insn = read32(ctx, loc);
  uint32_t bits = ((imm & 0xf800) << (isA ? 5 : 10)) | (imm & 0x7ff);
  uint32_t mask = (isA ? 0x001f0000u : 0x03e00000u) | 0x7ffu;
  write32(ctx, loc, (insn & ~mask) | bits);
}

// e_li immediate: bits 17-20, 11-15, and 21-31. Instruction bit 16 stays clear.
static void writeAddr20(Ctx &ctx, uint8_t *loc, uint32_t imm) {
  uint32_t insn = read32(ctx, loc);
  uint32_t bits =
      ((imm & 0xf0000) >> 5) | ((imm & 0xf800) << 5) | (imm & 0x7ff);
  write32(ctx, loc, (insn & ~0x001f7fffu) | bits);
}

static uint8_t *wordAt(uint8_t *loc, uint64_t offset) {
  if (offset & 1)
    return loc - 1;
  if ((offset & 3) == 2)
    return loc - 2;
  return loc;
}

static uint32_t readFromHalf16(Ctx &ctx, const uint8_t *loc) {
  return read32(ctx, ctx.arg.isLE ? loc : loc - 2);
}

static void writeFromHalf16(Ctx &ctx, uint8_t *loc, uint32_t insn) {
  write32(ctx, ctx.arg.isLE ? loc : loc - 2, insn);
}

void elf::writePPC32GlinkSection(Ctx &ctx, uint8_t *buf, size_t numEntries) {
  // Create canonical PLT entries for non-PIE code. Compilers don't generate
  // non-GOT-non-PLT relocations referencing external functions for -fpie/-fPIE.
  uint32_t glink = ctx.in.plt->getVA(); // VA of .glink
  if (!ctx.arg.isPic) {
    for (const Symbol *sym :
         cast<PPC32GlinkSection>(*ctx.in.plt).canonical_plts) {
      writePPC32PltCallStub(ctx, buf, glink, sym->getGotPltVA(ctx), nullptr, 0);
      buf += 16;
      glink += 16;
    }
  }

  // On PPC Secure PLT ABI, bl foo@plt jumps to a call stub, which loads an
  // absolute address from a specific .plt slot (usually called .got.plt on
  // other targets) and jumps there.
  //
  // a) With immediate binding (BIND_NOW), the .plt entry is resolved at load
  // time. The .glink section is not used.
  // b) With lazy binding, the .plt entry points to a `b PLTresolve`
  // instruction in .glink, filled in by PPC::writeGotPlt().

  // Write N `b PLTresolve` first.
  for (size_t i = 0; i != numEntries; ++i)
    write32(ctx, buf + 4 * i, 0x48000000 | 4 * (numEntries - i));
  buf += 4 * numEntries;

  // Then write PLTresolve(), which has two forms: PIC and non-PIC. PLTresolve()
  // computes the PLT index (by computing the distance from the landing b to
  // itself) and calls _dl_runtime_resolve() (in glibc).
  uint32_t got = ctx.in.got->getVA();
  const uint8_t *end = buf + 64;
  if (ctx.arg.isPic) {
    uint32_t afterBcl = 4 * ctx.in.plt->getNumEntries() + 12;
    uint32_t gotBcl = got + 4 - (glink + afterBcl);
    write32(ctx, buf + 0,
            0x3d6b0000 | ha(afterBcl)); // addis r11,r11,1f-glink@ha
    write32(ctx, buf + 4, 0x7c0802a6);  // mflr r0
    write32(ctx, buf + 8, 0x429f0005);  // bcl 20,30,.+4
    write32(ctx, buf + 12,
            0x396b0000 | lo(afterBcl)); // 1: addi r11,r11,1b-glink@l
    write32(ctx, buf + 16, 0x7d8802a6); // mflr r12
    write32(ctx, buf + 20, 0x7c0803a6); // mtlr r0
    write32(ctx, buf + 24, 0x7d6c5850); // sub r11,r11,r12
    write32(ctx, buf + 28, 0x3d8c0000 | ha(gotBcl)); // addis 12,12,GOT+4-1b@ha
    if (ha(gotBcl) == ha(gotBcl + 4)) {
      write32(ctx, buf + 32,
              0x800c0000 | lo(gotBcl)); // lwz r0,r12,GOT+4-1b@l(r12)
      write32(ctx, buf + 36,
              0x818c0000 | lo(gotBcl + 4)); // lwz r12,r12,GOT+8-1b@l(r12)
    } else {
      write32(ctx, buf + 32,
              0x840c0000 | lo(gotBcl));       // lwzu r0,r12,GOT+4-1b@l(r12)
      write32(ctx, buf + 36, 0x818c0000 | 4); // lwz r12,r12,4(r12)
    }
    write32(ctx, buf + 40, 0x7c0903a6); // mtctr 0
    write32(ctx, buf + 44, 0x7c0b5a14); // add r0,11,11
    write32(ctx, buf + 48, 0x7d605a14); // add r11,0,11
    write32(ctx, buf + 52, 0x4e800420); // bctr
    buf += 56;
  } else {
    write32(ctx, buf + 0, 0x3d800000 | ha(got + 4)); // lis     r12,GOT+4@ha
    write32(ctx, buf + 4, 0x3d6b0000 | ha(-glink)); // addis   r11,r11,-glink@ha
    if (ha(got + 4) == ha(got + 8))
      write32(ctx, buf + 8, 0x800c0000 | lo(got + 4)); // lwz r0,GOT+4@l(r12)
    else
      write32(ctx, buf + 8, 0x840c0000 | lo(got + 4)); // lwzu r0,GOT+4@l(r12)
    write32(ctx, buf + 12, 0x396b0000 | lo(-glink)); // addi    r11,r11,-glink@l
    write32(ctx, buf + 16, 0x7c0903a6);              // mtctr   r0
    write32(ctx, buf + 20, 0x7c0b5a14);              // add     r0,r11,r11
    if (ha(got + 4) == ha(got + 8))
      write32(ctx, buf + 24, 0x818c0000 | lo(got + 8)); // lwz r12,GOT+8@l(r12)
    else
      write32(ctx, buf + 24, 0x818c0000 | 4); // lwz r12,4(r12)
    write32(ctx, buf + 28, 0x7d605a14);       // add     r11,r0,r11
    write32(ctx, buf + 32, 0x4e800420);       // bctr
    buf += 36;
  }

  // Pad with nop. They should not be executed.
  for (; buf < end; buf += 4)
    write32(ctx, buf, 0x60000000);
}

PPC::PPC(Ctx &ctx) : TargetInfo(ctx) {
  copyRel = R_PPC_COPY;
  gotRel = R_PPC_GLOB_DAT;
  pltRel = R_PPC_JMP_SLOT;
  relativeRel = R_PPC_RELATIVE;
  iRelativeRel = R_PPC_IRELATIVE;
  symbolicRel = R_PPC_ADDR32;
  gotHeaderEntriesNum = 3;
  gotPltHeaderEntriesNum = 0;
  pltHeaderSize = 0;
  pltEntrySize = 4;
  ipltEntrySize = ctx.arg.isPic ? 32 : 16;

  needsThunks = true;

  tlsModuleIndexRel = R_PPC_DTPMOD32;
  tlsOffsetRel = R_PPC_DTPREL32;
  tlsGotRel = R_PPC_TPREL32;

  defaultMaxPageSize = 65536;
  defaultImageBase = 0x10000000;

  write32(ctx, trapInstr.data(), 0x7fe00008);
}

void PPC::initTargetSpecificSections() {
  ctx.in.ppc32Got2 = std::make_unique<Got2Section>(ctx);
  ctx.inputSections.push_back(ctx.in.ppc32Got2.get());
  sdaPointers = std::make_unique<SdaPointerSection>(ctx, ".sdata");
  sda2Pointers = std::make_unique<SdaPointerSection>(ctx, ".sdata2");
}

void PPC::finalizeRelocScan() {
  auto place = [&](SdaPointerSection *sec) {
    if (!sec || sec->symbols.empty() || sec->parent)
      return;
    OutputSection *os = nullptr;
    bool existed = false;
    for (SectionCommand *cmd : ctx.script->sectionCommands) {
      if (auto *osd = dyn_cast<OutputDesc>(cmd)) {
        if (osd->osec.name == sec->name) {
          os = &osd->osec;
          existed = true;
          break;
        }
      }
    }
    if (!existed) {
      OutputDesc *desc = ctx.script->getOrCreateOutputSection(sec->name);
      os = &desc->osec;
      ctx.script->sectionCommands.push_back(desc);
    }
    if (os->commands.empty() ||
        !isa<InputSectionDescription>(os->commands.back()))
      os->commands.push_back(make<InputSectionDescription>(""));
    auto *isd = cast<InputSectionDescription>(os->commands.back());
    isd->sections.push_back(sec);
    os->commitSection(sec);
    if (!existed)
      os->sortRank = getSectionRank(ctx, *os);
    ctx.inputSections.push_back(sec);
  };
  place(sdaPointers.get());
  place(sda2Pointers.get());
}

void PPC::writeIplt(uint8_t *buf, const Symbol &sym,
                    uint64_t pltEntryAddr) const {
  // In -pie or -shared mode we can't rely on r30 for indirect calls, nor for
  // direct calls with a different TOC base to the resolver.
  writePPC32PltCallStub(ctx, buf, pltEntryAddr, sym.getGotPltVA(ctx), sym.file,
                        std::nullopt);
}

void PPC::writeGotHeader(uint8_t *buf) const {
  // _GLOBAL_OFFSET_TABLE_[0] = _DYNAMIC
  // glibc stores _dl_runtime_resolve in _GLOBAL_OFFSET_TABLE_[1],
  // link_map in _GLOBAL_OFFSET_TABLE_[2].
  write32(ctx, buf, ctx.in.dynamic->getVA());
}

void PPC::writeGotPlt(uint8_t *buf, const Symbol &s) const {
  // Address of the symbol resolver stub in .glink .
  write32(ctx, buf,
          ctx.in.plt->getVA() + ctx.in.plt->headerSize + 4 * s.getPltIdx(ctx));
}

bool PPC::needsThunk(RelExpr expr, RelType type, const InputFile *file,
                     uint64_t branchAddr, const Symbol &s, int64_t a) const {
  if (type != R_PPC_LOCAL24PC && type != R_PPC_REL24 && type != R_PPC_PLTREL24)
    return false;
  if (s.isInPlt(ctx))
    return true;
  if (s.isUndefWeak())
    return false;
  return !PPC::inBranchRange(type, branchAddr, s.getVA(ctx, a));
}

uint32_t PPC::getThunkSectionSpacing() const { return 0x2000000; }

bool PPC::inBranchRange(RelType type, uint64_t src, uint64_t dst) const {
  uint64_t offset = dst - src;
  if (type == R_PPC_LOCAL24PC || type == R_PPC_REL24 || type == R_PPC_PLTREL24)
    return isInt<26>(offset);
  if (type == R_PPC_VLE_REL24)
    return isInt<25>(offset);
  if (type == R_PPC_VLE_REL15)
    return isInt<16>(offset);
  if (type == R_PPC_VLE_REL8)
    return isInt<9>(offset);
  llvm_unreachable("unsupported relocation type used in branch");
}

// Only needed to support relocations used by relocateNonAlloc and
// preprocessRelocs.
RelExpr PPC::getRelExpr(RelType type, const Symbol &s,
                        const uint8_t *loc) const {
  switch (type) {
  case R_PPC_NONE:
    return R_NONE;
  case R_PPC_ADDR32:
    return R_ABS;
  case R_PPC_DTPREL32:
    return R_DTPREL;
  case R_PPC_REL32:
    return R_PC;
  default:
    if (isVleOrEmb(type)) {
      if (type == R_PPC_EMB_MRKREF)
        return R_NONE;
      if (type == R_PPC_VLE_REL8 || type == R_PPC_VLE_REL15 ||
          type == R_PPC_VLE_REL24)
        return R_PC;
      return R_ABS;
    }
    Err(ctx) << getErrorLoc(ctx, loc) << "unknown relocation (" << type.v
             << ") against symbol " << &s;
    return R_NONE;
  }
}

RelType PPC::getDynRel(RelType type) const {
  if (type == R_PPC_ADDR32)
    return type;
  return R_PPC_NONE;
}

int64_t PPC::getImplicitAddend(const uint8_t *buf, RelType type) const {
  switch (type) {
  case R_PPC_NONE:
  case R_PPC_GLOB_DAT:
  case R_PPC_JMP_SLOT:
    return 0;
  case R_PPC_ADDR32:
  case R_PPC_REL32:
  case R_PPC_RELATIVE:
  case R_PPC_IRELATIVE:
  case R_PPC_DTPMOD32:
  case R_PPC_DTPREL32:
  case R_PPC_TPREL32:
    return SignExtend64<32>(read32(ctx, buf));
  default:
    if (isVleOrEmb(type))
      return 0;
    InternalErr(ctx, buf) << "cannot read addend for relocation " << type;
    return 0;
  }
}

template <class RelTy>
void PPC::scanSectionImpl(InputSectionBase &sec, Relocs<RelTy> rels,
                          unsigned shard) {
  RelocScan rs(ctx, &sec, shard);
  sec.relocations.reserve(rels.size());
  for (auto it = rels.begin(); it != rels.end(); ++it) {
    const RelTy &rel = *it;
    uint32_t symIdx = rel.getSymbol(false);
    Symbol &sym = sec.file->getSymbol(symIdx);
    uint64_t offset = rel.r_offset;
    RelType type = rel.getType(false);
    if (sym.isUndefined() && symIdx != 0 &&
        rs.maybeReportUndefined(cast<Undefined>(sym), offset))
      continue;
    int64_t addend = rs.getAddend(rel, type);
    RelExpr expr;
    if (isVleOrEmb(type)) {
      if (type == R_PPC_VLE_REL8 || type == R_PPC_VLE_REL15 ||
          type == R_PPC_VLE_REL24) {
        rs.processR_PC(type, offset, addend, sym);
        continue;
      }
      if (type == R_PPC_EMB_MRKREF)
        continue;
      if (type == R_PPC_EMB_SDAI16 || type == R_PPC_EMB_SDA2I16) {
        if (addend != 0)
          Err(ctx) << getErrorLoc(ctx, sec.content().data() + offset)
                   << "relocation " << type << " against " << &sym
                   << " has a non-zero addend";
        (type == R_PPC_EMB_SDAI16 ? sdaPointers : sda2Pointers)->add(sym);
      }
      rs.process(R_ABS, type, offset, sym, addend);
      continue;
    }
    // Relocation types that only need a RelExpr set `expr` and break out of
    // the switch to reach rs.process(). Types that need special handling
    // (fast-path helpers, TLS) call a handler and use `continue`.
    switch (type) {
    case R_PPC_NONE:
      continue;
    // Absolute relocations:
    case R_PPC_ADDR16_HA:
    case R_PPC_ADDR16_HI:
    case R_PPC_ADDR16_LO:
    case R_PPC_ADDR24:
    case R_PPC_ADDR32:
      expr = R_ABS;
      break;

    // PC-relative relocations:
    case R_PPC_REL14:
    case R_PPC_REL32:
    case R_PPC_REL16_LO:
    case R_PPC_REL16_HI:
    case R_PPC_REL16_HA:
      rs.processR_PC(type, offset, addend, sym);
      continue;

    // GOT-generating relocation:
    case R_PPC_GOT16:
      expr = R_GOT_OFF;
      break;

    // PLT-generating relocations:
    case R_PPC_LOCAL24PC:
    case R_PPC_REL24:
      rs.processR_PLT_PC(type, offset, addend, sym);
      continue;
    case R_PPC_PLTREL24:
      ctx.in.got->hasGotOffRel.store(true, std::memory_order_relaxed);
      if (LLVM_UNLIKELY(sym.isGnuIFunc())) {
        rs.process(RE_PPC32_PLTREL, type, offset, sym, addend);
      } else if (sym.isPreemptible) {
        sym.setFlags(NEEDS_PLT);
        sec.addReloc({RE_PPC32_PLTREL, type, offset, addend, &sym});
      } else {
        // The 0x8000 bit of r_addend selects call stub type; mask it for direct
        // calls.
        addend &= ~0x8000;
        rs.processAux(R_PC, type, offset, sym, addend);
      }
      continue;

    // TLS relocations:

    // TLS LE:
    case R_PPC_TPREL16:
    case R_PPC_TPREL16_HA:
    case R_PPC_TPREL16_LO:
    case R_PPC_TPREL16_HI:
      if (rs.checkTlsLe(offset, sym, type))
        continue;
      expr = R_TPREL;
      break;

    // TLS IE:
    case R_PPC_GOT_TPREL16:
      rs.handleTlsIe(R_GOT_OFF, type, offset, addend, sym);
      continue;
    case R_PPC_TLS:
      if (!ctx.arg.shared && !sym.isPreemptible)
        sec.addReloc({R_TPREL, type, offset, addend, &sym});
      continue;

    // TLS GD:
    case R_PPC_GOT_TLSGD16:
      rs.handleTlsGd(R_TLSGD_GOT, R_GOT_OFF, R_TPREL, type, offset, addend,
                     sym);
      continue;
    case R_PPC_TLSGD:
    case R_PPC_TLSLD:
      if (!ctx.arg.shared) {
        sec.addReloc({sym.isPreemptible ? R_GOT_OFF : R_TPREL, type, offset,
                      addend, &sym});
        ++it; // Skip REL24
      }
      continue;

    // TLS LD:
    case R_PPC_GOT_TLSLD16:
      rs.handleTlsLd(R_TLSLD_GOT, type, offset, addend, sym);
      continue;
    case R_PPC_DTPREL16:
    case R_PPC_DTPREL16_HA:
    case R_PPC_DTPREL16_HI:
    case R_PPC_DTPREL16_LO:
    case R_PPC_DTPREL32:
      sec.addReloc({R_DTPREL, type, offset, addend, &sym});
      continue;

    default:
      Err(ctx) << getErrorLoc(ctx, sec.content().data() + offset)
               << "unknown relocation (" << type.v << ") against symbol "
               << &sym;
      continue;
    }
    rs.process(expr, type, offset, sym, addend);
  }
}

void PPC::scanSection(InputSectionBase &sec, unsigned shard) {
  if (ctx.arg.isLE)
    elf::scanSection1<ELF32LE>(*this, sec, shard);
  else
    elf::scanSection1<ELF32BE>(*this, sec, shard);
}

static std::pair<RelType, uint64_t> fromDTPREL(RelType type, uint64_t val) {
  uint64_t dtpBiasedVal = val - 0x8000;
  switch (type) {
  case R_PPC_DTPREL16:
    return {R_PPC64_ADDR16, dtpBiasedVal};
  case R_PPC_DTPREL16_HA:
    return {R_PPC_ADDR16_HA, dtpBiasedVal};
  case R_PPC_DTPREL16_HI:
    return {R_PPC_ADDR16_HI, dtpBiasedVal};
  case R_PPC_DTPREL16_LO:
    return {R_PPC_ADDR16_LO, dtpBiasedVal};
  case R_PPC_DTPREL32:
    return {R_PPC_ADDR32, dtpBiasedVal};
  default:
    return {type, val};
  }
}

static int64_t placedOffset(Ctx &ctx, uint8_t *loc, const Relocation &rel,
                            uint64_t val, int *reg) {
  const Symbol &sym = *rel.sym;
  if (sectionNamed(sym, {".sdata", ".sbss"})) {
    if (reg)
      *reg = 13;
    return (int64_t)val - baseVA(ctx, "_SDA_BASE_");
  }
  if (sectionNamed(sym, {".sdata2", ".sbss2", ".PPC.EMB.sdata2",
                         ".PPC.EMB.sbss2"})) {
    if (reg)
      *reg = 2;
    return (int64_t)val - baseVA(ctx, "_SDA2_BASE_");
  }
  if (sectionNamed(sym, {".sdata0", ".sbss0", ".PPC.EMB.sdata0",
                         ".PPC.EMB.sbss0"})) {
    if (reg)
      *reg = 0;
    return (int64_t)val;
  }
  Err(ctx) << getErrorLoc(ctx, loc) << "relocation " << rel.type << " against "
           << rel.sym << " is not in a small data section";
  if (reg)
    *reg = 0;
  return (int64_t)val;
}

static void applyVleOrEmb(Ctx &ctx, uint8_t *loc, const Relocation &rel,
                          uint64_t val, SdaPointerSection *sda,
                          SdaPointerSection *sda2) {
  switch (rel.type) {
  case R_PPC_VLE_REL8:
    checkInt(ctx, loc, val, 9, rel);
    checkAlignment(ctx, loc, val, 2, rel);
    write16(ctx, loc, (read16(ctx, loc) & ~0xff) | ((val >> 1) & 0xff));
    break;
  case R_PPC_VLE_REL15: {
    uint32_t mask = 0x0000fffe;
    checkInt(ctx, loc, val, 16, rel);
    checkAlignment(ctx, loc, val, 2, rel);
    write32(ctx, loc, (read32(ctx, loc) & ~mask) | (val & mask));
    break;
  }
  case R_PPC_VLE_REL24: {
    uint32_t mask = 0x01fffffe;
    checkInt(ctx, loc, val, 25, rel);
    checkAlignment(ctx, loc, val, 2, rel);
    write32(ctx, loc, (read32(ctx, loc) & ~mask) | (val & mask));
    break;
  }
  case R_PPC_VLE_LO16A:
    writeSplit16(ctx, loc, lo(val), true);
    break;
  case R_PPC_VLE_LO16D:
    writeSplit16(ctx, loc, lo(val), false);
    break;
  case R_PPC_VLE_HI16A:
    writeSplit16(ctx, loc, val >> 16, true);
    break;
  case R_PPC_VLE_HI16D:
    writeSplit16(ctx, loc, val >> 16, false);
    break;
  case R_PPC_VLE_HA16A:
    writeSplit16(ctx, loc, ha(val), true);
    break;
  case R_PPC_VLE_HA16D:
    writeSplit16(ctx, loc, ha(val), false);
    break;
  case R_PPC_VLE_ADDR20:
    checkInt(ctx, loc, val, 20, rel);
    writeAddr20(ctx, loc, val);
    break;
  case R_PPC_VLE_SDAREL_LO16A:
  case R_PPC_VLE_SDAREL_LO16D:
  case R_PPC_VLE_SDAREL_HI16A:
  case R_PPC_VLE_SDAREL_HI16D:
  case R_PPC_VLE_SDAREL_HA16A:
  case R_PPC_VLE_SDAREL_HA16D: {
    uint32_t x = static_cast<uint32_t>(placedOffset(ctx, loc, rel, val, nullptr));
    uint32_t field = lo(x);
    bool isA = rel.type == R_PPC_VLE_SDAREL_LO16A ||
               rel.type == R_PPC_VLE_SDAREL_HI16A ||
               rel.type == R_PPC_VLE_SDAREL_HA16A;
    if (rel.type == R_PPC_VLE_SDAREL_HI16A ||
        rel.type == R_PPC_VLE_SDAREL_HI16D)
      field = x >> 16;
    else if (rel.type == R_PPC_VLE_SDAREL_HA16A ||
             rel.type == R_PPC_VLE_SDAREL_HA16D)
      field = ha(x);
    writeSplit16(ctx, loc, field, isA);
    break;
  }
  case R_PPC_VLE_SDA21:
  case R_PPC_VLE_SDA21_LO: {
    int reg = 0;
    int64_t off = placedOffset(ctx, loc, rel, val, &reg);
    uint32_t imm = lo(off);
    /*
     * Purpose: Range-check a VLE SDA21 offset only when it is stored as a 16-bit displacement from a non-zero base.
     * Rationale: Table 2-5 stores the low 16 bits and sign-extends them into e_li when the base register is 0. That form is the sdata0 case, and the full address is not required to fit in 16 bits.
     * Assumptions: reg is 13, 2, or 0, chosen from the symbol's small-data section.
     * Constraints: R_PPC_VLE_SDA21_LO stays unchecked because it is defined as #lo. A non-zero base still rejects an offset outside signed 16 bits.
     * Reference: e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf, Table 2-5
     * Reference: Req: SRS117, plans/20261210_213234_e200-all-llvm-tools.md
     */
    if (rel.type == R_PPC_VLE_SDA21 && reg != 0)
      checkInt(ctx, loc, off, 16, rel);
    if (reg == 0) {
      uint32_t insn = (read32(ctx, loc) & 0x03e00000u) | (28u << 26);
      write32(ctx, loc, insn);
      writeAddr20(ctx, loc, (uint32_t)(int16_t)imm);
    } else {
      uint32_t insn = read32(ctx, loc);
      insn = (insn & ~0x001fffffu) | ((uint32_t)reg << 16) | imm;
      write32(ctx, loc, insn);
    }
    break;
  }
  case R_PPC_EMB_NADDR32:
    write32(ctx, loc, (int64_t)rel.addend - (int64_t)rel.sym->getVA(ctx));
    break;
  case R_PPC_EMB_NADDR16: {
    int64_t n = (int64_t)rel.addend - (int64_t)rel.sym->getVA(ctx);
    checkInt(ctx, loc, n, 16, rel);
    write16(ctx, loc, n);
    break;
  }
  case R_PPC_EMB_NADDR16_LO:
  case R_PPC_EMB_NADDR16_HI:
  case R_PPC_EMB_NADDR16_HA: {
    uint32_t n = (int64_t)rel.addend - (int64_t)rel.sym->getVA(ctx);
    uint16_t field = lo(n);
    if (rel.type == R_PPC_EMB_NADDR16_HI)
      field = n >> 16;
    else if (rel.type == R_PPC_EMB_NADDR16_HA)
      field = ha(n);
    write16(ctx, loc, field);
    break;
  }
  case R_PPC_EMB_SDAI16:
  case R_PPC_EMB_SDA2I16: {
    SdaPointerSection *sec = rel.type == R_PPC_EMB_SDAI16 ? sda : sda2;
    StringRef baseName =
        rel.type == R_PPC_EMB_SDAI16 ? "_SDA_BASE_" : "_SDA2_BASE_";
    if (!sec || !sec->contains(*rel.sym)) {
      Err(ctx) << getErrorLoc(ctx, loc) << "relocation " << rel.type
               << " against " << rel.sym << " has no small data slot";
      break;
    }
    int64_t t = (int64_t)sec->slotVA(*rel.sym) - baseVA(ctx, baseName);
    checkInt(ctx, loc, t, 16, rel);
    write16(ctx, loc, t);
    break;
  }
  case R_PPC_EMB_SDA2REL: {
    int64_t u = (int64_t)val - baseVA(ctx, "_SDA2_BASE_");
    checkInt(ctx, loc, u, 16, rel);
    write16(ctx, loc, u);
    break;
  }
  case R_PPC_EMB_SDA21: {
    int reg = 0;
    int64_t off = placedOffset(ctx, loc, rel, val, &reg);
    uint8_t *word = wordAt(loc, rel.offset);
    uint32_t insn = read32(ctx, word);
    insn = (insn & ~0x001f0000u) | ((uint32_t)reg << 16);
    insn = (insn & ~0xffffu) | lo(off);
    write32(ctx, word, insn);
    break;
  }
  case R_PPC_EMB_MRKREF:
    break;
  case R_PPC_EMB_RELSEC16: {
    if (!dyn_cast<Defined>(rel.sym) || !cast<Defined>(rel.sym)->section ||
        !cast<Defined>(rel.sym)->section->getOutputSection()) {
      Err(ctx) << getErrorLoc(ctx, loc) << "relocation " << rel.type
               << " against " << rel.sym << " has no section";
      break;
    }
    int64_t v =
        (int64_t)rel.sym->getVA(ctx) - outputStart(*rel.sym) + rel.addend;
    checkInt(ctx, loc, v, 16, rel);
    write16(ctx, loc, v);
    break;
  }
  case R_PPC_EMB_RELST_LO:
  case R_PPC_EMB_RELST_HI:
  case R_PPC_EMB_RELST_HA: {
    if (!dyn_cast<Defined>(rel.sym) || !cast<Defined>(rel.sym)->section ||
        !cast<Defined>(rel.sym)->section->getOutputSection()) {
      Err(ctx) << getErrorLoc(ctx, loc) << "relocation " << rel.type
               << " against " << rel.sym << " has no section";
      break;
    }
    uint32_t w = outputStart(*rel.sym) + rel.addend;
    uint16_t field = lo(w);
    if (rel.type == R_PPC_EMB_RELST_HI)
      field = w >> 16;
    else if (rel.type == R_PPC_EMB_RELST_HA)
      field = ha(w);
    write16(ctx, loc, field);
    break;
  }
  case R_PPC_EMB_BIT_FLD: {
    uint32_t pos = (uint32_t)rel.addend >> 16;
    uint32_t len = (uint32_t)rel.addend & 0xffff;
    if (len < 1 || len > 32 || pos > 31 || pos + len > 32) {
      Err(ctx) << getErrorLoc(ctx, loc) << "relocation " << rel.type
               << " bit field is outside the 32-bit word";
      break;
    }
    int64_t symVal = rel.sym->getVA(ctx);
    if (symVal != llvm::SignExtend64(symVal, len))
      reportRangeError(ctx, loc, rel, Twine(symVal), llvm::minIntN(len),
                       llvm::maxIntN(len));
    uint32_t shift = 32 - pos - len;
    uint32_t mask =
        len == 32 ? 0xffffffffu : (((1u << len) - 1u) << shift);
    write32(ctx, loc, (read32(ctx, loc) & ~mask) |
                          (((uint32_t)symVal << shift) & mask));
    break;
  }
  case R_PPC_EMB_RELSDA: {
    int64_t off = placedOffset(ctx, loc, rel, val, nullptr);
    checkInt(ctx, loc, off, 16, rel);
    write16(ctx, loc, off);
    break;
  }
  default:
    llvm_unreachable("unknown VLE or embedded relocation");
  }
}

void PPC::relocate(uint8_t *loc, const Relocation &rel, uint64_t val) const {
  RelType newType;
  std::tie(newType, val) = fromDTPREL(rel.type, val);
  if (isVleOrEmb(rel.type)) {
    applyVleOrEmb(ctx, loc, rel, val, sdaPointers.get(), sda2Pointers.get());
    return;
  }
  switch (newType) {
  case R_PPC_ADDR16:
    checkIntUInt(ctx, loc, val, 16, rel);
    write16(ctx, loc, val);
    break;
  case R_PPC_GOT16:
  case R_PPC_TPREL16:
    checkInt(ctx, loc, val, 16, rel);
    write16(ctx, loc, val);
    break;
  case R_PPC_GOT_TLSGD16:
    if (rel.expr == R_TPREL)
      relaxTlsGdToLe(loc, rel, val);
    else if (rel.expr == R_GOT_OFF)
      relaxTlsGdToIe(loc, rel, val);
    else {
      checkInt(ctx, loc, val, 16, rel);
      write16(ctx, loc, val);
    }
    break;
  case R_PPC_GOT_TLSLD16:
    if (rel.expr == R_TPREL)
      relaxTlsLdToLe(loc, rel, val);
    else {
      checkInt(ctx, loc, val, 16, rel);
      write16(ctx, loc, val);
    }
    break;
  case R_PPC_GOT_TPREL16:
    if (rel.expr == R_TPREL)
      relaxTlsIeToLe(loc, rel, val);
    else {
      checkInt(ctx, loc, val, 16, rel);
      write16(ctx, loc, val);
    }
    break;
  case R_PPC_ADDR16_HA:
  case R_PPC_DTPREL16_HA:
  case R_PPC_GOT_TLSGD16_HA:
  case R_PPC_GOT_TLSLD16_HA:
  case R_PPC_GOT_TPREL16_HA:
  case R_PPC_REL16_HA:
  case R_PPC_TPREL16_HA:
    write16(ctx, loc, ha(val));
    break;
  case R_PPC_ADDR16_HI:
  case R_PPC_DTPREL16_HI:
  case R_PPC_GOT_TLSGD16_HI:
  case R_PPC_GOT_TLSLD16_HI:
  case R_PPC_GOT_TPREL16_HI:
  case R_PPC_REL16_HI:
  case R_PPC_TPREL16_HI:
    write16(ctx, loc, val >> 16);
    break;
  case R_PPC_ADDR16_LO:
  case R_PPC_DTPREL16_LO:
  case R_PPC_GOT_TLSGD16_LO:
  case R_PPC_GOT_TLSLD16_LO:
  case R_PPC_GOT_TPREL16_LO:
  case R_PPC_REL16_LO:
  case R_PPC_TPREL16_LO:
    write16(ctx, loc, val);
    break;
  case R_PPC_ADDR32:
  case R_PPC_REL32:
    write32(ctx, loc, val);
    break;
  case R_PPC_REL14: {
    uint32_t mask = 0x0000FFFC;
    checkInt(ctx, loc, val, 16, rel);
    checkAlignment(ctx, loc, val, 4, rel);
    write32(ctx, loc, (read32(ctx, loc) & ~mask) | (val & mask));
    break;
  }
  case R_PPC_ADDR24:
  case R_PPC_REL24:
  case R_PPC_LOCAL24PC:
  case R_PPC_PLTREL24: {
    uint32_t mask = 0x03FFFFFC;
    checkInt(ctx, loc, val, 26, rel);
    checkAlignment(ctx, loc, val, 4, rel);
    write32(ctx, loc, (read32(ctx, loc) & ~mask) | (val & mask));
    break;
  }
  case R_PPC_TLSGD:
    if (rel.expr == R_TPREL)
      relaxTlsGdToLe(loc, rel, val);
    else if (rel.expr == R_GOT_OFF)
      relaxTlsGdToIe(loc, rel, val);
    break;
  case R_PPC_TLSLD:
    if (rel.expr == R_TPREL)
      relaxTlsLdToLe(loc, rel, val);
    break;
  case R_PPC_TLS:
    if (rel.expr == R_TPREL)
      relaxTlsIeToLe(loc, rel, val);
    break;
  default:
    llvm_unreachable("unknown relocation");
  }
}

void PPC::relaxTlsGdToIe(uint8_t *loc, const Relocation &rel,
                         uint64_t val) const {
  switch (rel.type) {
  case R_PPC_GOT_TLSGD16: {
    // addi rT, rA, x@got@tlsgd --> lwz rT, x@got@tprel(rA)
    uint32_t insn = readFromHalf16(ctx, loc);
    writeFromHalf16(ctx, loc, 0x80000000 | (insn & 0x03ff0000));
    relocateNoSym(loc, R_PPC_GOT_TPREL16, val);
    break;
  }
  case R_PPC_TLSGD:
    // bl __tls_get_addr(x@tldgd) --> add r3, r3, r2
    write32(ctx, loc, 0x7c631214);
    break;
  default:
    llvm_unreachable("unsupported relocation for TLS GD to IE relaxation");
  }
}

void PPC::relaxTlsGdToLe(uint8_t *loc, const Relocation &rel,
                         uint64_t val) const {
  switch (rel.type) {
  case R_PPC_GOT_TLSGD16:
    // addi r3, r31, x@got@tlsgd --> addis r3, r2, x@tprel@ha
    writeFromHalf16(ctx, loc, 0x3c620000 | ha(val));
    break;
  case R_PPC_TLSGD:
    // bl __tls_get_addr(x@tldgd) --> add r3, r3, x@tprel@l
    write32(ctx, loc, 0x38630000 | lo(val));
    break;
  default:
    llvm_unreachable("unsupported relocation for TLS GD to LE relaxation");
  }
}

void PPC::relaxTlsLdToLe(uint8_t *loc, const Relocation &rel,
                         uint64_t val) const {
  switch (rel.type) {
  case R_PPC_GOT_TLSLD16:
    // addi r3, rA, x@got@tlsgd --> addis r3, r2, 0
    writeFromHalf16(ctx, loc, 0x3c620000);
    break;
  case R_PPC_TLSLD:
    // r3+x@dtprel computes r3+x-0x8000, while we want it to compute r3+x@tprel
    // = r3+x-0x7000, so add 4096 to r3.
    // bl __tls_get_addr(x@tlsld) --> addi r3, r3, 4096
    write32(ctx, loc, 0x38631000);
    break;
  default:
    llvm_unreachable("unsupported relocation for TLS LD to LE relaxation");
  }
}

void PPC::relaxTlsIeToLe(uint8_t *loc, const Relocation &rel,
                         uint64_t val) const {
  switch (rel.type) {
  case R_PPC_GOT_TPREL16: {
    // lwz rT, x@got@tprel(rA) --> addis rT, r2, x@tprel@ha
    uint32_t rt = readFromHalf16(ctx, loc) & 0x03e00000;
    writeFromHalf16(ctx, loc, 0x3c020000 | rt | ha(val));
    break;
  }
  case R_PPC_TLS: {
    uint32_t insn = read32(ctx, loc);
    if (insn >> 26 != 31)
      ErrAlways(ctx) << "unrecognized instruction for IE to LE R_PPC_TLS";
    // addi rT, rT, x@tls --> addi rT, rT, x@tprel@l
    unsigned secondaryOp = (read32(ctx, loc) & 0x000007fe) >> 1;
    uint32_t dFormOp = getPPCDFormOp(secondaryOp);
    if (dFormOp == 0) { // Expecting a DS-Form instruction.
      dFormOp = getPPCDSFormOp(secondaryOp);
      if (dFormOp == 0)
        ErrAlways(ctx) << "unrecognized instruction for IE to LE R_PPC_TLS";
    }
    write32(ctx, loc, (dFormOp | (insn & 0x03ff0000) | lo(val)));
    break;
  }
  default:
    llvm_unreachable("unsupported relocation for TLS IE to LE relaxation");
  }
}

void elf::setPPCTargetInfo(Ctx &ctx) { ctx.target.reset(new PPC(ctx)); }

bool Got2Section::isNeeded() const {
  for (SectionCommand *cmd : getParent()->commands)
    if (auto *isd = dyn_cast<InputSectionDescription>(cmd))
      for (InputSection *isec : isd->sections)
        if (isec != this)
          return true;
  return false;
}

void Got2Section::finalizeContents() {
  // PPC32 may create multiple GOT sections for -fPIC/-fPIE, one per file in
  // .got2 . This function computes outSecOff of each .got2 to be used in
  // PPC32PltCallStub::writeTo(). The purpose of this empty synthetic section is
  // to collect input sections named ".got2".
  for (SectionCommand *cmd : getParent()->commands)
    if (auto *isd = dyn_cast<InputSectionDescription>(cmd)) {
      for (InputSection *isec : isd->sections) {
        // isec->file may be nullptr for MergeSyntheticSection.
        if (isec != this && isec->file)
          isec->file->ppc32Got2 = isec;
      }
    }
}
