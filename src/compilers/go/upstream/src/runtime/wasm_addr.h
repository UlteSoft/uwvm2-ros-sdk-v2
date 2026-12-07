// Copyright 2026 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

// The Go stack uses 64-bit words. SP and Wasm memory operands follow the
// linear memory index width, independently of the Go stack representation.
#ifdef GOWASM_memory64
#define WasmAddrFromI64
#define WasmAddrToI64
#define WasmAddrConst I64Const
#define WasmAddrAdd I64Add
#define WasmAddrSub I64Sub
#else
#define WasmAddrFromI64 I32WrapI64
#define WasmAddrToI64 I64ExtendI32U
#define WasmAddrConst I32Const
#define WasmAddrAdd I32Add
#define WasmAddrSub I32Sub
#endif
