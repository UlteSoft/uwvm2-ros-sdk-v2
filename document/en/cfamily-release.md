# Staging a C-family binary release

Each of the five Linux host manifests has four independent choices. Choose `c` for `bin/wrc`, `cpp` for `bin/wrcc`, `objc` for `bin/wroc`, or `objcpp` for `bin/wrocxx`. Each binary selection downloads its native compiler, linker, archiver, Clang resource headers, public headers, CRT objects and guest libraries. Objective-C and Objective-C++ also select the GNUstep archives, runtime receipts and the two source manifests used to build them. Xmake and the VM come from the selected official host releases. [Host tools](host-tools.md)

| Primary target | WASIp1 library profiles |
| --- | --- |
| `wasm32` | MTE off, EH on/off, threads on/off |
| `wasm64` | MTE off, EH on/off, threads on/off |
| `wasm64_adm16` | MTE on/off, EH on/off, threads on/off |

For libc++ file streams, the compiler accepts the Preview1 `fd_fdstat_set_flags` and `path_open` imports with the selected ABI's exact signatures. On wasm64 both names take the `_wasm64` suffix. Opening a file at run time requires the corresponding VM interface, a preopened directory and sufficient descriptor rights.

All sixteen profiles use Core 3.0. The C-family default is `wasm64_adm16` with MTE instrumentation and standard Wasm EH enabled and threads disabled. Use `--no-eh` to select the no-EH library. Each installed `share/toolchains/portable/distribution.json` records the native and guest SDK source commits under `sdk_producers`, the local programs' SHA-256 values, the x86-64 guest producer and the per-profile resource and receipt digests. The GNUstep receipt additionally binds its profile to the hash of the C/C++ target record. [Pointer ABI and memory selection](cfamily-linear-memories.md)

## Published selections

The per-memory ADM release provides C, C++, Objective-C, Objective-C++ and WAT on five Linux ABIs. Objective-C selections use the generic platform. Rust bindings install with `--language rust --mode bindings --no-mte` for use with an external compiler. The AssemblyScript bounded driver, Go, TinyGo, bundled Rust, Java, JavaScript, TypeScript, Python and Zig toolchains await migration from their previous compiler, runtime or pointer representation. Their source and platform bindings remain available in the repository.

## Assemble the candidate

Run the release tool from the SDK source checkout. Set `RELEASE_PARENT` to the full Git commit containing the installer and the release sources. Set the four directory variables below to absolute paths. The native producer writes `host-ARCH/candidate.json` and `host-ARCH/out/{clang,wasm-ld,llvm-ar}`. The packaging producer writes `ARCH/packages.json` beside the three archives. The guest producer writes `evidence/{frozen-inputs,producer,sysroot-inputs}.json`, `producer/bin/`, and `work/PROFILE/{package.json,objc.json,packed/}`. The output directory must be new.

```sh
python3 -I -B tools/stage_cfamily.py \
  --base-commit "$RELEASE_PARENT" \
  --compiler-commit 97bf54c963f206e8f5efc31106f0fca985d77d37 \
  --guest-commit 364e72cc6112b353abe7e777ebc7479cb317628a \
  --host-builds "$HOST_BUILDS" --host-packages "$HOST_PACKAGES" \
  --guests "$GUEST_BUILDS" --output "$CANDIDATE"
```

The tool checks the native archive and ELF hashes, host ABI, producer identities, guest recipe hashes, loose libraries and headers, every compressed resource header, and the GNUstep source snapshots. It writes changed files under `stage/`, the base commit and before/after digests in `release.json`, and the exact changed and retired path set in `release.paths0`. Replaced native archives and obsolete guest profiles are listed for retirement. A released prefix needs only its downloaded files.

To construct the candidate tree locally, use a fresh index in the output directory and the repository's installed Git LFS filter. The following commands leave the checkout and its index available for other work. Keep the tree ID with the release report. Host installation, guest execution, strict-MTE reviews and publication use their own evidence for that exact tree and its VM.

```sh
(
  export GIT_DIR="$(git rev-parse --absolute-git-dir)"
  export GIT_WORK_TREE="$CANDIDATE/stage" GIT_INDEX_FILE="$CANDIDATE/review.index"
  cd "$GIT_WORK_TREE" || exit 1
  sha256sum --quiet --check "$CANDIDATE/SHA256SUMS" &&
    git read-tree "$RELEASE_PARENT" &&
    git --literal-pathspecs add -A --pathspec-from-file="$CANDIDATE/release.paths0" --pathspec-file-nul &&
    git diff --cached --stat "$RELEASE_PARENT" && git write-tree
)
```

## Qualify the default managed C and C++ release

With an empty release index, a binary install selects the shipped EH-enabled library and produces an instrumented receipt. Generating a strict default pin requires the matching installed policy, sysroot, VM and reviewed results on each of the five hosts. The compiler and guest producer identities in the distribution catalogs identify the builds that produced those archives.

Freeze the SDK containing the public binaries, VM lock, installed policy and qualification sources. Use its full published Git revision as `SDK_COMMIT`. From that checkout, generate the input plan once and hand its printed SHA-256 to the independent host operators. It binds the language-specific SDK and sysroot closure, all three native tools and the VM ELF for each host.

```sh
runner=src/qualification/cfamily/strict_neighbors/run.py
python3 -I -B "$runner" plan --sdk-commit "$SDK_COMMIT" --output .tmp/strict-plan.json
```

On each of Linux x86-64, i686, AArch64, arm and armhf, use the matching Linux userspace and Python 3.11+. Use the public installer in the online installation phase. Run the host command from the frozen checkout with the distributed `.tmp/strict-plan.json` and its independently received `PLAN_SHA256`. The launcher uses the SDK's offline Bubblewrap and 64 GiB systemd user scope, mounts both installations read-only and puts all workload output under the fresh work directory. The host Python, both frontends and both installed VMs must have the same ELF ABI. [Isolation requirements](cfamily-mte-performance.md)

```sh
runner=src/qualification/cfamily/strict_neighbors/run.py
base="$PWD/.tmp/strict-install"
mkdir -p "$base/tmp"
export TMPDIR="$base/tmp" TMP="$base/tmp" TEMP="$base/tmp"
for lang in c cpp; do
  python3 -I -B install.py install --commit "$SDK_COMMIT" --platform generic \
    --language "$lang" --mode binary --prefix "$base/prefix" > "$base/$lang.json" || exit 1
done
cc_sdk=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["directory"])' "$base/c.json")
cxx_sdk=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["directory"])' "$base/cpp.json")
python3 -I -B "$runner" host --cc-sdk "$cc_sdk" --cxx-sdk "$cxx_sdk" \
  --plan .tmp/strict-plan.json --plan-sha256 "$PLAN_SHA256" --work .tmp/strict-host
```

The public drivers supply the default `wasm64_adm16`, Core 3.0, MTE, single-thread, standard EH, `-O3 -g` profile. Each frontend compiles live stack generations, six independent globals, an aggregate with two interior pointers, real allocation and retirement, and libc sort/format/parse calls. The default C++ guest also checks `new[]` and `delete[]`, and the driver builds its installed Herbceptions example. A separate C object and C++ guest exercise native throw, catch, rethrow and destructor cleanup using the same default EH sysroot. Both strict routes require evidence of unwinding. INT and LLVM AOT execute every final module with synchronous software tag checks. A retired object's saved numeric address is used only to read its separate tag shadow. Tag values may repeat between generations.

Review the commands, raw output, Wasm, build receipts and per-proof JSON in `.tmp/strict-host/evidence`. A completed host prints the SHA-256 of `candidates.json`. Transfer the complete evidence directory for each host and pass the five separately reviewed digests to the collector. It verifies the underlying files, settings, commands, observed values and required proofs again before writing the candidate index.

```sh
python3 -I -B "$runner" index --sdk-commit "$SDK_COMMIT" \
  --result .tmp/exports/linux-x86_64 "$X86_64_SHA" --result .tmp/exports/linux-i686 "$I686_SHA" \
  --result .tmp/exports/linux-aarch64 "$AARCH64_SHA" --result .tmp/exports/linux-arm "$ARM_SHA" \
  --result .tmp/exports/linux-armhf "$ARMHF_SHA" --output .tmp/strict-index/memory-neighbors.json
```

The reviewed index belongs at `src/compilers/cc/distribution/memory-neighbors.json` in a subsequent release commit. Each `defaults[language][host]` value is the canonical digest of its complete route. Archive the evidence directories and plan with that release. Install the index-bearing revision on each host, compile an application with `--build-receipt` using plain `wrc` and `wrcc`, and check the strict receipt against the approved route and deployment VM with `python3 -I -B "$sdk/install/qualification.py" --artifact "$wasm" --receipt "$wasm.wros-build.json" --vm "$sdk/bin/uwvm2-ros" --approved-receipt-sha256 "$APPROVED_RECEIPT_SHA256"`. The automatic pin applies to the exact default settings. Requests such as `-O0`, `--no-debug`, `--no-eh` or `--threads` use their requested profile. Adding `--require-qualified` requires an exact reviewed route.

[简体中文](../zh/cfamily-release.md)
