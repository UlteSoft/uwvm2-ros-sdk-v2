//===- WasmAddressSpace.h - Typed linear memories ----------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_TARGETPARSER_WASMADDRESSSPACE_H
#define LLVM_TARGETPARSER_WASMADDRESSSPACE_H

#include <cassert>

namespace llvm::wasm {

// LLVM pointers carry only the Wasm operand. The address space encodes the
// static memory index and the complete per-memory pointer representation.
// Reserve two disjoint ranges that fit in Clang's target address-space field.
inline constexpr unsigned Memory32Base = 0x010000;
inline constexpr unsigned Memory64Base = 0x300000;
inline constexpr unsigned MaxTypedMemoryIndex = 65535;

constexpr unsigned getMemoryAddressSpace(unsigned Index, unsigned Width,
                                         unsigned AdmBits) {
  assert(Index <= MaxTypedMemoryIndex && (Width == 32 || Width == 64) &&
         AdmBits < Width);
  return (Width == 32 ? Memory32Base : Memory64Base) + Index * Width + AdmBits;
}

constexpr bool isTypedMemoryAddressSpace(unsigned AS) {
  return (AS >= Memory32Base && AS < Memory32Base + 65536 * 32) ||
         (AS >= Memory64Base && AS < Memory64Base + 65536 * 64);
}

constexpr unsigned getTypedMemoryPointerWidth(unsigned AS) {
  assert(isTypedMemoryAddressSpace(AS));
  return AS < Memory64Base ? 32 : 64;
}

constexpr unsigned getTypedMemoryIndex(unsigned AS) {
  unsigned Width = getTypedMemoryPointerWidth(AS);
  return (AS - (Width == 32 ? Memory32Base : Memory64Base)) / Width;
}

constexpr unsigned getTypedMemoryAdmBits(unsigned AS) {
  return AS % getTypedMemoryPointerWidth(AS);
}

} // namespace llvm::wasm

#endif
