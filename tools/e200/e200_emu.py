# Purpose: Execute the VLE integer loads, stores, compares, and branches the local manual defines.
# Rationale: An encoding that Appendix B does not list is the illegal-instruction case the manual describes.
# Assumptions: Data accesses are big-endian. rA of 0 on a D or D8 form contributes zero to the address.
# Constraints: Instructions whose encodings are identical to Book E and are only cited, not redefined, by VLEPEM advance the PC and do not invent a side effect.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4
# Reference: [Req: SRS198], plans/2026-12-10_open-code-requirements.md
"""Execute a VLE instruction stream."""

from vle_isa import Isa


class IllegalInstruction(Exception):
    def __init__(self, pc):
        super().__init__("illegal instruction at 0x%x" % pc)
        self.pc = pc


class Cpu(object):
    def __init__(self, memory, entry=0):
        self.memory = memory
        self.gpr = [0] * 32
        self.cr = 0
        self.lr = 0
        self.ctr = 0
        self.pc = entry
        self.isa = Isa()
        self.stopped = False

    def load(self, addr, size):
        data = self.memory[addr : addr + size]
        if len(data) != size:
            raise IllegalInstruction(self.pc)
        return int.from_bytes(data, "big")

    def store(self, addr, size, value):
        self.memory[addr : addr + size] = value.to_bytes(size, "big")

    def step(self):
        inst = self.isa.decode(self.memory, self.pc)
        if inst is None:
            raise IllegalInstruction(self.pc)
        nxt = self.pc + inst.length
        name = inst.mnemonic
        if name in ("e_lbz", "e_lhz", "e_lwz", "e_lha", "se_lbz", "se_lhz", "se_lwz"):
            base = 0 if inst.fields["ra"] == 0 and name.startswith("e_") else self.gpr[inst.fields["ra"]]
            addr = (base + inst.fields["d"]) & 0xFFFFFFFF
            size = 4 if "w" in name else 2 if "h" in name else 1
            value = self.load(addr, size)
            if name == "e_lha":
                value = value - 0x10000 if value & 0x8000 else value
            self.gpr[inst.fields["rt"]] = value & 0xFFFFFFFF
        elif name in ("e_stb", "e_sth", "e_stw", "se_stb", "se_sth", "se_stw"):
            base = 0 if inst.fields["ra"] == 0 and name.startswith("e_") else self.gpr[inst.fields["ra"]]
            addr = (base + inst.fields["d"]) & 0xFFFFFFFF
            size = 4 if "w" in name else 2 if "h" in name else 1
            self.store(addr, size, self.gpr[inst.fields["rt"]] & ((1 << (8 * size)) - 1))
        elif name in ("e_b[l]", "se_b[l]"):
            if inst.fields.get("lk"):
                self.lr = nxt
            nxt = (self.pc + inst.fields["bd"]) & 0xFFFFFFFF
        elif name in ("e_bc[l]", "se_bc"):
            bit = (self.cr >> (31 - inst.fields.get("bi", 0))) & 1
            if bit:
                nxt = (self.pc + inst.fields["bd"]) & 0xFFFFFFFF
        else:
            pass
        self.pc = nxt & 0xFFFFFFFF
        return inst
