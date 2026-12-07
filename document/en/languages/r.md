# GNU R projects

[简体中文](../../zh/languages/r.md)

Install the GNU R 4.5.1 base interpreter for the generic platform. The installation includes eight guest images, the project packager, Xmake and the host VM. The installer verifies the archives and the unpacked Wasm files. The commands use a commit installed anonymously on all five Linux hosts. The final command runs both INT and AOT. To run the verified interpreter case separately on an Arm host, use `"$UWVM_ROS_SDK_ROOT/bin/xmake" test readings/int` in the example project.

```sh
set -e
SDK_COMMIT=6f71005e5632cddf5b436b33fce5ac532bc1435a
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
if ! curl -fsSL --retry 2 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
then
    curl -fsSL --retry 2 -H 'Accept: application/vnd.github.raw+json' \
        'https://api.github.com/repos/UlteSoft/uwvm2-ros-sdk-v2/git/blobs/b75923d083c5a5628a23425e0964a42b7d938b59' -o .tmp/install.blob
    python3 -IB - <<'PY'
import base64
import json
from pathlib import Path

data = Path(".tmp/install.blob").read_bytes()
if data.lstrip().startswith(b"{"):
    data = base64.b64decode(json.loads(data)["content"])
Path("install.py").write_bytes(data)
PY
fi
echo 'd445443ca14cacf08fbbe90c79f80500eb09200363c1f18b1525707d906e6a53  install.py' | sha256sum -c -
python3 -IB install.py install --commit "$SDK_COMMIT" --language r --platform generic --prefix "$PWD/sdk" > selection.json
UWVM_ROS_SDK_ROOT=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
export UWVM_ROS_SDK_ROOT
cp -R "$UWVM_ROS_SDK_ROOT/examples/r" readings-project
cd readings-project
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The example reads four binary samples, sources a second R file and computes a weighted sum with base R. It writes a second, shorter value to the same RDS file and checks its length and contents. Both Xmake tests expect `samples=4 weighted=528`. To build an external project, include `tools/xmake/ros.lua` from the installed prefix, set the language to `r`, select the entry script with `set_wros_entry` and declare scripts and assets with `add_files`. Use `set_runargs` or pass arguments to `xmake run`.

On x86_64, i686, AArch64, ARM soft-float and ARM hard-float, the CLI and Xmake built byte-identical Wasm from the example outside the installation. All five hosts ran the example offline with Xmake INT. Both x86 hosts also passed Xmake AOT. The three Arm hosts ran under full-system QEMU. Each installation started with an empty Git metadata cache and reused distribution archives verified by SHA-256.

The five-host matrix used commit `32feb498270b320f4ee2af98a59bff64d97b827f`. Each host passed 27 interpreter checks. On x86_64 and i686, both the CLI and Xmake passed AOT execution in all three runtime MTE modes. On AArch64, ARM soft-float and ARM hard-float under system QEMU, all 18 AOT executions of the qualification project reached the default 600-second timeout.

A separate CLI matrix exercised all eight EH images on x86-64 and i686. Both hosts returned the same output bytes as native GNU R for all 24 cases each, including shared memory and the three runtime modes on instrumented images. Each host contributed 18 new executions and six matching runs from the same installed commit.

## Package or run a project

```sh
WRR="$UWVM_ROS_SDK_ROOT/bin/wrr.py"
"$WRR" --entry main.R --project-root . -o readings.wasm -- main.R lib/calibration.R data/samples.bin
"$WRR" --run int --entry main.R -- main.R lib/calibration.R data/samples.bin --args "trial 1" --verbose
printf '%s\n' 'cat(6L * 7L, commandArgs(TRUE), "\n")' | "$WRR" --run int - --args first
```

Pass one directory to package its regular files recursively. Directory discovery skips `.git`, `.tmp`, `.xmake`, `build` and the selected output file. An explicit file list gives exact control over the bundle. The default entry is `main.R` or the only declared R script. A project with several scripts can select any declared `.R` or `.r` entry. File names are relative to the project root and use UTF-8. Each name can use up to 4,000 bytes and each component up to 255 bytes. The complete command can use up to 128 MiB. The packager rejects symlinks, duplicate inputs and files outside the root.

The output contains GNU R, its startup files, timezone database and the selected project bytes. R starts with the extracted project root as its working directory. Calls such as `file.exists`, `sys.source`, `readBin`, `tempfile` and `saveRDS` use R's ordinary file interface. Arguments after `--args` reach `commandArgs(trailingOnly = TRUE)`, including empty strings and arguments beginning with a dash. With `--run int -` or `--run aot -`, R reads program text from the guest's stdin.

The SDK runner creates a fresh directory under the writable project's `.tmp`, mounts only the private scratch directory at `/scratch` and removes it when execution finishes. It grants that directory file creation, reading, writing, enumeration and cleanup. To execute a previously built command independently, copy the Wasm file to another writable directory and run the installed runner there.

```sh
python3 -IB "$UWVM_ROS_SDK_ROOT/tools/xmake/run_guest.py" readings.wasm \
    --engine int --core 3.0 --memory64 --adm --mte --eh --no-threads --query r-runtime \
    --r-arg="trial 2"
```

For another WASI deployment, supply a private writable preopen at `/scratch`, or set `TMPDIR` to another absolute private preopen. Guest arguments following the executable name go to the embedded script. The program, its data and the evaluator travel together in the Wasm file.

## Guest profiles and packages

The default is Core 3.0, wasm64 ADM16 with MTE and native Wasm EH, with threads disabled. The release covers wasm32, wasm64 and wasm64 ADM16, each with single-threaded and shared-memory variants. ADM16 also offers `--no-mte`. Select profiles with `--target`, `--threads` or `--no-threads`, and `--mte` or `--no-mte`. The runtime tag modes are `--memtag-mode no`, `unchecked` and `checked` on the packager's run path. GNU R's nonlocal exits use native exception handling and the interpreter requires `--eh`.

In SDK revision `2228c88d7342406e8d176ce8f24731402efc16fc`, the shared R templates lack the WASIp1 worker export. The current producer links `wasi_thread_start(i32, i32)` and requests shared `env.memory` from an owner. Publishing the replacement requires rebuilding the templates and exercising a worker in the VM.

The installed R package is **base**. It includes the evaluator, base functions, PCRE2, serialization, compression, built-in BLAS and timezone support. Standard companion packages such as `stats`, `utils`, `methods` and `compiler` require separate guest builds. See the producer and source provenance for details. [Runtime source](../../../src/runtimes/r/README.md) · [Upstream release and local changes](../../../src/runtimes/r/upstream.json)
