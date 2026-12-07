# MPC5748G image. The processor is the full core name.
# Implements: SRS208
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED E200_CPU OR E200_CPU STREQUAL "")
  message(FATAL_ERROR
    "MPC5748G image requires -DE200_CPU=e200z4204n3 or e200z210n3")
endif()
if(NOT E200_CPU STREQUAL "e200z4204n3" AND NOT E200_CPU STREQUAL "e200z210n3")
  message(FATAL_ERROR "MPC5748G image rejects E200_CPU=${E200_CPU}")
endif()

project(mpc5748g NONE)

if(NOT MC OR NOT LD)
  message(FATAL_ERROR "MPC5748G image requires -DMC and -DLD")
endif()

set(START "${CMAKE_CURRENT_LIST_DIR}/start.S")
add_custom_command(
  OUTPUT "${CMAKE_BINARY_DIR}/image.elf"
  COMMAND ${MC} -triple=powerpc-unknown-eabi -mcpu=${E200_CPU}
          -filetype=obj ${START} -o ${CMAKE_BINARY_DIR}/start.o
  COMMAND ${LD} -m elf32ppc -e _start -o ${CMAKE_BINARY_DIR}/image.elf
          ${CMAKE_BINARY_DIR}/start.o
  DEPENDS ${START}
  VERBATIM)
add_custom_target(image ALL DEPENDS "${CMAKE_BINARY_DIR}/image.elf")
