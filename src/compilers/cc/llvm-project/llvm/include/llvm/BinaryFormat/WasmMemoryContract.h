//===- WasmMemoryContract.h - Relocatable linear memories -------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_BINARYFORMAT_WASMMEMORYCONTRACT_H
#define LLVM_BINARYFORMAT_WASMMEMORYCONTRACT_H

#include "llvm/BinaryFormat/Wasm.h"
#include "llvm/Support/EndianStream.h"
#include "llvm/TargetParser/WasmAddressSpace.h"
#include <algorithm>
#include <cstdint>

namespace llvm::wasm {

// Fixed physical indices keep ordinary ABI loads, data and relocations in
// memory zero. Relocatable links preserve the records until all owners are
// available. One section can contain arbitrarily many concatenated records.
inline constexpr StringLiteral MemoryContractSection = "wasm.memory.types.v1";
enum class MemoryContractKind : uint8_t { Use, Define, Import };
struct MemoryContract {
  MemoryContractKind Kind = MemoryContractKind::Use;
  uint32_t Index = 0;
  uint8_t Width = 32;
  static constexpr uint8_t UnknownAdmBits = 255;
  uint8_t AdmBits = UnknownAdmBits;
  // Source flags: bit 0 selects a tagged owner, bit 1 selects shared memory.
  uint8_t Flags = 0;
  uint8_t PageShift = 16;
  uint64_t Minimum = 0;
  uint64_t Maximum = UINT64_MAX;
  StringRef Module, Field;

  bool isUse() const { return Kind == MemoryContractKind::Use; }
  bool isImport() const { return Kind == MemoryContractKind::Import; }

  const char *validate() const {
    if (Width != 32 && Width != 64)
      return "linear memory address width must be 32 or 64";
    if (Index > MaxTypedMemoryIndex)
      return "linear memory index exceeds the C-family address-space limit";
    if (AdmBits >= Width && !(isUse() && AdmBits == UnknownAdmBits))
      return "ignored-bit count must be smaller than the address width";
    if (Kind != MemoryContractKind::Define && !isImport() && !isUse())
      return "unknown linear memory contract record";
    if ((Flags & ~3) || (Flags & 1 && AdmBits < 4))
      return "invalid linear memory flags or tag geometry";
    if (isUse())
      return nullptr;
    if (!Index)
      return "use linker options to declare ABI memory zero";
    if (PageShift != 0 && PageShift != 16)
      return "linear memory page shift must be 0 or 16";
    if ((Flags & 2) && Maximum == UINT64_MAX)
      return "shared memory requires a maximum";
    unsigned Bits = Width - AdmBits;
    if ((Flags & 1) && Width == 64)
      Bits = std::min(Bits, 48U);
    unsigned Exponent = Bits >= PageShift ? Bits - PageShift : 0;
    uint64_t Bound = Bits < PageShift ? 0
                     : Exponent == 64 ? UINT64_MAX
                                      : uint64_t(1) << Exponent;
    if (Width == 32)
      Bound = std::min<uint64_t>(Bound, UINT32_MAX);
    if (Minimum > Bound ||
        (Maximum != UINT64_MAX && (Maximum < Minimum || Maximum > Bound)))
      return "linear memory limits exceed its address domain";
    return nullptr;
  }

  void write(raw_ostream &OS) const {
    using support::endian::write;
    OS << static_cast<char>(Kind) << static_cast<char>(Width)
       << static_cast<char>(AdmBits) << static_cast<char>(Flags);
    write(OS, Index, endianness::little);
    if (!isUse()) {
      OS << static_cast<char>(PageShift);
      write(OS, Minimum, endianness::little);
      write(OS, Maximum, endianness::little);
      for (StringRef S : {Module, Field}) {
        write(OS, uint32_t(S.size()), endianness::little);
        OS << S;
      }
    }
  }

  WasmLimits limits() const {
    WasmLimits L{};
    L.Flags = (Width == 64 ? WASM_LIMITS_FLAG_IS_64 : 0) |
              (AdmBits ? WASM_LIMITS_FLAG_HAS_ADM : 0) |
              (Flags & 1 ? WASM_LIMITS_FLAG_HAS_MEMTAG : 0) |
              (Flags & 2 ? WASM_LIMITS_FLAG_IS_SHARED : 0) |
              (Maximum != UINT64_MAX ? WASM_LIMITS_FLAG_HAS_MAX : 0) |
              (PageShift != 16 ? WASM_LIMITS_FLAG_HAS_PAGE_SIZE : 0);
    L.AdmBits = AdmBits;
    L.Minimum = Minimum;
    L.Maximum = Maximum;
    L.PageSize = uint32_t(1) << PageShift;
    return L;
  }
};
} // namespace llvm::wasm

#endif
