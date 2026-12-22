# Selecting memory for ROS calls

Indices belong to the Wasm module making the import call. Its imported memories come first, then its local definitions. A provider's other exports and the parent's indices are unavailable. Selection never grants a capability or bypasses the constraints of module exchange.

Use ordinary pointers, slices and managed arrays only with memory 0. Passing a secondary index with local buffers returns invalid argument (22) or a language error. WASIp1 continues to use memory 0.

For the universal interface pass a C `uwrosv2_memory_record`, C++ `uwrosv2::memory_record` or Rust `MemoryRecord` to `*_record_at`. Use `open_at` for aliases. Platform C, C++ and Rust clients take an index at initialization and expose `encode_wire_at`, `decode_wire_at`, feedback, command and supported real-time methods. Pass the full selector, including format flags. Use raw imports or an indexed transport in other bindings. JavaScript `callRawAt` accepts an unsigned 32-bit number for the memory and unsigned 64-bit BigInts for other operands.

Use one memory for all spans. Preserve 64-bit offsets, including metadata. Reserve a separate eight-byte little-endian length word, check overlap after address normalization, and follow the underlying import's retention rules. A memory64 address uses all bits. ADM16 addresses a 48-bit domain and can additionally check tags. Low addresses are usable across both only when bounds and tagging permit. Do not interchange their memory declarations or narrow offsets to the primary pointer size.

## One calling convention across languages

Records and platform operations take `(key, memory, request, size, output, capacity, written)`. Pass the operation's capability or format selector as `key`. For `capability.open` use `(memory, alias, size, out_cap)`. The module-local index is a `u32`. Preserve each other operand as an unsigned 64-bit bit pattern, including in languages with signed Wasm parameters. Operations without addresses keep their existing signatures.

| SDK | Selecting a secondary memory |
| --- | --- |
| C, C++, Objective-C, Objective-C++, Rust | Use the record descriptors or `*_at` client methods. Objective-C and Objective-C++ expose the C and C++ headers respectively. |
| Ada, Fortran, MoonBit, Pascal, Swift | Link the platform's supplied C bridge and call scalar functions such as `wros_plat_encode_at`. Universal imports use `wros_scene` in Fortran and `uwrosv2_c_*` in Pascal. |
| AssemblyScript, Go including TinyGo, Nim, Java, Kotlin, C#, F#, VB.NET | Use generated platform signatures such as `RawEncode` or `rawEncode`. Kotlin also provides `*At` methods. |
| D, Odin, Zig, WAT | Use the indexed import or scalar bridge directly. Zig slices still belong to memory 0. |
| JavaScript, TypeScript, Python | Use universal `wr_*` calls and platform `callRawAt` or `call_raw_at`. Use exact Python integers, excluding booleans, and `bigint` for 64-bit operands in JS and TS. |
| Lua, Ruby, Perl, Tcl, Common Lisp, PHP, R | The embedding registers a callback with `set_indexed_carrier` before calling `call_raw_at`. Use hyphens in Common Lisp, camel case in PHP and the `uwrosv2_` prefix in R. |

The callback takes the fully qualified operation name and the original operands and returns a status. Join the platform contract's `ident` and operation name with a dot. Dispatch with the current caller's memory table and permissions. A missing callback returns 95. Invalid names, arities and ranges return 22. For large integers Lua, Perl, PHP and R accept decimal strings without leading zeros. Preserve their precision in the callback. Ordinary byte-string carriers have no implicit access to secondary memories.

### Source compatibility

Regenerate the bindings and rebuild clients together. Ada wrappers that collided with keywords are now `Abort_Record`, `Accept_Record`, `Begin_Record` and `Declare_Record`. The MoonBit facade uses `Parameter::declare_parameter`. Its unused mutable sequence fields are now read-only. Fortran local function names longer than 63 characters use a short name with a digest suffix. The corresponding Wasm imports and C symbols retain their names.

## Adding private memories after linking

For a compiler without memory declaration options, run this SDK tool after linking and before signing or packaging. Its arguments match `wrrs` below. Memory 1 in this example has 65536 one-byte pages, ADM16 and MTE. The input payload can be at most 65472 bytes.

```sh
python3 tools/secondary_memories.py guest.wasm -o multi.wasm \
  --secondary-memory 64 16 1 0 65536 65536 --init 1 64 request.bin
```

Start with a validated, unsigned core module. `--expect-memories` defaults to one and counts imported and local memories. Each `--secondary-memory` appends an unexported local declaration. Optional, repeatable `--init` entries can target only newly declared memories within their initial bounds. Use a fresh output path. Existing imports, exports, indices, instructions and pointers keep their meanings. Access new memories with explicit indexed calls or memory instructions. Repeat VM validation, deployment checks and signing on the new artifact.

## Multiple memories in Rust

By default `wrrs` accepts only the primary memory of the selected target. Each `--secondary-memory WIDTH ADM FLAGS SHIFT MIN MAX` appends one bounded, module-local memory, starting at index 1. Width is 32 or 64. ADM counts ignored high bits. Flags 1 and 2 enable MTE and sharing respectively and can be combined. MTE needs at least four ADM bits. Each page is 2 to the power SHIFT bytes, with SHIFT either 0 or 16. MIN and MAX count pages. The post-link check verifies each declaration, primary export indices and import signatures.

This command gives a wasm32 program a shared, tagged 64-bit ADM16 memory at index 1 and an ordinary mem32 at index 2. Each secondary holds 65536 bytes.

```sh
wrrs --target wasm32 --no-eh --no-mte \
  --secondary-memory 64 16 3 0 65536 65536 \
  --secondary-memory 32 0 0 16 1 1 app.rs -o app.wasm
```

The `--no-mte` option selects Rust instrumentation for the primary heap. For this example add `--memory64 --adm --mte --custom-page-sizes --shared-secondary` to the normal `run_guest.py` options to enable the necessary instructions. Reserve `--threads` and WASI worker permissions for programs that use WASI workers. Declaring a shared memory alone gives no other module access.

Use `wros_robot::RobotClient::new(index, capability)` with `encode_wire_at`, `decode_wire_at`, `feedback_submit_at` and related methods. Request, output and length addresses are full `u64` values. Ordinary Rust slices reside in the primary heap. The following helper requires exclusive access to a correctly tagged workspace in memory 1. Choose the selector for the installed platform.

```rust
unsafe fn encode(selector: u64, request: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
    use uwrosv2::secondary::{read, write};
    let client = wros_robot::RobotClient::new(1, 0);
    if request.len() > 4096 || dst.len() > 4096 { return Err(22); }
    let mut length = [0; 8];
    unsafe {
        let status = write(1, 256, request);
        if status != 0 { return Err(status); }
        let status = client.encode_wire_at(selector, 256, request.len() as u64,
                                            4352, dst.len() as u64, 8448);
        if status != 0 { return Err(status); }
        let status = read(1, 8448, &mut length);
        if status != 0 { return Err(status); }
        let n = u64::from_le_bytes(length);
        if n > dst.len() as u64 { return Err(22); }
        let status = read(1, 4352, &mut dst[..n as usize]);
        if status != 0 { return Err(status); }
        Ok(n as usize)
    }
}
```

`secondary::read` and `secondary::write` only access declared secondary memories. An invalid index, truncated address or out-of-bounds range returns 22. A wrong tag traps under synchronous tag checking. Shared transfers use relaxed atomic bytes. Synchronize record ownership and publication separately.

## Robot State

```c
#include <robot_state/guest.h>
__builtin_wasm_memory_define(1, 64, 16, 1, 1, 2, "");
WROS_STATE_DEFINE_MEMORY(sensor, wasm64_adm16, 1, 16)

static wros_state_session session;
static int configure(sensor_pointer base) {
    wros_state_memory region;
    int rc = sensor_bind(&region, base, 32768);
    if (rc) return rc;
    return wros_state_bind_memory(&session, &region);
}
```

Reserve 32768 exclusive bytes at a nonzero offset with a matching tag. Use page shift 16 for normal pages or 0 for one-byte pages, matching the [declaration](cfamily-linear-memories.md). The region holds an eight-byte length followed by the input and reply capacity. The session copies the descriptor and rejects rebinding while connected. Set `clock.memory = wros_state_workspace(&session)` before opening a clock, keeping the session alive. Call `wros_state_encode_in` or `wros_state_decode_in` for staged buffers. Use `wros_state_record` with the raw-offset `*_at` methods to skip staging.

For a private workspace, use `WROS_STATE_DEFINE_MEMORY`. With ordinary private memories, an unrelocated primary heap and a compiler supporting multi-memory and bulk memory, the SDK uses typed `memory.copy` for transfers of at least 512 bytes if either address is unaligned to eight bytes. This threshold only selects an implementation. Shorter transfers remain valid. For a VM built without optimization, benchmark both paths. Defining `WROS_STATE_NO_BULK_COPY` before including the SDK header selects word copies for this workspace while keeping bulk memory available to the rest of the application. On the fallback path, SDK Clang copies unaligned eight-byte words using the selected memory's pointer type and copies the remaining zero to seven bytes individually. No trailing padding is required. If MTE is enabled, a word spanning two granules needs matching tags for both. For frequent copies under multi-threaded QEMU TCG, prefer eight-byte alignment for both the local buffer and the private workspace when the layout permits it. Keep the original wire lengths. Alignment is optional and does not replace tag or bounds checks.

Use `WROS_STATE_DEFINE_SHARED_MEMORY` and `-matomics` for shared storage. Relaxed atomic bytes do not publish an entire frame atomically. Give each in-flight request exclusive storage and synchronize publication. Rebuild all consumers of the changed session and clock structs together. Wasm import signatures and deployment manifests are unchanged.
