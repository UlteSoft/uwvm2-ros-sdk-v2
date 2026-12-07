export function pointerBytes(): i32 { return sizeof<usize>(); }
export function permitsMemory64(): bool { return ASC_FEATURE_MEMORY64; }
export function put(address: usize, value: u64): void { store<u64>(address, value); }
export function _start(): void { put(2048, 0xf0123456789abcde); }
