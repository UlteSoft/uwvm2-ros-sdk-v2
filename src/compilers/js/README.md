# QuickJS for WROS

[中文](README.zh.md)

QuickJS 2026-06-04 is based on upstream commit `3d5e064e9dd67c70f7962836505a7fa067bf0a4e`. The editable release sources and MIT license are in `quickjs/`. The upstream archive and the selected original and adapted files have SHA-256 entries in `upstream.json` and `quickjs/official-source.json`. The WASIp1 adaptation gives separately managed objects separate allocations and enables the upstream Atomics implementation for thread profiles.

With the installed C SDK path in `C_SDK`, build the default runtime from this directory. A build directory under the project supplies working storage.

```sh
mkdir -p .tmp/quickjs/default
python3 -IB build_runtime.py --cc-sdk "$C_SDK" --output .tmp/quickjs/default
python3 -IB link_image.py --cc-sdk "$C_SDK" --archive .tmp/quickjs/default/libquickjs.a --output .tmp/quickjs/default
```

For the release, build ordinary wasm32, ordinary wasm64, wasm64 ADM16 and wasm64 ADM16 with MTE. Each has an EH and a thread switch. `package_release.py --output DEST .tmp/quickjs/*/image.json` verifies all 16 image and library receipts and writes one reproducible tar.xz archive under each of `wasm32-wasip1/wrjs`, `wasm64-wasip1/wrjs` and `wasm64_adm16-wasip1/wrjs`. The ADM16 archive contains all eight ADM16 profiles. The default interpreter uses MTE and EH with threads disabled.

A binary installation provides `wrjs.py`. It embeds an external application's modules in the precompiled interpreter. Selecting ROS operations links a small C adapter and the matching installed library. Each WASI or ROS import remains subject to the VM's permissions. [Build JavaScript applications](../../../document/en/languages/js.md)
