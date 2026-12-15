# `wasi` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `wasi` (`wasi`)
- **Vendor Domain SDK / Protocol**: `WASI Snapshot Preview 1 Capability-Safe System SDK` (`WASI Preview 1 + Wasm64 ADM16 MTE`, `8` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.wasi.v1` (`v256` / profile `127807053`)
- **Profiles**: `wasip1@0.1.0` (`127807053`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `3` routes, `0` RT ops, `18` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `humanoid.xml` (`actuator`, `nq=28 nv=27 nu=21`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `__wasi_fdstat_t` (fields: `fs_filetype` (`u8`), `fs_flags` (`u16`), `fs_rights_base` (`u64`), `fs_rights_inheriting` (`u64`))
- **Build Target**: `wasi-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `WasiRightsModeCmd` | `1465000705` | `fd_num` (fd, `[0..1024]`); `filetype_code` (enum, `[0..7]`); `fdflags_mask` (mask, `[0..31]`); `rights_base_mask` (mask, `[0..65535]`); `noinherit_env_bit` (bool, `[0..1]`) | WASI descriptor rights & capability preopen verification command |
| `WasiFdReadWriteCmd` | `1465000706` | `fd_num` (fd, `[0..1024]`); `io_op_code` (enum, `[0..3]`); `iov_len_bytes` (bytes, `[0..1048576]`); `seek_whence_code` (enum, `[0..2]`); `seek_offset` (bytes, `[-1048576..1048576]`) | WASI fd_read / fd_write / fd_seek scatter-gather operation descriptor |
| `WasiClockPollSubCmd` | `1465000707` | `clock_id` (enum, `[0..3]`); `timeout_us` (us, `[1..10000000]`); `precision_us` (us, `[0..100000]`); `abs_time_bit` (bool, `[0..1]`); `sub_tag_id` (id, `[1..99999]`) | WASI clock_time_get and poll_oneoff monotonic timer subscription |
| `WasiFdStatTelemetry` | `1465000708` | `fs_filetype_code` (enum, `[0..7]`); `fs_flags_mask` (mask, `[0..31]`); `bytes_xferred` (bytes, `[0..10485760]`); `errno_code` (errno, `[0..76]`); `monotonic_ticks_us` (us, `[0..10000000]`) | WASI __wasi_fdstat_t filetype, fdflags, and rights telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `WasiCapabilityGrantClient` | `verify_preopen_fd_stat` | `WasiRightsModeCmd` | `command` | `wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get` |
| `WasiDescriptorIoClient` | `execute_bounded_fd_io` | `WasiFdReadWriteCmd` | `command` | `wasi_snapshot_preview1::fd_read / fd_write / fd_seek` |
| `WasiClockPollClient` | `sample_clock_and_poll` | `WasiClockPollSubCmd` | `command` | `wasi_snapshot_preview1::clock_time_get / poll_oneoff` |
| `WasiFdStatTelemetryClient` | `decode_fd_stat_struct` | `WasiFdStatTelemetry` | `feedback` | `__wasi_fdstat_t` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`WasiCapabilityGrantClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`WasiDescriptorIoClient`): Enforce physical safety limits and sequence monotonicity on `WasiFdReadWriteCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`WasiClockPollClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `WasiClockPollSubCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`WasiFdStatTelemetryClient`): Exercise `WasiFdStatTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `wasi/visual-basic`, then run:

```bash
xmake f -y
xmake build
xmake test -j1
```

To target a specific Wasm ABI profile (for example Wasm32 or Memory64 WasmMTE):

```bash
xmake f -y -a wasm64_adm16 --wros_mte=y
xmake build && xmake test -j1
```

## Build and Test with Python (`build.py`)

Every example also ships an executable PEP 8 Python build driver delegating cleanly to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`:

```bash
python3 build.py info --json
python3 build.py configure
python3 build.py build
python3 build.py test
```

See also [Python Build Guide](../../../document/en/python-build.md) and [Xmake Build Guide](../../../document/en/install-xmake.md).
