//===-- wros-wasm-abi.h -----------------------------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// Size-valued positions in the Flang-RT C interface. The compiler's host
// typedefs must not determine their width. The Wasm IR adapter uses the same
// table to bridge the frontend's 64-bit size model to target-width Flang-RT.
//
//===----------------------------------------------------------------------===//
#ifndef FORTRAN_RUNTIME_WROS_WASM_ABI_H_
#define FORTRAN_RUNTIME_WROS_WASM_ABI_H_

#include <cstdint>
#include <string_view>

namespace Fortran::runtime {
enum class WasmABIResult { Fixed, Unsigned, Signed };

struct WasmABIEntry {
  std::string_view name;
  std::uint32_t unsignedParameters;
  std::uint32_t signedParameters;
  WasmABIResult result;
};

inline constexpr WasmABIEntry wasmABI[] = {
    {"_FortranAAllocatableInitCharacter", 0x00, 0x02, WasmABIResult::Fixed},
    {"_FortranAAllocatableInitCharacterForAllocate", 0x00, 0x02, WasmABIResult::Fixed},
    {"_FortranAAllocatableSetBounds", 0x00, 0x0c, WasmABIResult::Fixed},
    {"_FortranAAllocatableSetCoBounds", 0x00, 0x0c, WasmABIResult::Fixed},
    {"_FortranAAllocatableSetDerivedLength", 0x00, 0x04, WasmABIResult::Fixed},
    {"_FortranAAllocatableCheckLengthParameter", 0x00, 0x04, WasmABIResult::Fixed},
    {"_FortranACharacterConcatenateScalar1", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranACharacterCompareScalar1", 0x0c, 0x00, WasmABIResult::Fixed},
    {"_FortranACharacterCompareScalar2", 0x0c, 0x00, WasmABIResult::Fixed},
    {"_FortranACharacterCompareScalar4", 0x0c, 0x00, WasmABIResult::Fixed},
    {"_FortranACharacterAppend1", 0x16, 0x00, WasmABIResult::Unsigned},
    {"_FortranACharacterPad1", 0x06, 0x00, WasmABIResult::Fixed},
    {"_FortranALenTrim1", 0x02, 0x00, WasmABIResult::Unsigned},
    {"_FortranALenTrim2", 0x02, 0x00, WasmABIResult::Unsigned},
    {"_FortranALenTrim4", 0x02, 0x00, WasmABIResult::Unsigned},
    {"_FortranAIndex1", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAIndex2", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAIndex4", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAScan1", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAScan2", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAScan4", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAVerify1", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAVerify2", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAVerify4", 0x0a, 0x00, WasmABIResult::Unsigned},
    {"_FortranASplit1", 0x1a, 0x00, WasmABIResult::Unsigned},
    {"_FortranASplit2", 0x1a, 0x00, WasmABIResult::Unsigned},
    {"_FortranASplit4", 0x1a, 0x00, WasmABIResult::Unsigned},
    {"_FortranAPutEnv", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAUnlink", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAGetModesTypeSize", 0x00, 0x00, WasmABIResult::Unsigned},
    {"_FortranAGetStatusTypeSize", 0x00, 0x00, WasmABIResult::Unsigned},
    {"_FortranAFree", 0x00, 0x01, WasmABIResult::Fixed},
    {"_FortranAMalloc", 0x01, 0x00, WasmABIResult::Signed},
    {"_FortranAioBeginInternalArrayListOutput", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalArrayListInput", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalArrayFormattedOutput", 0x24, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalArrayFormattedInput", 0x24, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalListOutput", 0x0a, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalListInput", 0x0a, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalFormattedOutput", 0x4a, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInternalFormattedInput", 0x4a, 0x00, WasmABIResult::Fixed},
    {"_FortranAioCheckUnitNumberInRange64", 0x08, 0x00, WasmABIResult::Fixed},
    {"_FortranAioCheckUnitNumberInRange128", 0x08, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginExternalFormattedOutput", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginExternalFormattedInput", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAioBeginInquireFile", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetAsynchronous", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetAdvance", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetBlank", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetDecimal", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetDelim", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetPad", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetRound", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetSign", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetLeadingZero", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioOutputCharacter", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioOutputAscii", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioInputCharacter", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioInputAscii", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetAccess", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetAction", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetCarriagecontrol", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetConvert", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetEncoding", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetForm", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetPosition", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetRecl", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetStatus", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioSetFile", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioGetSize", 0x00, 0x00, WasmABIResult::Unsigned},
    {"_FortranAioGetIoLength", 0x00, 0x00, WasmABIResult::Unsigned},
    {"_FortranAioGetIoMsg", 0x04, 0x00, WasmABIResult::Fixed},
    {"_FortranAioInquireCharacter", 0x08, 0x00, WasmABIResult::Fixed},
    {"_FortranASelectedCharKind", 0x08, 0x00, WasmABIResult::Fixed},
    {"_FortranAPointerNullifyCharacter", 0x00, 0x02, WasmABIResult::Fixed},
    {"_FortranAPointerSetBounds", 0x00, 0x0c, WasmABIResult::Fixed},
    {"_FortranAPointerSetCoBounds", 0x00, 0x0c, WasmABIResult::Fixed},
    {"_FortranAPointerSetDerivedLength", 0x00, 0x04, WasmABIResult::Fixed},
    {"_FortranAPointerCheckLengthParameter", 0x00, 0x04, WasmABIResult::Fixed},
    {"_FortranAStopStatementText", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranAPauseStatementText", 0x02, 0x00, WasmABIResult::Fixed},
    {"_FortranADateAndTime", 0x2a, 0x00, WasmABIResult::Fixed},
};
} // namespace Fortran::runtime

#endif // FORTRAN_RUNTIME_WROS_WASM_ABI_H_
