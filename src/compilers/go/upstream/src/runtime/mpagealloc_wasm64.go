// Copyright 2026 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build wasm.memory64

package runtime

import "unsafe"

const (
	summaryLevels      = 5
	pageAlloc32Bit     = 0
	pageAlloc64Bit     = 1
	pallocChunksL1Bits = 12
)

var levelBits = [summaryLevels]uint{
	summaryL0Bits, summaryLevelBits, summaryLevelBits, summaryLevelBits, summaryLevelBits,
}

var levelShift = [summaryLevels]uint{
	logPallocChunkBytes + 4*summaryLevelBits,
	logPallocChunkBytes + 3*summaryLevelBits,
	logPallocChunkBytes + 2*summaryLevelBits,
	logPallocChunkBytes + summaryLevelBits,
	logPallocChunkBytes,
}

var levelLogPages = [summaryLevels]uint{
	logPallocChunkPages + 4*summaryLevelBits,
	logPallocChunkPages + 3*summaryLevelBits,
	logPallocChunkPages + 2*summaryLevelBits,
	logPallocChunkPages + summaryLevelBits,
	logPallocChunkPages,
}

func (p *pageAlloc) sysInit(test bool) {}

// Wasm linear memory commits as it grows. Grow the summary arrays with the
// heap and recycle their earlier backing storage. This port has one runtime
// thread, so a scavenger cannot retain an old backing slice while it moves.
func (p *pageAlloc) sysGrow(base, limit uintptr) {
	if base%pallocChunkBytes != 0 || limit%pallocChunkBytes != 0 {
		throw("unaligned Wasm page allocator range")
	}
	for level := range p.summary {
		_, end := addrsToSummaryRange(level, base, limit)
		_, end = blockAlignSummaryRange(level, 0, end)
		if current := p.summary[level]; end > len(current) {
			if end > cap(current) {
				oldBytes := uintptr(cap(current)) * pallocSumBytes
				newBytes := alignUp(max(uintptr(end)*pallocSumBytes, oldBytes*2), physPageSize)
				mem := sysAlloc(newBytes, p.sysStat)
				if mem == nil {
					throw("out of memory growing Wasm page summaries")
				}
				next := unsafe.Slice((*pallocSum)(mem), newBytes/pallocSumBytes)
				copy(next, current)
				// The backing storage is outside the Go heap.
				*(*notInHeapSlice)(unsafe.Pointer(&p.summary[level])) =
					notInHeapSlice{(*notInHeap)(mem), end, len(next)}
				if oldBytes != 0 {
					sysFree(unsafe.Pointer(unsafe.SliceData(current)), oldBytes, p.sysStat)
				}
				p.summaryMappedReady += newBytes - oldBytes
			} else {
				p.summary[level] = current[:end]
			}
		}
	}
}

func (s *scavengeIndex) sysInit(test bool, stat *sysMemStat) uintptr { return 0 }

func (s *scavengeIndex) sysGrow(base, limit uintptr, stat *sysMemStat) uintptr {
	start, end := uintptr(chunkIndex(base)), uintptr(chunkIndex(limit))
	const entryBytes = unsafe.Sizeof(atomicScavChunkData{})
	added := uintptr(0)
	if end > uintptr(len(s.chunks)) {
		old := s.chunks
		oldBytes := uintptr(len(old)) * entryBytes
		newBytes := alignUp(max(end*entryBytes, oldBytes*2), physPageSize)
		mem := sysAlloc(newBytes, stat)
		if mem == nil {
			throw("out of memory growing Wasm scavenger index")
		}
		next := unsafe.Slice((*atomicScavChunkData)(mem), newBytes/entryBytes)
		copy(next, old)
		*(*notInHeapSlice)(unsafe.Pointer(&s.chunks)) =
			notInHeapSlice{(*notInHeap)(mem), len(next), len(next)}
		if oldBytes != 0 {
			sysFree(unsafe.Pointer(unsafe.SliceData(old)), oldBytes, stat)
		}
		added = newBytes - oldBytes
	}
	if s.max.Load() == 0 || start < s.min.Load() {
		s.min.Store(start)
	}
	if end > s.max.Load() {
		s.max.Store(end)
	}
	return added
}
