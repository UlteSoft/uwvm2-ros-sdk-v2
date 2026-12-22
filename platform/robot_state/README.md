# Read-only robot state

See the [signing station and HTTPS alert setup guide in Chinese](ENDPOINTS.zh.md) for optional renewal and delivery timers.

See the [unattended read-only operator guide in Chinese](UNATTENDED.zh.md) for enrollment, startup, alarm handling and incident recovery.

See [memory selection](../../document/en/ros-memory.md) for secondary workspaces, explicit offsets and shared storage.

[中文操作与验收指南](README.zh.md)

The exact extension is `uwvm_ros_v2.platform_extension.robot_state.v1`. Each entry in [routes.json](routes.json) grants one `<profile>:read:/state` operation. The suffix `@1.0.0` versions the WROS record. No firmware compatibility, robot control or manufacturer certification is implied.

Select `--platform robot_state --language c --mode bindings` in the SDK installer. C++, via `cpp`, and Python are also available. Add the installed `platform` directory to the include path or PYTHONPATH. The external model repositories and middleware are supplied separately.

For Rust select `--platform robot_state --language rust --mode binary`. The installed `wrrs` provides a read-only [wros_robot](rust/lib.rs) client and 80 [profile constants](rust/profiles.rs). Use `Workspace::primary()` for the Rust heap. For example, compile with `--secondary-memory 64 16 3 0 65536 65536` and bind an exclusive, zero-tagged range using `unsafe { Workspace::secondary(1, 1024, 32768) }`. Choose the primary ABI separately. This example needs a runtime policy permitting custom pages.

For read-only telemetry, pass `WROS_STATE_NO_DEADLINE_NS` in C or C++, or call `Session::poll_unbounded()` in Rust. No clock grant is required for an unbounded observation. The session can still be cancelled or disconnected. The deployment generator omits `request-millis` by default. An operator may set a positive budget with `--request-millis`. In that case the guest must supply a finite absolute timestamp in the shared monotonic clock domain within that budget. Zero is invalid.

Select the exact deployed profile in `Session::new(workspace, profile, "joint-state")`. Call `connect()`, `poll(deadline_ns)` and `disconnect()` in order. Retry status 11 with the same operation and absolute monotonic deadline for every page. Other errors end the transfer. Consume or copy the returned slice before the next operation. Call `into_workspace()` after a successful disconnect to recover the region. Pass the matching wire type to `Workspace::encode` or `decode`. Status 90 reports the required bytes in `reported`. Driver grants, clock access and device isolation remain deployment responsibilities.

* [guest.h](guest.h) offers resumable Wasm reads. Use one zero-initialized session per attachment. Poll again with the same arguments on 11, stop on other errors. Use the frame budget from the manifest. Ordinary pointers select memory 0. Call `wros_state_bind_memory` before connecting to select a secondary memory visible to the caller. The binding stays fixed during a connection. WASIp1 uses memory 0. See [a C test guest](tests/guest.c).
* [robot_state.h](robot_state.h) iterates WRS1 bytes already checked for the selected profile. The caller retains the source buffer. Python exposes `RobotState` and `JointState` and checks model-specific layouts.
* [models.json](models.json) pins model inputs. Place each checkout under its repository basename. `python3 -m robot_state.peer --help` lists the mutually exclusive MuJoCo, ROS 2 and Digit inputs. Run one site service per connection. Keep models read-only and vendor SDKs outside the driver sandbox.
* [digit_llapi.h](digit_llapi.h) converts a fresh, successful 20-motor LLAPI observation to a length-prefixed WRS1 packet. Use the pinned header or a reviewed compatible SDK. The adapter never initializes a control channel.
* [deployment.py](deployment.py) hashes the supplied signed module and driver, then writes a reviewable deployment manifest and proposed rights. The operator still verifies both signatures and approves the exact read grant.

When the publisher header and local ROS clock share a verified, synchronized epoch, configure both
`max_age_ns` (positive integer) and `max_future_ns` (nonnegative integer) in the trusted ROS site JSON.
Site owners choose the allowed age and clock skew in nanoseconds. The receiver checks every timestamp,
including the first, on receipt and before delivery. It rejects unset clocks, stale and future samples.
Omit both keys for ordering checks alone. The checks leave the read deadline unchanged and do not
compare Digit LLAPI uptime against ROS time.

Site tags require an independently authenticated JointState publisher. The Optimus tests use fixture data. Atlas and Stretch use independent approximations, the additional OSRF model is historical, and Digit v3 comes from a research release. Validation of any current commercial device requires access to its authorized interface and the actual device.

### Full observations

The four `-site-full@1.0.0` bindings preserve the header, UTF-8 names in publisher order and all eight combinations of optional ROS 2 JointState channels within the WROS bounds. Use [ros_joint_state.hpp](ros_joint_state.hpp) at a C++ ROS site, [RosJointState](full.py) with Python or [observations.h](observations.h) in a freestanding guest. The ROS 2 CDR helpers delegate to the installed rclpy serialization API.

`agility-digit-observation@1.0.0` preserves the historical LLAPI observation, including the error flag and battery. The site may use `wros_digit_observation_full` and `wros_digit_to_llapi` to round-trip all fields without any transport calls. The existing motor-only and sorted site contracts are unchanged.

Select `--wire-codec` when the workload imports the wire helpers. Select `--steady-clock` for the optional `WROS_STATE_STEADY_CLOCK` helper. Review both permissions separately. Model compatibility and these observation contracts do not imply vendor certification or physical control.

### Site checks

Compile [site_probe.c](examples/site_probe.c) for the reviewed site or LLAPI profile with `WROS_SITE_PROFILE` from `profiles.h` and `WROS_SITE_FRAME_BYTES` matching the manifest. The exported `_start` checks one observation and disconnects. It needs no test checksum, clock grant or wire codec. Verify source identity and sensor freshness independently. Use a deployed VM providing the robot state extension. Keep all test guests, approval helpers and test signing roots outside site packages.

By default the probe uses the module’s C pointer memory. For another memory visible to this module, use `-include` with a site header that includes `memory.h` and defines `WROS_GUEST_WORKSPACE()` as in `session.c`. Return a `const wros_state_memory *` checked by the generated `*_bind` function. Reserve the region exclusively through disconnect. Use `WROS_STATE_DEFINE_SHARED_MEMORY` for shared storage. A null or invalid binding stops the probe before capability acquisition. Review the linked memory indices, types and manifest before signing the new module.

Manifest generation requires explicit VM and driver allocations. Pass `--vm-memory-bytes`, `--vm-pids`, `--vm-cpu-micros` and the corresponding `--driver-*` options. The Python keyword names use underscores. The generator no longer inserts lab allocations.

## Signed site observations

Supply the site inventory identifier via `--hardware-id` to `robot_state.deployment`. For live ROS input, `--ros-site` requires the fully qualified `publisher` node name or the hexadecimal `publisher_gid`. The reader requires one publisher, pins its endpoint, and rejects repeated or decreasing timestamps within a session. Reconnect after a publisher restart. On rclpy versions without per-message GIDs, the reader can only check the discovered graph. Configure authenticated DDS access at the site. Verify physical identity, time synchronization and data age independently.

Use `python3 -m robot_state.commission --help` for the signed one-shot launcher. Supply absolute paths, the hardware ID, profile, site UID and site-approved risk ceiling. Review with `--review`, then pin the digest approved by an independent operator. Launch with `--approval "$APPROVED_DIGEST" --audit-output "$AUDIT_JSON"`. Never generate and accept a fresh digest inside a startup script. The SDK matches the process result, attempt ID, approval, VM, provider and delivered observation. Route failures to the site alarm system.

Objective-C families use the freestanding C interface. Supply the language runtime separately when needed. Rust source bindings require an external `wrrs` compiler. The [Rust example](examples/site_probe.rs) reads full JointState channels and Digit observations without exposing memory indices to application code.

## Guest sessions and observation bindings

Use `--platform robot_state --language <language> --mode bindings`. The installer's `list` shows `robot_state_bindings` and `robot_state_observation_readers`. Select the capability your application needs.

| Capability | Languages and dependencies |
| --- | --- |
| Connect, poll, read, disconnect | All 32 [Guest session bindings](GUEST.md). C-family clients and Rust call VM imports directly. The other 27 clients use the linked session ABI. |
| Acquisition, encoding, decoding and approved launch | Python with separately provisioned drivers, middleware and models |
| Decode an observation into an object | JavaScript, TypeScript (includes JS), Lua, Perl, PHP and Ruby |
| Read scalar fields | Java, Kotlin (includes Java), AssemblyScript, WAT and the 16 native bindings below |

Supply a complete immutable `WRS1`, `WRJ1` or `WDO1` body without the transport status byte and an independently selected registered profile ID. For JS, import `decode_state` from `include/u2rosv2/platform/robot_state/js/observation.mjs` and call `decode_state(body, approvedProfileId)` with a Uint8Array. Check the result and its `kind` before reading it. Device identity, joint inventory, freshness and authorization remain site checks.

[projection.h](projection.h) lists 29 scalar fields. Indices and UTF-8 byte offsets start at zero. Set unused indices to zero. Each call validates the entire body. Check for NaN or the language's empty value before using a result. Never substitute zero for a missing reading. For bulk processing use `observations.h` or a full decoder. Avoid finite-only floating point optimizations.

From the installation root, build the shared library with `cc -O2 -fPIC -shared platform/robot_state/projection.c -o libwros_state.so`. Ada, D, Fortran, MoonBit native, Nim, Odin, Pascal, Swift and Zig can link the same object directly. Go embeds it via cgo. C#, F# and Visual Basic resolve `wros_state` via .NET. Common Lisp uses SBCL. For R and Tcl, build each `bridge.c` with the decoder and load the `wrosstate` extension. Use trusted library directories.

The standalone WAT reader targets wasm32. Copy the input into allocated memory clear of the stack and static data, for example at offset 32768. Rebuild with `wat/render.py --cc <wrapper> --work <scratch> --target wasm64 --output reader.wat`. The wrapper accepts the target followed by clang arguments. For `wasm64_adm16` use a `.wasm` output to preserve the extension flags. The standalone reader processes a local copy of the body and makes no ROS calls.

## Local alarm delivery

The launcher hashes the actual runtime ELF after execution. Supply a readable, regular runtime file. It matches the runtime, engine, risk, supervision, resource limits and delivery against the receipt. Duplicate JSON keys, mistyped counters, unexpected shared-memory mounts or deployer warnings prevent acceptance. Review the current approval digest after any deployer, runtime, driver, policy or application change.

Configure both `--alarm-socket` (absolute path) and `--alarm-uid` for `robot_state.commission`. Use a protected Unix `SOCK_SEQPACKET` service with its own UID. Each connection checks peer credentials before sending one `wros-observer-alert/1` JSON packet. After durable recording, respond on that connection with an exact `ACK <event_id>` packet without a newline. A missing `PROBE` acknowledgement prevents launch. A failed deployment emits `FAIL` with the attempt ID when available. A failed notification still exits with an error. `--alarm-timeout-ms` is opt-in. Monitor exit status, stderr and missing receipts independently. Test downstream delivery, supervisory loss and physical interlocks separately.

## Optional offline Digit v4 regression

Provision `Isaac/Robots/Agility/Digit/digit_v4.usd` and its adjacent `configuration/digit_v4_robot_schema.usd` under the [Isaac Sim 5.1 asset terms](https://docs.isaacsim.omniverse.nvidia.com/5.1.0/assets/usd_assets_robots.html). The test pins both hashes. No model is redistributed. With Newton 1.8.0, usd-core 26.8, newton-usd-schemas 0.9.0 and Warp 1.19.0, run `PYTHONPATH="$PWD/platform" python3 platform/robot_state/tests/digit_usd.py --asset "$DIGIT_USD" --output "$WORK/first"` from the SDK root. Repeat to a separate directory for the VM test `robot_state_digit_stream.py`. CPU XPBD integrates the floating base and loop constraints. The JointState stream covers 34 revolute axes with positions, velocities and a simulation clock. Do not feed it to a live site. This test excludes gait control, vendor LLAPI and the native Isaac Sim solver.

## Official Unitree MuJoCo assets

Point `--unitree-root` at the root of [this unitree_mujoco revision](https://github.com/unitreerobotics/unitree_mujoco/tree/1eb6642e3f3fdfb7fb13a9794fd6a2dd93ea0e7d). The profiles `mj-unitree-g1`, `mj-unitree-go2` and `mj-unitree-h1` retain their 29, 12 and 19 wire joints. H1 keeps the extra `not_use_joint` in the physics model. The encoder selects the 19 contracted joints by name. Asset hashes, dimensions and joint lists must match. The default `--model-directory` option still selects the original catalog.

In the existing test cgroup, use a working directory, temporary files and caches on disk under the project's `.tmp`. Set `SDK` and `UNITREE_ROOT` to the SDK and Unitree source roots. Use Python with MuJoCo installed.

```sh
export PYTHONPATH="$SDK/platform"
python3 "$SDK/platform/robot_state/tests/trajectory.py" "$UNITREE_ROOT" --unitree --steps 1000 > unitree.jsonl
python3 "$SDK/platform/robot_state/tests/measure_trajectory.py" "$UNITREE_ROOT" --unitree --steps 1000 --rounds 4
```

The first check compares time, joint names, positions, velocities and encoding against a separate MuJoCo state at every step. The second measures thread CPU time for physics alone and for physics with SDK state encoding in alternating order. In the VM repository, pass `--unitree --sources "$UNITREE_ROOT" --traces unitree.jsonl` to `test/0084.ros-runtime/robot_state_stream.py` to exercise the driver and Wasm guests. These tests cover passive simulation and state reads. They do not run a vendor controller.
