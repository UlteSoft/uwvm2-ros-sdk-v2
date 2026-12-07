// Copyright 2026 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

package wasm

import (
	"bytes"
	"cmd/internal/obj"
)

// writeScalarBulk lowers Go's memmove and memclr operations for targets
// without bulk memory. The pointers and length have the memory index type.
// Scratch locals are disjoint from all Wasm locals allocated to Go registers.
func writeScalarBulk(w *bytes.Buffer, op obj.As, start uint64) {
	dst, src, length, fill := start, start+1, start+2, start+3
	constOp := memoryOp(AI32Const, AI64Const)
	add := memoryOp(AI32Add, AI64Add)
	sub := memoryOp(AI32Sub, AI64Sub)
	less := memoryOp(AI32LtU, AI64LtU)
	greater := memoryOp(AI32GtU, AI64GtU)
	emit := func(as obj.As) { writeOpcode(w, as) }
	local := func(as obj.As, index uint64) {
		emit(as)
		writeUleb128(w, index)
	}
	integer := func(as obj.As, value int64) {
		emit(as)
		writeSleb128(w, value)
	}
	block := func(as obj.As) {
		emit(as)
		w.WriteByte(0x40)
	}
	memarg := func(as obj.As) {
		emit(as)
		w.WriteByte(0) // The input addresses can be unaligned.
		w.WriteByte(0) // Offset in memory zero.
	}
	advance := func(index uint64, as obj.As, width int64) {
		local(ALocalGet, index)
		integer(constOp, width)
		emit(as)
		local(ALocalSet, index)
	}
	loop := func(width int64, load, store obj.As, reverse bool) {
		block(ABlock)
		block(ALoop)
		local(ALocalGet, length)
		integer(constOp, width)
		emit(less)
		emit(ABrIf)
		w.WriteByte(1)
		if reverse {
			advance(dst, sub, width)
			advance(src, sub, width)
		}
		local(ALocalGet, dst)
		if op == AMemoryCopy {
			local(ALocalGet, src)
			memarg(load)
		} else {
			local(ALocalGet, fill)
		}
		memarg(store)
		if !reverse {
			advance(dst, add, width)
			if op == AMemoryCopy {
				advance(src, add, width)
			}
		}
		advance(length, sub, width)
		emit(ABr)
		w.WriteByte(0)
		emit(AEnd)
		emit(AEnd)
	}
	transfer := func(reverse bool) {
		loop(8, AI64Load, AI64Store, reverse)
		loop(1, AI64Load8U, AI64Store8, reverse)
	}

	local(ALocalSet, length)
	if op == AMemoryFill {
		integer(AI32Const, 255)
		emit(AI32And)
		emit(AI64ExtendI32U)
		integer(AI64Const, 0x0101010101010101)
		emit(AI64Mul)
		local(ALocalSet, fill)
		local(ALocalSet, dst)
		transfer(false)
		return
	}

	local(ALocalSet, src)
	local(ALocalSet, dst)
	local(ALocalGet, dst)
	local(ALocalGet, src)
	emit(greater)
	block(AIf)
	// Overlapping pointers into one object have identical tags. Operate on
	// the original pointers so each generated access retains its tag check.
	for _, index := range []uint64{src, dst} {
		local(ALocalGet, index)
		local(ALocalGet, length)
		emit(add)
		local(ALocalSet, index)
	}
	transfer(true)
	emit(AElse)
	transfer(false)
	emit(AEnd)
}
