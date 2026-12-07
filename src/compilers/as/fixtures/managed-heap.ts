// Entry points for checking tagged allocation, release, reallocation and reset
// in the VM's checked and disabled modes.
export function allocate(bytes: usize): usize { return heap.alloc(bytes); }
export function resize(pointer: usize, bytes: usize): usize { return heap.realloc(pointer, bytes); }
export function dispose(pointer: usize): void { heap.free(pointer); }
export function reset(): void { heap.reset(); }

export function put(pointer: usize, word: u64): void { store<u64>(pointer, word); }
export function get(pointer: usize): u64 { return load<u64>(pointer); }

class Sample {
  word: u64;
  peer: usize;
}

export function _start(): void {
  const first = allocate(9);
  const small = allocate(8);
  dispose(allocate(0));
  put(first, 0xfedcba9876543210);
  const grown = resize(first, 81);
  if (get(grown) != 0xfedcba9876543210 || get(small) != 0) unreachable();
  const object = new Sample();
  object.word = get(grown);
  object.peer = grown;
  if (object.word != get(object.peer)) unreachable();
  dispose(small);
  dispose(grown);
  reset();
}
