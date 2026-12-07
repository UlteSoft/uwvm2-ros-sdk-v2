# PHP projects

Install the `php` language for the `generic` platform with the SDK's root `install.py`. The installation contains the Python packager, guest interpreters, Xmake rules and the host VM. Set `UWVM_ROS_SDK_ROOT` to the printed PHP selection directory and run these commands from an external project containing `main.php` and `lib/charges.php`.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --entry main.php -o billing.wasm main.php lib/charges.php
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --run int --entry main.php main.php lib/charges.php
```

A project directory uses `main.php` as its entry. Use `--project-root` and an explicit file list to include additional assets. PHP can load them using `__DIR__`, `require_once` or `file_get_contents`. Named files share the read-only `wros://project/` namespace inside the resulting Wasm. The CLI also accepts `--run int -` to execute standard input.

The default is wasm64 ADM16 with EH, single-threaded memory and MTE instrumentation. Select `--target wasm32`, `--target wasm64` or `--target wasm64_adm16`, and adjust `--threads`, `--no-eh` or `--no-mte` as required. Runtime tag modes on an instrumented guest are `--memtag-mode no`, `unchecked` and `checked`. The threaded profile supplies a shared Wasm memory. PHP Fiber uses cooperative suspension within the request.

The installed `examples/php` directory contains a complete Xmake project. Copy it into a writable directory before running Xmake.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/php" billing-project
cd billing-project
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

[PHP interpreter sources](../../../src/runtimes/php/README.md)

## Resolve driver versions with Composer Semver

Copy the installed project into a writable directory. It includes Composer Semver 3.4.4 and resolves the constraints of three applications. Its expected output is shown below.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/php/composer-semver" versions-project
cd versions-project
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --entry main.php -o versions.wasm .
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -v
```

```text
controller 1.8.4
gateway 2.3.1
recorder 3.0.0
```
