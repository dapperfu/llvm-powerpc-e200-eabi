#!/usr/bin/env python3
"""Apply FeatureLSP / Bn3 / disassembler / include wiring for LSPAPURM unblock.

Idempotent. Run before building if source edits were lost.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


# Defines must for the e200 target.
def must(cond: bool, msg: str) -> None:
    if not cond:
        raise SystemExit(msg)


# Defines patch features for the e200 target.
def patch_features() -> None:
    p = ROOT / "llvm/lib/Target/PowerPC/PPCFeatures.td"
    t = p.read_text()
    if "def FeatureLSP" not in t:
        needle = 'def FeatureSPE       : SubtargetFeature<"spe","HasSPE", "true",\n                                        "Enable SPE instructions",\n                                        [FeatureHardFloat]>;\n'
        insert = needle + (
            "// Lightweight Signal Processing (LSP) APU. LSPAPURM Rev. 3.\n"
            "// Implements: SRS239\n"
            'def FeatureLSP : SubtargetFeature<"lsp", "HasLSP", "true",\n'
            '                                  "Enable Lightweight Signal Processing (LSP) "\n'
            '                                  "APU instructions">;\n'
        )
        must(needle in t, "FeatureSPE block not found")
        t = t.replace(needle, insert, 1)
    if "def HasLSP" not in t:
        needle = 'def HasSPE  : Predicate<"Subtarget->hasSPE()">,\n              AssemblerPredicate<(all_of FeatureSPE), "spe">;\n'
        insert = needle + (
            "// Implements: SRS239\n"
            'def HasLSP  : Predicate<"Subtarget->hasLSP()">,\n'
            '              AssemblerPredicate<(all_of FeatureLSP), "lsp">;\n'
            "// Implements: SRS240\n"
            'def HasSPEOrLSP : Predicate<"Subtarget->hasSPE() || Subtarget->hasLSP()">,\n'
            "                  AssemblerPredicate<(any_of FeatureSPE, FeatureLSP)>;\n"
        )
        must(needle in t, "HasSPE predicate not found")
        t = t.replace(needle, insert, 1)
    p.write_text(t)
    must("def FeatureLSP" in p.read_text() and "def HasLSP" in p.read_text(), "features verify failed")
    print("OK", p.relative_to(ROOT))


# Defines patch processors for the e200 target.
def patch_processors() -> None:
    p = ROOT / "llvm/lib/Target/PowerPC/PPCProcessors.td"
    t = p.read_text()
    if "FeatureLSP" not in t:
        old = """def : ProcessorModel<"e200z4251n3", PPCE200Z4Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeaturePartwordAtomic, FeatureDNH,
                   FeatureVolatileContext, FeatureVLESC, FeatureMPU,
                   FeatureDecoratedCacheBypass]>;"""
        new = """def : ProcessorModel<"e200z4251n3", PPCE200Z4Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;"""
        must(old in t, "e200z4251n3 model not found")
        t = t.replace(old, new, 1)
        old = """def : ProcessorModel<"e200z425n3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;"""
        new = """def : ProcessorModel<"e200z425n3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// Records the e200 behavior covered by apply lsp wiring.
// [Req: SRS237]

def : ProcessorModel<"e200z425Bn3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;"""
        must(old in t, "e200z425n3 model not found")
        t = t.replace(old, new, 1)
        p.write_text(t)
    must("e200z425Bn3" in p.read_text() and "FeatureLSP" in p.read_text(), "processors verify failed")
    print("OK", p.relative_to(ROOT))


# Defines patch target parser for the e200 target.
def patch_target_parser() -> None:
    p = ROOT / "llvm/include/llvm/TargetParser/PPCTargetParser.def"
    t = p.read_text()
    if 'PPC_CPU("e200z425Bn3"' not in t:
        t = t.replace(
            'PPC_CPU("e200z4251n3",BUILTIN_PPC_UNSUPPORTED,0,BUILTIN_PPC_UNSUPPORTED,0)\n',
            'PPC_CPU("e200z4251n3",BUILTIN_PPC_UNSUPPORTED,0,BUILTIN_PPC_UNSUPPORTED,0)\n'
            "// Implements: SRS237\n"
            "// Implements: SRS238\n"
            'PPC_CPU("e200z425Bn3",BUILTIN_PPC_UNSUPPORTED,0,BUILTIN_PPC_UNSUPPORTED,0)\n',
        )
        p.write_text(t)
    must('PPC_CPU("e200z425Bn3"' in p.read_text(), "def verify failed")
    print("OK", p.relative_to(ROOT))

    p = ROOT / "llvm/lib/TargetParser/PPCTargetParser.cpp"
    t = p.read_text()
    t = t.replace(
        '"supported production application core: e200z710n3; e200z425Bn3 "\n'
        '       "(I/O) is stubbed (LSP encodings unpublished); preproduction "\n'
        '       "e200z720n3 is out of scope"},',
        '"supported production cores: e200z710n3 (application), e200z425Bn3 "\n'
        '       "(I/O); preproduction e200z720n3 is out of scope"},',
    )
    pat = re.compile(
        "\n\\s*// Implements: "
        + "SRS234\n\\s*// Production I/O core on MPC5777M rev 2\\.0; hard-stubbed until LSP\n"
        r"\s*// encodings are published for this tree \(no silent alias\)\.\n"
        r'\s*\{"e200z425Bn3",.*?\},\n'
        r'\s*\{"e200z425bn3",.*?\},',
        re.S,
    )
    t2, n = pat.subn("\n", t, count=1)
    if n == 0 and '{"e200z425Bn3"' in t:
        # Already-updated note but stubs remain with slightly different comments
        pat2 = re.compile(
            r'\n\s*\{"e200z425Bn3",\s*\n\s*"CPU \'e200z425Bn3\'.*?},\n'
            r'\s*\{"e200z425bn3",.*?},',
            re.S,
        )
        t2, n = pat2.subn("\n", t, count=1)
    must(n == 1 or '{"e200z425Bn3"' not in t2, f"Bn3 stub removal n={n}")
    p.write_text(t2)
    must('{"e200z425Bn3"' not in p.read_text(), "parser still stubs Bn3")
    print("OK", p.relative_to(ROOT))


# Defines patch disassembler for the e200 target.
def patch_disassembler() -> None:
    p = ROOT / "llvm/lib/Target/PowerPC/Disassembler/PPCDisassembler.cpp"
    t = p.read_text()
    if "DecoderTableLSP32" in t:
        print("OK", p.relative_to(ROOT), "(already)")
        return
    old = """  if (STI.hasFeature(PPC::FeatureVLE)) {
    DecodeStatus Result =
        decodeInstruction(DecoderTableVLE32, MI, Inst, Address, this, STI);
    if (Result != MCDisassembler::Fail)
      return Result;
    // Other than the VLE instructions, VLE code has only the Book E
    // instructions whose encoding it keeps (VLEPEM 2.2.1 and Table B-3).
    if (!PPC::isVLESharedInstr(Inst))
      return MCDisassembler::Fail;
  }

  if (STI.hasFeature(PPC::FeatureSPE)) {
    DecodeStatus result =
        decodeInstruction(DecoderTableSPE32, MI, Inst, Address, this, STI);
    if (result != MCDisassembler::Fail)
      return result;
    // The rest of primary opcode 4 is Vector (AltiVec) and Legacy Integer
    // Multiply-Accumulate, which share the opcode with SPE and so are not on
    // a core that has it (Power ISA 2.07B, Figure 1 "Category Listing", note
    // 1). Without this, an SPE word the core lacks, such as a vector one on a
    // scalar-only EFPU2 core, would decode as an AltiVec instruction.
    if ((Inst >> 26) == 4)
      return MCDisassembler::Fail;
  }

  return decodeInstruction(DecoderTable32, MI, Inst, Address, this, STI);
}"""
    new = """  if (STI.hasFeature(PPC::FeatureVLE)) {
    DecodeStatus Result =
        decodeInstruction(DecoderTableVLE32, MI, Inst, Address, this, STI);
    if (Result != MCDisassembler::Fail)
      return Result;
    // Other than the VLE instructions, VLE code has only the Book E
    // instructions whose encoding it keeps (VLEPEM 2.2.1 and Table B-3).
    // LSP/SPE opcode 4 may be outside that shared set (Implements: SRS239).
    bool Op4Ext = ((Inst >> 26) == 4) && (STI.hasFeature(PPC::FeatureLSP) ||
                                          STI.hasFeature(PPC::FeatureSPE));
    if (!PPC::isVLESharedInstr(Inst) && !Op4Ext)
      return MCDisassembler::Fail;
  }

  // Records the e200 behavior covered by apply lsp wiring.
  // [Req: SRS239]

  if (STI.hasFeature(PPC::FeatureLSP)) {
    DecodeStatus result =
        decodeInstruction(DecoderTableLSP32, MI, Inst, Address, this, STI);
    if (result != MCDisassembler::Fail)
      return result;
  }

  if (STI.hasFeature(PPC::FeatureSPE)) {
    DecodeStatus result =
        decodeInstruction(DecoderTableSPE32, MI, Inst, Address, this, STI);
    if (result != MCDisassembler::Fail)
      return result;
    if ((Inst >> 26) == 4)
      return MCDisassembler::Fail;
  } else if (STI.hasFeature(PPC::FeatureLSP) && (Inst >> 26) == 4) {
    return MCDisassembler::Fail;
  }

  return decodeInstruction(DecoderTable32, MI, Inst, Address, this, STI);
}"""
    must(old in t, "disassembler getInstruction block not found")
    p.write_text(t.replace(old, new, 1))
    must("DecoderTableLSP32" in p.read_text(), "disassembler verify failed")
    print("OK", p.relative_to(ROOT))


# Defines patch instr info for the e200 target.
def patch_instr_info() -> None:
    p = ROOT / "llvm/lib/Target/PowerPC/PPCInstrInfo.td"
    t = p.read_text()
    if 'include "PPCInstrLSP.td"' not in t:
        must('include "PPCInstrSPE.td"' in t, "SPE include missing")
        t = t.replace(
            'include "PPCInstrSPE.td"\n',
            'include "PPCInstrSPE.td"\ninclude "PPCInstrLSP.td"\n',
            1,
        )
    if "HasSPEOrLSP" not in t:
        t = t.replace(
            'def : InstAlias<"mfspefscr $Rx", (MFSPR gprc:$Rx, 512)>;\n'
            'def : InstAlias<"mtspefscr $Rx", (MTSPR 512, gprc:$Rx)>;\n',
            '// Implements: SRS240\n'
            'def : InstAlias<"mfspefscr $Rx", (MFSPR gprc:$Rx, 512)>,\n'
            "                Requires<[HasSPEOrLSP]>;\n"
            'def : InstAlias<"mtspefscr $Rx", (MTSPR 512, gprc:$Rx)>,\n'
            "                Requires<[HasSPEOrLSP]>;\n",
            1,
        )
    p.write_text(t)
    must('include "PPCInstrLSP.td"' in p.read_text(), "instrinfo verify failed")
    print("OK", p.relative_to(ROOT))

    p64 = ROOT / "llvm/lib/Target/PowerPC/PPCInstr64Bit.td"
    t = p64.read_text()
    if "HasSPEOrLSP" not in t and "mfspefscr" in t:
        t = t.replace(
            'def : InstAlias<"mfspefscr $Rx", (MFSPR8 g8rc:$Rx, 512)>;\n'
            'def : InstAlias<"mtspefscr $Rx", (MTSPR8 512, g8rc:$Rx)>;\n',
            'def : InstAlias<"mfspefscr $Rx", (MFSPR8 g8rc:$Rx, 512)>,\n'
            "                Requires<[HasSPEOrLSP]>;\n"
            'def : InstAlias<"mtspefscr $Rx", (MTSPR8 512, g8rc:$Rx)>,\n'
            "                Requires<[HasSPEOrLSP]>;\n",
            1,
        )
        p64.write_text(t)
    print("OK", p64.relative_to(ROOT))


# Defines patch schedules for the e200 target.
def patch_schedules() -> None:
    for name in (
        "PPCScheduleP7.td",
        "PPCScheduleP8.td",
        "PPCScheduleP9.td",
        "PPCScheduleP10.td",
    ):
        p = ROOT / "llvm/lib/Target/PowerPC" / name
        t = p.read_text()
        if "HasLSP" not in t:
            must("HasSPE, HasVLE" in t, f"{name}: UnsupportedFeatures pattern missing")
            p.write_text(t.replace("HasSPE, HasVLE", "HasSPE, HasLSP, HasVLE", 1))
        print("OK", p.relative_to(ROOT))


# Defines patch clang for the e200 target.
def patch_clang() -> None:
    p = ROOT / "clang/lib/Basic/Targets/PPC.h"
    t = p.read_text()
    if "e200z425Bn3" not in t:
        old = """              .Cases({"e200z0", "e200z0h", "e200z1", "e200z3", "e200z446n3",
                      "e200z448n3", "e200z4d", "e200z4251n3", "e200z425n3",
                      "e200z4256n3", "e200z4204n3", "e200z210n3", "e200z710n3",
                      "e200z759n3", "e200z760", "e200z6", "e200z6vle"},
                     ArchDefineE200)"""
        new = """              .Cases({"e200z0", "e200z0h", "e200z1", "e200z3", "e200z446n3",
                      "e200z448n3", "e200z4d", "e200z4251n3", "e200z425Bn3",
                      "e200z425n3", "e200z4256n3", "e200z4204n3", "e200z210n3",
                      "e200z710n3", "e200z759n3", "e200z760", "e200z6",
                      "e200z6vle"},
                     ArchDefineE200)"""
        must(old in t, "PPC.h Cases not found")
        t = t.replace(old, new, 1)
    if "HasLSP" not in t:
        must(
            "bool HasSPE = false;" in t,
            "PPC.h HasSPE marker missing",
        )
        t = t.replace(
            "bool HasSPE = false;",
            "bool HasSPE = false;\n"
            "  // Lightweight Signal Processing APU (LSPAPURM Rev. 3).\n"
            "  bool HasLSP = false;",
            1,
        )
    p.write_text(t)
    print("OK", p.relative_to(ROOT))

    p = ROOT / "clang/lib/Basic/Targets/PPC.cpp"
    t = p.read_text()
    if 'CPU != "e200z425Bn3"' not in t:
        t = t.replace(
            'CPU != "e200z759n3" && CPU != "e200z425n3" &&',
            'CPU != "e200z759n3" && CPU != "e200z425n3" && CPU != "e200z425Bn3" &&',
            1,
        )
    if 'Feature == "+lsp"' not in t:
        must('Feature == "+vle"' in t, "PPC.cpp +vle feature branch missing")
        t = t.replace(
            '} else if (Feature == "+vle") {\n      HasVLE = true;',
            '} else if (Feature == "+lsp") {\n'
            "      HasLSP = true;\n"
            '    } else if (Feature == "+vle") {\n'
            "      HasVLE = true;",
            1,
        )
    if '.Case("lsp", HasLSP)' not in t:
        must('.Case("spe", HasSPE)' in t, "PPC.cpp hasFeature spe case missing")
        t = t.replace(
            '.Case("spe", HasSPE)\n'
            '      .Case("spe2", HasSPE2)',
            '.Case("spe", HasSPE)\n'
            '      .Case("spe2", HasSPE2)\n'
            '      .Case("lsp", HasLSP)',
            1,
        )
    p.write_text(t)
    print("OK", p.relative_to(ROOT))


# Defines main for the e200 target.
def main() -> int:
    patch_features()
    patch_processors()
    patch_target_parser()
    patch_disassembler()
    patch_instr_info()
    patch_schedules()
    patch_clang()
    print("all wiring applied")
    return 0


if __name__ == "__main__":
    sys.exit(main())
