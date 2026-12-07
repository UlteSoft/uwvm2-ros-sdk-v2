// SPDX-License-Identifier: Apache-2.0
import { AL_MASK, AL_SIZE, BLOCK_MAXSIZE, BLOCK_OVERHEAD, OBJECT, OBJECT_MAXSIZE, OBJECT_OVERHEAD } from "./common";
import { E_ALLOCATION_TOO_LARGE } from "../util/error";

// These are typed compiler intrinsics. The Binaryen backend resolves the owner
// and builds native MemoryTag IR before it validates or optimizes the module.
@external("wros.as.memtag", "0.claimz")
declare function claimZero(base: usize, extent: usize): usize;
@external("wros.as.memtag", "0.release")
declare function release(base: usize, extent: usize): usize;
@external("wros.as.memtag", "0.untag")
declare function untag(pointer: usize): usize;

// Each payload owns complete granules. The preceding allocator bookkeeping is
// permanently untagged, including when the payload has been released.
@unmanaged class Header {
  requested: usize;
  livePointer: usize;
}

@lazy const first: usize = (__heap_base + AL_MASK) & ~AL_MASK;
@lazy let next: usize = first;

@inline function extent(size: usize): usize {
  if (size > BLOCK_MAXSIZE) unreachable();
  return (max<usize>(size, 1) + AL_MASK) & ~AL_MASK;
}

function growTo(end: usize): void {
  const pages = (end >>> 16) + <usize>((end & 65535) != 0);
  const current = <usize>memory.size();
  if (pages > current && memory.grow(<isize>(pages - current)) < 0) unreachable();
}

@unsafe @global
export function __alloc(size: usize): usize {
  const bytes = extent(size);
  const header = changetype<Header>(next);
  const base = next + AL_SIZE;
  const end = base + bytes;
  if (base < next || end < base) unreachable();
  growTo(end);
  const tagged = claimZero(base, bytes);
  header.requested = size;
  header.livePointer = tagged;
  next = end;
  return tagged;
}

function headerFor(pointer: usize, raw: usize): Header {
  if ((raw & AL_MASK) != 0 || raw < first + AL_SIZE || raw >= next) unreachable();
  const header = changetype<Header>(raw - AL_SIZE);
  if (header.livePointer != pointer) unreachable();
  return header;
}

function freeBlock(pointer: usize, header: Header): void {
  const bytes = extent(header.requested);
  const raw = release(pointer, bytes);
  header.livePointer = 0;
  if (raw + bytes == next) next = changetype<usize>(header);
}

@unsafe @global
export function __free(pointer: usize): void {
  freeBlock(pointer, headerFor(pointer, untag(pointer)));
}

function resizeBlock(pointer: usize, size: usize, header: Header): usize {
  const oldSize = header.requested;
  if (size == oldSize) return pointer;
  const fresh = __alloc(size);
  memory.copy(fresh, pointer, min<usize>(oldSize, size));
  freeBlock(pointer, header);
  return fresh;
}

@unsafe @global
export function __realloc(pointer: usize, size: usize): usize {
  return resizeBlock(pointer, size, headerFor(pointer, untag(pointer)));
}

@unsafe @global
export function __renew(oldPtr: usize, size: usize): usize {
  if (size > OBJECT_MAXSIZE) throw new Error(E_ALLOCATION_TOO_LARGE);
  const base = oldPtr - OBJECT_OVERHEAD;
  const raw = untag(base);
  if (raw < first) {
    // An array literal can outgrow its permanent backing buffer. Preserve the
    // static object's lifetime and copy only its initialized payload to the heap.
    const old = changetype<OBJECT>(base - BLOCK_OVERHEAD);
    const fresh = __new(size, old.rtId);
    memory.copy(fresh, oldPtr, min<usize>(size, old.rtSize));
    return fresh;
  }
  const block = resizeBlock(base, OBJECT_OVERHEAD + size, headerFor(base, raw));
  changetype<OBJECT>(block - BLOCK_OVERHEAD).rtSize = <u32>size;
  return block + OBJECT_OVERHEAD;
}

@unsafe @global
export function __reset(): void {
  let cursor = first;
  while (cursor < next) {
    const header = changetype<Header>(cursor);
    const bytes = extent(header.requested);
    const live = header.livePointer;
    if (live != 0) {
      release(live, bytes);
      header.livePointer = 0;
    }
    cursor += AL_SIZE + bytes;
  }
  next = first;
}
