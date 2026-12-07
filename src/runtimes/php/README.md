# PHP 8.4.13 on WASIp1

The command embeds PHP's parser and Zend engine, SPL, JSON, dates, hashing, PCRE and fibers. The upstream commit is `8bcf8ae1b31de9b8d832115d5a24fe1e5f0b500a`. The producer verifies the selected source files and exact patched digests before compiling. [Upstream identity, licenses and changes](upstream.json) · [Original source digests](upstream.sha256)

The producer builds Zend and a private wasi-libc with resumable call sites using the installed WROS compiler. Binaryen transforms fiber calls and emits standard Wasm EH for profiles that enable it. On tagged memories a fiber hands its heap allocation to the compiler for individual stack-frame tagging. Finishing a fiber returns through those frames before the allocator reclaims the backing region. A suspended fiber retains its frames and their tags until it resumes.

For tagged stacks, the bundled PCRE2 compiler keeps a separate call frame for each branch. Nested groups receive the pointer to the current branch's length accumulator. This preserves its lifetime when a pattern contains several alternatives. The Composer qualification exercises these expressions and checks the returned versions against native PHP.

The interpreter reads PHP from standard input or from its packaged project. Named files live in a passive Wasm data segment and PHP opens them through a read-only stream. PHP's include paths retain filenames, and `require_once` uses the canonical project path.

```sh
python3 -IB src/runtimes/php/build_runtime.py --cc-sdk "$WROS_C_SDK" \
  --wasm-opt "$PWD/.tmp/binaryen/bin/wasm-opt" --work "$PWD/.tmp/php-default" --jobs 6
```

[PHP user guide](../../../document/en/languages/php.md) · [简体中文](README.zh.md)
