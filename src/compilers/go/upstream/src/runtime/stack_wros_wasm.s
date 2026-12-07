//go:build wasip1 && wasm.memtag

#include "textflag.h"
#include "wasm_addr.h"

TEXT runtime·wasmStackClaim(SB), NOSPLIT|NOFRAME, $0-24
	MOVD base+0(FP), R0
	MOVD size+8(FP), R1
	Get R0
	WasmAddrFromI64
	Get R1
	WasmAddrFromI64
	MemtagClaimZ
	WasmAddrToI64
	Set R0
	MOVD R0, ret+16(FP)
	RET

TEXT runtime·wasmHeapClaim(SB), NOSPLIT|NOFRAME, $0-24
	MOVD base+0(FP), R0
	MOVD size+8(FP), R1
	Get R0
	WasmAddrFromI64
	Get R1
	WasmAddrFromI64
	MemtagClaim
	WasmAddrToI64
	Set R0
	MOVD R0, ret+16(FP)
	RET

TEXT runtime·wasmHeapAccess(SB), NOSPLIT|NOFRAME, $0-16
	MOVD base+0(FP), R0
	Get R0
	WasmAddrFromI64
	MemtagLoad
	WasmAddrToI64
	Set R0
	MOVD R0, ret+8(FP)
	RET

TEXT runtime·wasmHeapExtract(SB), NOSPLIT|NOFRAME, $0-16
	MOVD pointer+0(FP), R0
	Get R0
	WasmAddrFromI64
	MemtagExtract
	WasmAddrToI64
	Set R0
	MOVD R0, ret+8(FP)
	RET

TEXT runtime·wasmHeapInsert(SB), NOSPLIT|NOFRAME, $0-24
	MOVD base+0(FP), R0
	MOVD tag+8(FP), R1
	Get R0
	WasmAddrFromI64
	Get R1
	WasmAddrFromI64
	MemtagInsert
	WasmAddrToI64
	Set R0
	MOVD R0, ret+16(FP)
	RET

#ifndef GOWASM_adm16
TEXT runtime·wasmHeapAddress(SB), NOSPLIT|NOFRAME, $0-16
	MOVD p+0(FP), R0
	Get R0
	WasmAddrFromI64
	MemtagUntag
	WasmAddrToI64
	Set R0
	MOVD R0, ret+8(FP)
	RET
#endif

TEXT runtime·wasmStackRelease(SB), NOSPLIT|NOFRAME, $0-24
	MOVD base+0(FP), R0
	MOVD size+8(FP), R1
	Get R0
	WasmAddrFromI64
	Get R1
	WasmAddrFromI64
	MemtagRelease
	WasmAddrToI64
	Set R0
	MOVD R0, ret+16(FP)
	RET
