// Addresses use usize. The payload is a full 64-bit integer on both targets.
const initial: usize = memory.data<u64>([0xf123456789abcdef]);

export function pointerBytes(): i32 {
  return sizeof<usize>();
}

export function putWord(address: usize, value: u64): void {
  store<u64>(address, value);
}

export function getWord(address: usize): u64 {
  return load<u64>(address);
}

export function putPointer(address: usize, value: usize): void {
  store<usize>(address, value);
}

export function getPointer(address: usize): usize {
  return load<usize>(address);
}

export function grow(pages: isize): isize {
  return memory.grow(pages);
}

export function pages(): isize {
  return memory.size();
}

export function _start(): void {
  const buffer = heap.alloc(16);
  const word = getWord(initial);
  putWord(buffer, word);
  putPointer(buffer + 8, initial);
  if (word != 0xf123456789abcdef || getWord(buffer) != word || getPointer(buffer + 8) != initial) {
    unreachable();
  }
  heap.free(buffer);
}
