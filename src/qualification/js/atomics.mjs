/** Exercise the guest's 8-, 16-, 32- and 64-bit atomic operations on shared storage. */
const storage = new SharedArrayBuffer(40);
const u8 = new Uint8Array(storage, 0, 8);
const i16 = new Int16Array(storage, 8, 4);
const i32 = new Int32Array(storage, 16, 2);
const big = new BigInt64Array(storage, 24, 2);
function equal(actual, expected) {
    if (actual !== expected)
        throw new Error("unexpected atomic result " + actual + " (expected " + expected + ")");
}
equal(Atomics.store(u8, 2, 255), 255);
equal(Atomics.add(u8, 2, 2), 255);
equal(Atomics.load(u8, 2), 1);
equal(Atomics.store(i16, 2, -2), -2);
equal(Atomics.xor(i16, 2, 1), -2);
equal(Atomics.load(i16, 2), -1);
equal(Atomics.compareExchange(i32, 1, 0, 123456789), 0);
equal(Atomics.compareExchange(i32, 1, 7, 8), 123456789);
equal(Atomics.notify(i32, 1, 1), 0);
equal(Atomics.store(big, 1, 0x123456789abcdefn), 0x123456789abcdefn);
equal(Atomics.exchange(big, 1, -4n), 0x123456789abcdefn);
equal(Atomics.sub(big, 1, 7n), -4n);
equal(Atomics.load(big, 1), -11n);
console.log("atomics 1 -1 123456789 -11");
