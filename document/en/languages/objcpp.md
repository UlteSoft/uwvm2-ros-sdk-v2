# Objective-C++

[Typed pointers, secondary memories and imports](../cfamily-linear-memories.md)

The `wrocxx` frontend builds a Core Wasm guest from `.mm` source using the GNUstep and WROS headers in the selected SDK. Its default profile is single-threaded `wasm64_adm16` with WasmMTE instrumentation enabled and standard Wasm EH off. Use `--target wasm32` or `--target wasm64` for plain memory, or select `--threads`, `--no-mte` and `--eh` independently on the ADM16 target. EH-enabled profiles include GNUstep libobjc2 and libc++abi for standard Wasm exception unwinding. One invocation can compile and link `.m`, `.mm` and `.cc` translation units in their respective languages. Earlier execution results identify their own compiler and VM revisions. [Release profiles](../cfamily-release.md) · [GNUstep qualification](../../qualification/objc-library-matrix.json)

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrocxx" --platform generic --reactor --export _start main.mm -o scene.wasm
```
