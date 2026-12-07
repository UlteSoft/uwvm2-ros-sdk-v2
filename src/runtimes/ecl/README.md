# Embeddable Common Lisp for WASIp1

[简体中文](README.zh.md)

This port builds the ECL 26.5.5 evaluator, CLOS, GMP and the bundled conservative collector as a Core Wasm command. The upstream Git commit is `74780fa2cd2874889793a657d55b557488d3e346`. The source inventory records the original Git blob and the port digest for each changed file. [Source inventory](upstream.json) · [Licenses](upstream/LICENSE)

ECL stores a fixnum or a character directly in a pointer-sized Lisp object word. Its high bits carry data. On a masked memory, boxed equality and EQ hashing preserve the whole immediate word, while identity comparisons for heap objects use their ADM address. The native Lisp compiler emits this distinction in the C it generates for guest CLOS and the standard library. The stack spill pass exposes live Wasm locals to the collector. When the collector scans a region containing several allocation tags, it reads each root slot with the tag of that slot and retains the complete reference stored inside.

## Build the interpreter

Use an installed binary WROS C SDK for `C_SDK` and a WROS Binaryen `wasm-opt` built on the producer host. The native bootstrap requires a C compiler, GNU Make, a shell and GMP development headers. Run from the SDK source directory with a writable project disk. Each build writes the validated interpreter and `producer.json` into a new directory.

```sh
python3 -IB src/runtimes/ecl/build_runtime.py \
  --sdk "$C_SDK" --wasm-opt "$WASM_OPT" \
  --target wasm64_adm16 --mte --work "$PWD/.tmp/ecl-build" \
  --output "$PWD/.tmp/ecl-adm16-release"
```

The producer also accepts `--target wasm32`, `--target wasm64` and `--target wasm64_adm16 --no-mte`. These builds use Wasm EH and a single-threaded ECL runtime. To reuse the native Lisp compiler, pass `--host-prefix` with an installation built from these sources. The producer verifies the source tree, the generated CLOS identity code on ADM, the memory declaration, WASIp1 imports and the command entry point. [Binaryen producer](../../compilers/binaryen/README.md)
