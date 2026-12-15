# Read-only robot_state Guest sessions

The 32 bindings support connect, poll, validated byte and field access, and disconnect. Each session owns one attachment for a reviewed profile and frame budget. A site format describes an exchange with an approved provider. Hardware identity, data freshness, external alarms and machine interlocks require separate acceptance.

Use `--platform robot_state --language <language> --mode bindings` to install source files. The installer lists `robot_state_guest_clients`, `robot_state_direct_clients`, `robot_state_guest_bridges` and `robot_state_linked_toolchains` separately. Availability of a native compiler depends on the build host.

| Languages | Build path |
| --- | --- |
| C, C++, Objective-C, Objective-C++ | [guest.h](guest.h) or [session.c](session.c) with [projection.c](projection.c). See [site_probe.c](examples/site_probe.c). |
| Rust | Compile [site_probe.rs](examples/site_probe.rs) with wrrs. |
| Ada, Swift, MoonBit, C#, F#, Visual Basic, Java, Kotlin, Pascal | Use the robot_state binary selection with its C or JVM dependency. See [examples/session](examples/session). |
| D, Fortran, Nim, Zig | Link the application object, [probe_main.c](examples/session/probe_main.c) and the session archive. The example exports state_main. |
| WAT, AssemblyScript, Odin | Merge the session and application modules. See the [WAT](examples/session_probe.wat) and [AS](examples/session_probe.ts) examples. |
| Go | Import wros/robot_state/guest. The Go command keeps WASIp1 memory 0. Compile the session with WROS_STATE_POINTER_MEMORY=1 and merge it second. |
| JavaScript, TypeScript | Link QuickJS with --robot-state. Compile TypeScript to .mjs before packing. |
| Python | Link CPython for robot_state to register the static wros_guest module. |
| Lua, Ruby, Tcl, Perl, PHP, R, Common Lisp | Select --robot-state in the runtime builder and embed the project. Ruby uses mruby and Common Lisp uses ECL. |

## Lifecycle

Call connect with the approved profile ID and frame budget. Status 11 resumes the same operation with unchanged arguments. Schedule retries in the application. Zero indicates success. On other errors release any open connection. There is no implicit polling deadline.

After poll succeeds, size returns the frame body length. Use byte or byte_at for zero-based bytes and read for [field numbers](projection.h). An empty buffer has size zero. Invalid byte and field access return -1 and NaN respectively. Keep IEEE floating-point semantics. A new poll or disconnect invalidates the previous frame. Finish disconnect even on error, resuming on status 11.

A single owner controls the complete exchange. Threaded clients require initialized TLS. Atomic byte transfers still require exclusive ownership of the request, reply and length slot. Select a secondary memory visible to the current module before connecting via [memory.h](memory.h). Keep WASIp1 pointers in memory 0. Use matching toolchain and library profiles for wasm64 and wasm64_adm16.

## Packaging and review

In a source checkout use `src/qualification/bindings/robot_state_session_build.py`. Subcommands objects, merge and embed accept compiler outputs, and check reads an existing Wasm file. See the [command examples](GUEST.zh.md). Use fresh disk-backed output paths.

Check the artifact hash, signing mask, imports and recommended startup rights before approval. Pass each reviewed operation with --startup-import. Only the R and ECL examples require --private-workspace. Review wasip1.grant.private-workspace and each file interface separately. The supervisor provides a new writable /scratch inside the private disk root, with no execution, devices or privilege elevation. It removes the directory after reaping. Manage disk capacity at the site. Host environment, stdin, network and arbitrary host paths remain unavailable.

Explicitly acknowledge each reviewed static denial with --expect-startup-deny when commissioning. Unexpected, duplicate or missing warnings fail review. Generate a new approval after changing the deployer, driver, application or permissions.

For an explicit policy select --engine aot --aot-policy fast-compile, default, balanced or max. Omitting the policy keeps the VM default. The interpreter rejects AOT policies. A policy change requires a fresh manifest review. Emulated cold start times cannot establish a site control period.
