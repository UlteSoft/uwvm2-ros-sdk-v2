# Perl

`wrperl.py` builds a standalone Core Wasm command from an entry script and its declared modules. The bundled interpreter is Perl 5.42.0. A build reads the installed interpreter, verifies its SHA-256 digest and places the project's original file bytes in its passive data segment.

## Install and build from a project directory

Start in an empty directory. This commit provides both serial and threaded Perl. The commands install its binary package, then build and run the readings project outside the installation prefix.

```sh
set -e
SDK_COMMIT=fe9fa48298129466d809fa2b74ac95106ffa3872
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
curl -fsSL --retry 2 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
echo '80f6a7eb9c7109abe3e4ce86180fe720ba4446a73354269ed72ad53d243552bb  install.py' | sha256sum -c -
python3 -IB install.py install --commit "$SDK_COMMIT" --language perl --platform generic --mode binary --prefix "$PWD/sdk" > selection.json
UWVM_ROS_SDK_ROOT=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
export UWVM_ROS_SDK_ROOT
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
cp -R "$UWVM_ROS_SDK_ROOT/examples/perl" readings-project
cd readings-project
wrperl.py --entry main.pl -o readings.wasm main.pl lib/Readings.pm
wrperl.py --run int main.pl lib/Readings.pm --args 18 21 27
xmake f -y
xmake build
xmake test readings/int
```

The example prints `samples=3 mean=22.0`. The command keeps the project's relative paths under `/wros/perl/app`. Perl searches its `lib` subdirectory, the project root and the interpreter's bundled modules. Script arguments, standard input, standard error, `__FILE__` and `__DATA__` use Perl's ordinary interfaces. Use `wrperl.py --run int -` to read a script from standard input.

The interpreter bundles `Text::Tabs`, `Text::Wrap` and the `re` pragma used by `Text::Wrap`. Its statically linked `mro` XS extension supports C3 multiple inheritance, `next::method` and inherited method lookup through `overload`. Projects can use these modules directly. Loading additional native XS extensions requires further qualification.

The producer at `8af42c0dcb54` also generates Perl’s `Config` and `XSLoader` from each target configuration. Applications using those templates can load an upstream copy of `mro.pm` through `XSLoader` and query `$Config{ptrsize}` for the guest pointer size.

The installation pinned above contains eleven WASIp1 templates. Four pointer and instrumentation configurations each have a serial and a threaded EH template. Three serial configurations also have a no-EH template. `--target wasm32` and `--target wasm64` select a plain pointer ABI. `--target wasm64_adm16` selects ADM16 with MTE by default and accepts `--no-mte`. For execution, `--memtag-mode no|unchecked|checked` selects the VM's tag behavior.

## Interpreter threads

A release manifest with `"ithreads": true` supplies four additional EH templates. Select `--threads` to use Perl’s `threads` and `threads::shared`, including `create`, `join`, `:shared` and `lock`. The bundled modules include their static XS dependencies. A worker receives a cloned Perl interpreter and shares variables marked with `:shared`.

Continue from the readings project directory to build and run the shared-lock example.

```sh
cd threads
wrperl.py --threads --run int thread-shared.pl
xmake f -y
xmake build
xmake test thread-shared/int
```

The shared-lock example prints `shipment locked_total=42 subtotal_join=12,30`. Xmake reports the exit status in its test summary.

## Exception handling in serial Perl

Releases whose `share/uwros/perl/wasm64_adm16-wasip1/release.json` contains `"serial_noeh": "nomte"` include three additional serial templates for ordinary wasm32, ordinary wasm64 and uninstrumented ADM16. These templates implement Perl `eval` and `die` using saved continuations. From the readings project directory, compile and run one with

```sh
wrperl.py --target wasm64_adm16 --no-mte --no-eh --run int main.pl lib/Readings.pm --args 18 21 27
```

The instrumented no-EH template still fails nested exception recovery. Threaded no-EH templates are pending.
