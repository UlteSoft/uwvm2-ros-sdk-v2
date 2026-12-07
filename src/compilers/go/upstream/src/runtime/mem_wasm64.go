// Copyright 2026 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build wasm.memory64

package runtime

// The Go heap supports 48-bit offsets under both memory64 profiles.
// A sparse first-level map keeps the initial arena map small.
const maxMemoryPages = 1 << 32
const wasmHeapExtraBits = 16
const wasmArenaL1Bits = 12
