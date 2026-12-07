// Copyright 2026 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build wasip1 && !wasm.memory64

package syscall

// Guest words in Preview1 records follow the linear memory index width.
type wasiPointer = uint32
type size = uint32
