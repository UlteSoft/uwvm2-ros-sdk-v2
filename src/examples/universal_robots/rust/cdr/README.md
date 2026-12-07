# universal-robots-dashboard (universal_robots / rust)

Universal/sub-project Core WebAssembly example `universal-robots-dashboard` targeting platform `universal_robots` in language `rust`.

## Build and Test with Xmake

```sh
xmake build
xmake test -j1
xmake run
```

Uses official `ros.lua` controls in [xmake.lua](xmake.lua) (`set_wros_*` / `add_wros_*`). Switch guest ABI via `xmake f -a wasm64_adm16|wasm64|wasm32`.

## Build and Test with Pure Python (`build.py`)

```sh
python3 build.py configure --abi wasm64_adm16
python3 build.py build
python3 build.py test
python3 build.py run
python3 build.py info --json
```

Uses [`build.py`](build.py) powered by the SDK's `tools/xmake/wros_build.py` driver with zero dependency on Xmake. Outputs are stored under `build/py/` cleanly alongside Xmake's `build/`.
