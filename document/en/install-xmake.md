# Install an SDK and build a guest

[中文](../zh/install-xmake.md)

Use the same `--prefix` and full `--commit` for `list`, `plan` and `install` to reuse verified downloads. After obtaining the commit and its trees from GitHub, the bootstrap stores the Git metadata and second stage in `.cache/git-metadata/` under the prefix. A later invocation validates the pack, commit and installer blob in a fresh Git repository. The second stage caches selected JSON manifests in `.cache/git-manifests/` by their verified Git blob IDs. Selected package archives use the separate SHA-256 cache.

Use Python 3.11 or later and Git. The current installer resolves prebuilt packages for the selected language and Linux userspace. It verifies and expands the compiler, sysroots and interfaces, then places Xmake and uwvm2-ros under the selected prefix. A host still awaiting a pinned VM release reports the missing asset at both `plan` and `install`. Earlier pinned examples below use the installer shipped at their respective revisions. [Current quick start](../../README.md#install-from-the-current-main-revision) · [Host tools](host-tools.md)

## Guest runtime archives

The modified WASIp1 runtime archives in `bin/packages/` use the guest pointer ABI as their directory name. `wasm32-wasip1` and `wasm64-wasip1` contain plain-memory builds. `wasm64_adm16-wasip1` contains the builds whose 64-bit linear memory masks the top 16 address bits. The default guest uses ADM16, MTE instrumentation, Wasm EH and a single thread.

The interpreter packages include both instrumented and uninstrumented ADM16 builds. To run an instrumented guest with checks disabled, select the VM memory-tag mode at execution time. The same Wasm file retains its ADM16 memory declaration across `no`, `unchecked` and `checked` modes. For example, `wrlua.py --run int --memtag-mode no main.lua` selects the instrumented default. Use `--target wasm64_adm16 --no-mte` to build with an uninstrumented interpreter. The install prefix identifies the guest variant in `shared/<triple>/<flavor>` and `lib/<triple>/<flavor>`.

In a new Linux project directory, install the pinned Lua release and build `main.wasm` once. The command below runs it with runtime tag operations disabled.

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
rev=16e6b6dc87589784035809b38d7741c662f08532
curl -fsSL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$rev/install.py" -o install.py
python3 -IB install.py install --commit "$rev" --platform generic --language lua --mode binary --prefix "$PWD/sdk" > selection.json
sdk=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
printf '%s\n' 'print("ADM16", 6 * 7)' > main.lua
python3 -IB "$sdk/bin/wrlua.py" -o main.wasm main.lua
python3 -IB "$sdk/tools/xmake/run_guest.py" "$PWD/main.wasm" --workdir "$TMPDIR" \
  --engine int --core 3.0 --query lua-runtime --memory64 --adm --mte --eh --no-threads --memtag-mode no
```

The program prints `ADM16` and `42`. Repeat the last command on the same file with `--memtag-mode unchecked` to maintain tags without checking accesses, or `--memtag-mode checked` to maintain and check tags. Use `--engine aot` to run the same module with LLVM AOT.

## Identify the Linux host ABI

Run the pinned installer in a new directory. The `host` field identifies the native package ABI for the running Python process. `host_selections` lists the languages recorded for that host at the selected revision.

```sh
hostrev=084c206553f46cbe1f421e9c2f9ef5855f128c08
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
curl -fsSL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$hostrev/install.py" -o install.py
python3 -I -B install.py list --commit "$hostrev" --prefix "$PWD/sdk"
```

Two Cortex-A15 QEMU systems reported `armv7l` and `AT_HWCAP=4176086`. The installer selected `linux-arm` for the armel Python ELF flags `0x05000200` and `linux-armhf` for the armhf flags `0x05000400`. It also checks known ELF interpreters and compares each package’s hardware requirements with the VFP and NEON capabilities available to the process. At this revision `list` passed on five hosts, and x86_64 had published language selections. [Five-host results](../qualification/linux-host-abi-084c2065.json) · [Arm ELF specification](https://github.com/ARM-software/abi-aa/blob/main/aaelf32/aaelf32.rst)

## Build the ABB WAT example on five Linux hosts

This candidate passed GitHub installation on native x86_64 and i686 and on AArch64, ARM soft-float and ARM hard-float userspaces under QEMU System. Copy the example outside the installation prefix. The bundled tools then build it offline and test it with the interpreter and AOT engine. Both 32-bit ARM runs used a Cortex-A15 with VFPv3, D32 and NEON. Disabling VFP on the soft-float system made the installer reject the package because Xmake requires VFP. [Five-host results and four rebuild digests](../qualification/abb-wat-five-hosts-c5053769.json)

```sh
mkdir -p abb-wat-check && cd abb-wat-check
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp" XMAKE_TMPDIR="$PWD/.tmp"
export XMAKE_GLOBALDIR="$TMPDIR/xmake-global" XMAKE_CONFIGDIR="$TMPDIR/xmake-config"
rev=c5053769afe1f08d38dbd6ca835ef98abd1df11e
curl -fsSL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$rev/install.py" -o install.py
python3 -I -B install.py install --commit "$rev" --language wat --platform abb --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -I -B -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
unset WROS_VM
cp -R "$UWVM_ROS_SDK_ROOT/examples/abb/wat" my-project
cd my-project
xmake build
xmake test -j1
```

## Build your first module

The example pins the bootstrap revision and the SDK revision separately. The bootstrap downloads the selected commit’s `install/install.py`. The output records the full SDK commit and absolute installation directory.

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
export TMP="$TMPDIR" TEMP="$TMPDIR" XMAKE_TMPDIR="$TMPDIR"
bootstrap=35160a793faaca9ea7de9d6820687288b5373a78
revision=36c098e85098d7ccc26562972af32f47aafe7560
curl -fsSL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$bootstrap/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --platform generic --language wat --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export WROS_VM="$(command -v uwvm2-ros)"
cp -R "$UWVM_ROS_SDK_ROOT/examples/wat" my-guest
cd my-guest
xmake build
xmake test -j1
xmake run
```

If the VM lives outside `PATH`, set `WROS_VM` to its absolute executable path. `xmake build` produces a Core Wasm module under the project's `build` directory. The two tests invoke separate VM processes, execute the guest-defined `_start` and propagate guest traps or unsuccessful exits. The WAT example queries the host ABI and checks a signed conversion. After installation the compiler, Xmake adapter and examples operate offline.

## Select a release, language and platform

From the directory containing `install.py` and `selection.json`, use `python3 install.py list --commit "$revision"` to print the choices in the selected revision. Use `--commit` followed by its full 40-character lowercase ID to pin a revision. To pin the bootstrap too, use that ID in the raw GitHub URL in place of `main`. `plan` lists the selected repository files and the native program destinations before fetching them.

```sh
REV="$(python3 -c 'import json; print(json.load(open("selection.json"))["commit"])')"
python3 install.py plan --commit "$REV" --platform unitree --language cpp --prefix "$PWD/sdk"
python3 install.py install --commit "$REV" --platform unitree --language cpp --prefix "$PWD/sdk"
```

- `c` installs native `bin/wrc`, C headers and the sixteen WASIp1 profiles.
- `cpp` installs native `bin/wrcc`, independent C++ headers and the sixteen WASIp1 profiles.
- `wat` installs native `bin/wrwat`, the Core Wasm assembler with WasmMTE support.
- `objc` and `objcpp` install `bin/wroc` and `bin/wrocxx` with the generic GNUstep headers and libraries.
- `rust --mode bindings --no-mte` installs the experimental `no_std` Rust crate and project. The adapter uses upstream `rustc` for `wasm32-unknown-unknown` with `panic=abort`, MTE and EH disabled. Provision the target once with `rustup target add wasm32-unknown-unknown`. Use `WROS_RUSTC` to select a particular installed compiler. [Rust target documentation](https://doc.rust-lang.org/rustc/platform-support/wasm32-unknown-unknown.html)

`generic` selects the common scene ABI. `unitree` additionally installs the Go2 read-only low-state contract and an executable example at `examples/unitree/<language>`. It decodes a recorded driver result in guest memory. Live telemetry requires the operator to provide the matching authorized attachment. The selected platform's local guide is at `platform/<platform>/README.md`. [Pinned Unitree provider contract](https://github.com/UlteSoft/wasmros-deployer/blob/69e5e1be8fe3d669af962e5f63c147959ec45ad7/tests/support/unitree_low_state_contract.txt)

The per-memory ADM release provides C, C++, Objective-C, Objective-C++ and WAT on five Linux ABIs. Objective-C selections use the generic platform. On Linux x86-64, `--language rust` installs the native `wrrs` driver and the precompiled WASIp1 standard libraries. Rust bindings install with `--language rust --mode bindings --no-mte` for use with an external compiler. Run `install.py list --commit REV` with a full commit ID to list selections for the current host.

Public platform bindings live under `include/u2rosv2/platform` and common interfaces under `include/u2rosv2/universal`.

Choose any other platform ID printed by `install.py list` to install its read-only guest decoder and an Xmake project at `examples/<platform>/<language>`. For example, `--platform agilex` reads the Scout battery management message, while `--platform fourier` reads the Aurora simulator's LCM feedback. The platform guide identifies the input boundary, representation, named fields and immutable upstream sources. The sample program uses constructed inputs and runs offline.

Git object IDs bind the selection to the requested commit. The C-family catalog and VM release lock come from that same SDK revision. The installer verifies each LFS payload's size and SHA-256. Each SDK-built native compiler archive uses a single-member USTAR `.tar.xz` with separate compressed and executable hashes. The installer checks the member name, size, executable mode and ELF architecture, stages the selected tree privately, then publishes it under `<prefix>/<commit>/<platform>/<language>/<mode>` on x86-64. Other Linux hosts add their ABI directory after the commit. A repeated installation checks the installed files. `selection.json` inside the selection records the installed paths, sizes, modes and hashes.

The C-family Xmake adapter defaults to `wasm64_adm16`. Use `xmake f -a wasm32`, `xmake f -a wasm64`, granular `set_wros_*()` setters such as `set_wros_abi("wasm64_adm16")` / `set_wros_mte(false)`, or `set_wros_profile({abi = "wasm64_adm16", mte = false})` to select another profile. [C-family release profiles and dependency pins](cfamily-release.md) · [Xmake & Python build reference](python-build.md)

## Build and test with Python (without Xmake)

Every installed selection includes the pure-Python driver `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py` and an executable `build.py` inside every example project. You can configure, build, test (`int` + `aot`), run, inspect, and clean any guest project with Python 3.11+ alone:

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/wat" my-guest
cd my-guest
python3 build.py build
python3 build.py test
python3 build.py run
python3 build.py info --json
```

You can also invoke `wros_build.py` directly on any directory containing `build.py`, `wros_project.json`, or `xmake.lua`:

```sh
python3 -I -B "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" test -C my-guest --engine both
```

Outputs are written under `build/py/<abi>/<mode>/` so Xmake (`build/wasm-wasip1/...`) and Python builds coexist cleanly in the same directory. [Full Xmake DSL & Python build guide](python-build.md)

## Rebuild a compiler from source

Use the current root installer and pin the same SDK revision for a source rebuild. The separate `rebuild` action retrieves the selected compiler's source and builds the chosen C-family or WAT frontend. Preview the operation with `plan --mode source`. For WAT on Linux x86-64, the default source selection downloads the official Rust 1.98.0 compiler, Cargo and host standard library from the selected SDK commit, together with the locked Cargo workspace. The build verifies the archives and selected member hashes in `src/compilers/wrwat/bootstrap.json` before using them. The installer records the actual executable hash.

```sh
python3 install.py rebuild --commit "$REV" --platform franka --language wat --prefix "$PWD/sdk"
```

The initial download needs Python 3.11+, Git, HTTPS access to GitHub, and trusted CA certificates. After download the native WAT build can run offline. Supply a GNU/Linux x86-64 host with a working `cc` linker driver in `/usr/bin:/bin`, glibc development startup objects and libraries, libgcc, zlib, and GNU `/usr/bin/strip`. The Rust compiler, its LLVM libraries, GNU-flavor LLD and Cargo come from the selected archives. For a later offline rebuild, run `python3 -I -B "$UWVM_ROS_SDK_ROOT/src/compilers/wrwat/rebuild.py" --output "$PWD/wrwat"` with a new output path. To use an existing matching official toolchain instead, pass `--rust-bin /path/to/rust/bin` when rebuilding. This override skips the three archives. [Official Rust 1.98.0 host distributions](https://static.rust-lang.org/dist/2026-08-20/channel-rust-1.98.0.toml)

For C/C++, provision CMake 3.26 or later, Ninja and a working native LLVM prefix with `bin/clang`, `bin/clang++` and `bin/ld.lld`. The rebuild compiles the vendored native compiler, linker and archiver once, then builds the sixteen WASIp1 profiles from the selected revision. Use `--jobs` to set the C/C++ rebuild parallelism.

```sh
python3 install.py rebuild --commit "$REV" --platform generic --language cpp \
    --bootstrap /path/to/host-llvm --jobs 4 --prefix "$PWD/sdk"
```

From a source checkout, release maintainers can rebuild just one guest target. Supply the published Clang, LLD and archiver in a toolchain prefix with `bin/{clang,clang++,wasm-ld,llvm-ar,llvm-ranlib,llvm-nm,llvm-config}` and the published Clang 23 headers under `lib/clang/23/include`. The recipe checks the released program and header hashes before compiling. The target receipt records the input source digest, helper tool digests and the selected ABI.

```sh
python3 -I -B src/compilers/cc/rebuild.py --toolchain /path/to/producer \
    --target wasm64_adm16 --core 3.0 --eh --mte --no-threads --language cpp \
    --work "$PWD/.tmp/target-build" --prefix "$PWD/.tmp/target-release" --jobs 4
```

For a wasm64 binary release, merge the generated files in `include/sysroot/c/` and `include/sysroot/c++/` into the matching repository directories. Each shared file must match the producer receipts of every profile that uses it. Copy the profile's link inputs from `lib/wasm64-wasip1/<flavor>/` and its `sysroots.json` and `clang-resource-headers.tar.xz` from `share/toolchains/portable/sysroots/wasm64-wasip1/<flavor>/`. Publish the resulting library entries in the native and cross-host distribution catalogs.

## Configure your Xmake target

Include the installed `tools/xmake/ros.lua`. Set the target kind to `binary`, select its language, declare its source files and export a guest-defined `_start`. C and C++ targets can contain multiple translation units, use `add_includedirs`, `add_defines` and `add_wros_exports`. Rust takes one crate root. WAT takes one text module. Use `add_wros_operations` for exact ROS imports and `add_wros_wasip1_imports` for exact Preview 1 fields. `set_wros_test_queries("abi")` gives the local test VM the read-only ABI query. A local test with no query requests runs without that grant. [WAT import names and signatures](languages/wat.md)

The C-family SDK installs the WASIp1 headers in `include/sysroot/c/`, libc++ and Herbceptions in `include/sysroot/c++/`, and the GNUstep headers for Objective-C selections in `include/sysroot/objc/`. For example, the source for `<stdio.h>` is `include/sysroot/c/stdio.h`, and the source for `<vector>` is `include/sysroot/c++/vector`.

The installer checks each header against the profile's producer receipt, then links it into the multiarch sysroot that Clang uses automatically. It selects `wasi/version.h` from `c/config/mte/` or `c/config/nomte/` and libc++'s `__config_site` from `c++/config/threads/` or `c++/config/single/`. EH profiles also expose the libunwind headers. The static archives and startup objects live under `lib/<triple>/<flavor>/`. The receipt and archive of Clang's built-in resource headers live under `share/toolchains/portable/sysroots/<triple>/<flavor>/`.

C-family targets can use `add_links("wasi-emulated-mman")` to link an optional archive from the selected sysroot. The same project can pass `-lwasi-emulated-mman` when invoking its compiler directly.

```lua
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))
target("controller")
    set_kind("binary")
    set_language("cpp")
    set_ros_platform("generic")
    set_wros_profile({abi = "wasm64_adm16", core = "3.0", memory64 = true,
                      mte = true, eh = true, threads = false, std = "c++20"})
    add_files("controller.cpp")
    set_wros_test_queries("abi")
    add_wros_tests("int", "aot")
target_end()
```

The C-family default is Core 3.0, `wasm64_adm16`, with MTE instrumentation and standard Wasm EH enabled and threads disabled. Set `eh = false` to disable native exception handling. The C++ driver enables Herbceptions independently. Choose `wasm32` or `wasm64` for plain primary memory and disable MTE. WAT memory declarations specify each actual memory type.

On wasm32, C/C++ pointers and the primary linear memory are 32-bit with either VM memory64 setting. On wasm64, pointers, `size_t` and primary linear memory addresses are 64-bit. This LLVM backend requires `--memory64` for wasm64 and rejects `--target wasm64 --no-memory64`. This target uses UWVM's Preview 1 extension with `*_wasm64` imports under `wasi_snapshot_preview1`. Deployment requires a VM that implements the extension and grants the application's imports.

## Source bindings

Use `--mode bindings` when the compiler or runtime is supplied separately. The `list` action reports `binding_languages` and `robot_state_bindings`. A binary installation never falls back to the source selection.

```sh
python3 install.py plan --commit "$SDK_COMMIT" --platform boston_dynamics --language go --mode bindings
python3 install.py install --commit "$SDK_COMMIT" --platform robot_state --language rust --mode bindings
```

The generic interface, 36 regular platforms and robot_state each provide 32 source selections. The five direct and 27 bridged robot_state clients all support [read-only Guest sessions](../../platform/robot_state/GUEST.md). Verify availability of host compilers, guest libraries and runtimes separately.

Run `python3 src/qualification/installer/portable_bindings.py --work "$PRIVATE_DISK"` to install and recheck the local files with each host configuration. This offline check covers the package contents. Verify the published archive, compiler, guest and hardware independently.

## Select separate build and deployment hosts

Run on a Linux machine with a prebuilt compiler and pin an SDK commit that includes this feature. This example builds Wasm with the local Rust compiler for a Linux armhf deployment. Obtain the expected ELF digest independently from the reviewer.

```sh
python3 install.py install --commit "$SDK_COMMIT" --prefix "$PREFIX" \
  --platform robot_state --language rust --deployment-host linux-armhf \
  --deployment-vm "$APPROVED_VM" --deployment-sha256 "$APPROVED_VM_SHA256"
```

The result identifies build_host, compiler, deployment_host and deployment_vm. Only the runtime kit and its loader dependencies are staged for the target. Installation never executes the target VM. Without a supplied ELF the installer uses the pinned runtime for that commit. A missing platform marker fails installation. Confirm import compatibility, signing and deployment approval on the target.

Omitting --deployment-host keeps native selection rules. Specifying the deployment host does not produce a compiler executable for that host. Some language selections return a separate bindings directory and need a runtime or link step as described in the Guest session guide.
