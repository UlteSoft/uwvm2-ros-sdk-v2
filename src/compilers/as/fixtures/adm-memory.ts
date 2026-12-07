// The selected memory ignores address bits 48..63. Ordinary u64 values keep all bits.
const data: usize = memory.data<u64>([0xacedb00c01234567]);

export function put(address: usize, value: u64): void {
  store<u64>(address, value);
}

export function get(address: usize): u64 {
  return load<u64>(address);
}

export function added(address: usize): u8 {
  return load<u8>(address + 1);
}

export function offset(address: usize): u8 {
  return load<u8>(address, 1);
}

export function _start(): void {
  const marked = data | <usize>0xbeef000000000000;
  put(marked, 0xfedcba9876543210);
  if (get(data) != 0xfedcba9876543210 || get(marked) != 0xfedcba9876543210) unreachable();
}
