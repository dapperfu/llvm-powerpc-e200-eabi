// REQUIRES: powerpc-registered-target
// Verifies: SRS148
// With -g the compiler generates DWARF 4, or DWARF 5 with -gdwarf-5, that
// describes the compilation unit, the functions, the types and the variables
// with their locations, and that the DWARF verifier accepts. Without -g it
// generates no debug information.

struct point {
  int x;
  int y;
};

struct point counter;

int move(int dx) {
  counter.x += dx;
  return counter.x;
}

// RUN: rm -rf %t && mkdir %t
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -O1 -g -c %s -o %t/d4.o
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -O1 -gdwarf-5 -c %s -o %t/d5.o
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -O1 -c %s -o %t/none.o
// RUN: llvm-dwarfdump --verify %t/d4.o | FileCheck %s --check-prefix=VERIFY
// RUN: llvm-dwarfdump --verify %t/d5.o | FileCheck %s --check-prefix=VERIFY
// RUN: llvm-dwarfdump --debug-info %t/d4.o | FileCheck %s --check-prefixes=INFO,V4
// RUN: llvm-dwarfdump --debug-info %t/d5.o | FileCheck %s --check-prefixes=INFO,V5
// RUN: llvm-readelf -S %t/none.o | FileCheck %s --check-prefix=NONE

// VERIFY: No errors.

// V4: format = DWARF32, version = 0x0004
// V5: format = DWARF32, version = 0x0005
// INFO:     DW_TAG_compile_unit
// INFO:       DW_AT_name ("{{.*}}e200-dwarf.c")
// INFO:       DW_TAG_subprogram
// INFO-NEXT:    DW_AT_low_pc (0x00000000)
// INFO-NEXT:    DW_AT_high_pc
// INFO:         DW_AT_name ("move")
// INFO:         DW_AT_decl_line (15)
// INFO:         DW_TAG_formal_parameter
// INFO-NEXT:      DW_AT_location
// INFO-NEXT:      [0x00000000, 0x0000000a): DW_OP_reg3 R3
// INFO-NEXT:      DW_AT_name ("dx")
// INFO:       DW_TAG_variable
// INFO-NEXT:    DW_AT_name ("counter")
// INFO-NEXT:    DW_AT_type ({{.*}} "point")
// INFO:         DW_AT_decl_line (13)
// V4-NEXT:      DW_AT_location (DW_OP_addr 0x0)
// V5-NEXT:      DW_AT_location (DW_OP_addrx 0x1)
// INFO:       DW_TAG_structure_type
// INFO-NEXT:    DW_AT_name ("point")
// INFO-NEXT:    DW_AT_byte_size (0x08)
// INFO:         DW_TAG_member
// INFO-NEXT:      DW_AT_name ("x")
// INFO:           DW_AT_data_member_location (0x00)
// INFO:         DW_TAG_member
// INFO-NEXT:      DW_AT_name ("y")
// INFO:           DW_AT_data_member_location (0x04)

// Call frame information (.debug_frame, IRS038) is emitted without -g; the
// debug information sections are not.
// NONE-NOT: .debug_info
// NONE-NOT: .debug_abbrev
// NONE-NOT: .debug_line
