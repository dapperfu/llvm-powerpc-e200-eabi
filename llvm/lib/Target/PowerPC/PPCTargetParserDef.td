//===-- PPCTargetParserDef.td - PowerPC TargetParser -------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

include "llvm/Target/TargetSubtarget.td"

include "PPCFeatures.td"

// The TargetParser tables do not use the itineraries or scheduling models,
// which depend on the instruction definitions. Define placeholders for the
// ones referenced by the processor definitions.
def G3Itineraries : ProcessorItineraries<[], [], []>;
def G4Itineraries : ProcessorItineraries<[], [], []>;
def G4PlusItineraries : ProcessorItineraries<[], [], []>;
def G5Model : SchedMachineModel;
def P10Model : SchedMachineModel;
def P7Model : SchedMachineModel;
def P8Model : SchedMachineModel;
def P9Model : SchedMachineModel;
def PPC440Model : SchedMachineModel;
def PPCA2Model : SchedMachineModel;
// Implements: SRS011
def PPCE200Z0Model : SchedMachineModel;
def PPCE200Z4Model : SchedMachineModel;
def PPCE200Z210Model : SchedMachineModel;
def PPCE200Z4201Model : SchedMachineModel;
def PPCE200Z4204Model : SchedMachineModel;
def PPCE200Z4256Model : SchedMachineModel;
def PPCE200Z448Model : SchedMachineModel;
def PPCE200Z6Model : SchedMachineModel;
// Implements: SRS233
def PPCE200Z710Model : SchedMachineModel;
def PPCE200Z7260Model : SchedMachineModel;
def PPCE200Z760Model : SchedMachineModel;
def PPCE500Model : SchedMachineModel;
def PPCE500mcModel : SchedMachineModel;
def PPCE5500Model : SchedMachineModel;

include "PPCProcessors.td"

class Target;
def PPC : Target;
