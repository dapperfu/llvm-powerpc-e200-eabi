# Purpose: Read a 32-bit ELF image's sections and function symbols.
# Rationale: The manifest, integrity, and comparison tools all need the same section bytes.
# Assumptions: The image is ELF32, either endian, with a section header table.
# Constraints: Only section contents and function symbols are read. Program headers are ignored.
"""ELF32 section and function reader for the e200 host tools."""

import struct
from hashlib import sha256


class ElfImage:
    def __init__(self, path):
        self.path = path
        with open(path, "rb") as handle:
            self.blob = handle.read()
        if self.blob[:4] != b"\x7fELF" or self.blob[4] != 1:
            raise ValueError("%s is not ELF32" % path)
        self.endian = "<" if self.blob[5] == 1 else ">"
        self.sections = []
        self.functions = []
        self._parse()

    def _u16(self, offset):
        return struct.unpack_from(self.endian + "H", self.blob, offset)[0]

    def _u32(self, offset):
        return struct.unpack_from(self.endian + "I", self.blob, offset)[0]

    def _parse(self):
        shoff = self._u32(32)
        shentsize = self._u16(46)
        shnum = self._u16(48)
        shstrndx = self._u16(50)
        headers = []
        for index in range(shnum):
            at = shoff + index * shentsize
            headers.append(
                {
                    "name_off": self._u32(at),
                    "addr": self._u32(at + 12),
                    "offset": self._u32(at + 16),
                    "size": self._u32(at + 20),
                    "type": self._u32(at + 4),
                    "link": self._u32(at + 24),
                    "entsize": self._u32(at + 36),
                }
            )
        if shstrndx >= len(headers):
            raise ValueError("missing section name table")
        names = headers[shstrndx]
        name_bytes = self.blob[names["offset"] : names["offset"] + names["size"]]
        for header in headers:
            end = name_bytes.find(b"\x00", header["name_off"])
            header["name"] = name_bytes[header["name_off"] : end].decode("ascii", "replace")
            data = self.blob[header["offset"] : header["offset"] + header["size"]]
            header["data"] = data
            header["sha256"] = sha256(data).hexdigest()
            self.sections.append(header)
        self._functions(headers)

    def _functions(self, headers):
        for header in headers:
            if header["type"] != 2 or header["entsize"] == 0:
                continue
            link = header["link"]
            if link >= len(headers):
                continue
            strtab = headers[link]["data"]
            data = header["data"]
            step = header["entsize"]
            for at in range(0, len(data) - step + 1, step):
                name_off = struct.unpack_from(self.endian + "I", data, at)[0]
                info = data[at + 12]
                if info & 0x0F != 2:
                    continue
                value = struct.unpack_from(self.endian + "I", data, at + 4)[0]
                size = struct.unpack_from(self.endian + "I", data, at + 8)[0]
                end = strtab.find(b"\x00", name_off)
                name = strtab[name_off:end].decode("ascii", "replace")
                self.functions.append({"name": name, "addr": value, "size": size})

    def section(self, name):
        for item in self.sections:
            if item["name"] == name:
                return item
        return None
