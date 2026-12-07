# MoonBit for WROS

`wrmoonbit.py` compiles an executable MoonBit package to Core WebAssembly. Moon
resolves the frozen package graph and `moonc` emits C. The WROS Clang driver
compiles that C and links it with the selected WASIp1 sysroot and MoonBit runtime
archive. The upstream native compiler and Core sources are used as supplied.

Install with `python3 install.py install --language moonbit --platform generic`.
The installer fetches the pinned upstream compiler and Core sources in
[release.json](release.json), then expands the prebuilt native Core bundle
and the guest runtime archives. Use `bin/wrmoonbit.py . -o app.wasm` from the
package directory. For Xmake, set `UWVM_ROS_SDK_ROOT` to the MoonBit SDK
prefix and run its `bin/xmake build` and `bin/xmake test` in a copy of
`examples/moonbit`.

The default is `wasm64_adm16-nothread-eh-mte`. `--target`, `--threads`, `--eh`,
and `--mte` select other available profiles. The three release ABIs are
`wasm32`, `wasm64`, and `wasm64_adm16`. MTE requires an ADM width of at least four
bits. A selected ABI must have a matching runtime archive.

The runtime builder runs when producing the SDK package. It writes
`lib/<triple>/<profile>/libmoonbit.a` and `moonbit-runtime.json` to the selected
output directory. The receipt binds the archive to its target profile, MoonBit
compiler, and C sysroot. The guest driver verifies that receipt before linking.

For an offline source build, let `SDK` name the SDK checkout, `C_SDK` the
installed C toolchain prefix, `MOON_HOME` the MoonBit toolchain with the bundled
native Core library, and `MOON_RT` the MoonBit archive directory. Run the
compiler from the application project after building or unpacking the archives.

To rebuild the SDK's precompiled Core bundle, run `build_bundle.py` with the
same pinned upstream distribution and Core sources. The bundle is prepared
during release production. Application developers receive it through the SDK
installer.

```sh
python3 "$SDK/src/compilers/moonbit/build_runtime.py" \
    --sdk "$C_SDK" --moon-home "$MOON_HOME" --output "$MOON_RT"
python3 "$SDK/src/compilers/moonbit/wrmoonbit.py" \
    --sdk "$C_SDK" --moon-home "$MOON_HOME" --runtime-root "$MOON_RT" \
    . -o app.wasm
```

Resolve third-party Moon packages before going offline. This driver consumes
the frozen Moon package plan for one executable and uses the portable C
runtime subset needed by Core and its JSON library. Native C stubs and native
OS libraries require separate WASIp1 integration. A shared-memory profile
sets the Wasm memory and linker features; MoonBit's language-level concurrency
and platform-specific runtime services still require their own qualification.
