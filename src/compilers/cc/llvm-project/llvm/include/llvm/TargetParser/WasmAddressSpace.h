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

// The default linear memory retains the target ABI width. A pointer into a
// numbered linear memory carries only its offset (including the tag, if any).
// Its address space supplies the static memory immediate at a use site.
enum TypedMemoryAddressSpace : unsigned {
  PlainMemory32 = 200,
  PlainMemory64 = 201,
  TaggedMemory32 = 202,
  TaggedMemory64 = 203,
};

constexpr bool isTypedMemoryAddressSpace(unsigned AS) {
  return AS >= PlainMemory32 && AS <= TaggedMemory64;
}

constexpr unsigned getTypedMemoryIndex(unsigned AS) {
  assert(isTypedMemoryAddressSpace(AS));
  return 1 + AS - PlainMemory32;
}

constexpr unsigned getTypedMemoryPointerWidth(unsigned AS) {
  assert(isTypedMemoryAddressSpace(AS));
  return AS == PlainMemory32 || AS == TaggedMemory32 ? 32 : 64;
}

constexpr unsigned getFixedMemoryWidth(unsigned Index, unsigned DefaultWidth) {
  if (Index == 0)
    return DefaultWidth;
  if (Index > getTypedMemoryIndex(TaggedMemory64))
    return 0;
  return getTypedMemoryPointerWidth(PlainMemory32 + Index - 1);
}

constexpr bool isTaggedMemoryAddressSpace(unsigned AS) {
  return AS == TaggedMemory32 || AS == TaggedMemory64;
}

} // namespace llvm::wasm

#endif
