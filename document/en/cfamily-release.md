# Staging a C-family binary release

Each of the five Linux host manifests has four independent choices. Choose `c` for `bin/wrc`, `cpp` for `bin/wrcc`, `objc` for `bin/wroc`, or `objcpp` for `bin/wrocxx`. Each binary selection downloads its native compiler, linker, archiver, Clang resource headers, public headers, CRT objects and guest libraries. Objective-C and Objective-C++ also select the GNUstep archives, runtime receipts and the two source manifests used to build them. Xmake and the VM come from the selected official host releases. [Host tools](host-tools.md)

| Primary target | WASIp1 library profiles |
| --- | --- |
| `wasm32` | MTE off, EH on/off, threads on/off |
| `wasm64` | MTE off, EH on/off, threads on/off |
| `wasm64_adm16` | MTE on/off, EH on/off, threads on/off |

All sixteen profiles use Core 3.0. The C-family default is `wasm64_adm16` with EH and MTE enabled and one thread. Each installed `share/toolchains/portable/distribution.json` records the native and guest SDK source commits under `sdk_producers`, the local programs' SHA-256 values, the x86-64 guest producer and the per-profile resource and receipt digests. The GNUstep receipt additionally binds its profile to the hash of the C/C++ target record. [Pointer ABI and memory selection](cfamily-linear-memories.md)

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

[简体中文](../zh/cfamily-release.md)
