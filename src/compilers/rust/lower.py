#!/usr/bin/python3
"""Run the SDK WebAssembly backend on Rust bitcode before linking a guest."""
from pathlib import Path
import os
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))

from profiles import APPLICATION_ISA, SDK, Instructions, c_library_dir, link_flags, select
from compiler import compiler_environment, expand_responses

TOOLS = Path("share/toolchains/portable/bin")
BITCODE_MAGICS = (b"BC\xc0\xde", b"\xde\xc0\x17\x0b")
WASM_MAGIC = b"\0asm"


def magic(path):
    with path.open("rb") as stream:
        return stream.read(4)


def lower_bitcode(sdk, profile, source, output, *, optimize="2", debug=False, isa=APPLICATION_ISA):
    tools = sdk / TOOLS
    flags = ["--no-default-config", "--target=" + profile.triple,
             *profile.llvm_feature_flags(), *isa.clang_flags(profile), "-O" + optimize]
    clang = tools / "clang"
    memtag_clang = tools / "clang-rust-memtag"
    if profile.mte and memtag_clang.is_file():
        clang = memtag_clang
        if profile.threads:
            flags.extend(("-mllvm", "-wasm-promote-local-byte-results"))
        else:
            # The backend still claims each live generation. It can delay a
            # dead slot's claim only after it proves all of its address uses.
            flags.extend(("-mllvm", "-wasm-memtag-private-memory",
                          "-mllvm", "-wasm-memtag-defer-inactive-stack",
                          "-mllvm", "-wasm-memtag-defer-inactive-eh-stack",
                          "-mllvm", "-wasm-memtag-align-small-stack-slots"))
        flags.extend(("-mllvm", "-wasm-expand-unsigned-high-product",
                      "-mllvm", "-wasm-memtag-forward-stack-initialization"))
        if b"wasm-memtag-rust-anon-constants" in memtag_clang.read_bytes():
            flags.extend(("-mllvm", "-wasm-memtag-rust-anon-constants"))
    # rustc has already marked functions and globals. Clang input is LLVM IR.
    if profile.exceptions == "eh":
        flags.extend(("-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"))
    else:
        flags.extend(("-fno-exceptions", "-mno-exception-handling"))
    if debug:
        flags.append("-g")
    subprocess.run([clang, *flags, "-x", "ir", "-c", source, "-o", output],
                   env=compiler_environment(tools.parent), check=True)
    if magic(output) != WASM_MAGIC:
        raise ValueError("Rust bitcode lowering did not produce a Wasm object")


def lower_rlib(sdk, profile, source, output, work, *, optimize="2", debug=False, isa=APPLICATION_ISA):
    """Retain rustc metadata and rebuild the archive index over native Wasm objects."""
    tools = sdk / TOOLS
    ar = tools / "llvm-ar"
    with tempfile.TemporaryDirectory(prefix="rlib-", dir=work) as temp:
        work = Path(temp)
        members = subprocess.check_output([ar, "t", source], text=True).splitlines()
        if not members or len(members) != len(set(members)) or any(
                Path(name).name != name or name in ("", ".", "..") for name in members):
            raise ValueError("invalid Rust library member names")
        subprocess.run([ar, "x", source], cwd=work, check=True)
        for name in members:
            member = work / name
            kind = magic(member)
            if kind in BITCODE_MAGICS:
                compiled = work / "lowered"
                lower_bitcode(sdk, profile, member, compiled, optimize=optimize, debug=debug, isa=isa)
                compiled.replace(member)
            elif name != "lib.rmeta" and kind != WASM_MAGIC:
                raise ValueError("unexpected non-Wasm Rust library member: " + name)
        output.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run([ar, "rcsD", output, *members], cwd=work, check=True)


def secondary_object(sdk, profile, work, memories, isa):
    """Lower literal memory indices with the SDK backend, never via a host import."""
    declarations = ["typedef __UINT8_TYPE__ byte; typedef __UINT64_TYPE__ u64; typedef __SIZE_TYPE__ usize;"]
    cases = []
    flags = []
    if any(memory["shared"] for memory in memories):
        flags.append("-matomics")
    for index, memory in enumerate(memories, 1):
        width, adm = memory["width"], memory["adm_bits"]
        mode = int(memory["tagged"]) | (2 if memory["shared"] else 0)
        shift = memory["page_shift"]
        kind = f"wasm{width}" + (f"_adm{adm}" if adm else "")
        declarations.append(
            f'__builtin_wasm_memory_define_pages({index},{width},{adm},{mode},'
            f'{memory["minimum"]}ULL,{memory["maximum"]}ULL,"",{shift});')
        store = "__atomic_store_n(p+i, local[i], __ATOMIC_RELAXED)" if memory["shared"] else "p[i] = local[i]"
        load = "__atomic_load_n(p+i, __ATOMIC_RELAXED)" if memory["shared"] else "p[i]"
        # Test the last byte by page number. A 2^64-byte memory would overflow
        # a byte count. Never truncate the input to a narrower pointer first.
        cases.append(f"""
    case {index}: {{
        typedef volatile byte {kind}({index}) *pointer;
        typedef __UINT{width}_TYPE__ address;
        if ((address)raw != raw) return 22;
        pointer p = (pointer)(address)raw;
        u64 pages = __builtin_wasm_memory_size_for(p);
        u64 offset = __builtin_wasm_memory_offset(p);
        if (!size) return offset && ((offset - 1) >> {shift}) >= pages ? 22 : 0;
        u64 last = raw + (size - 1);
        if (last < raw || last != (address)last ||
            __builtin_wasm_memory_offset((pointer)(address)last) != offset + (size - 1) ||
            ((offset + (size - 1)) >> {shift}) >= pages) return 22;
        if (write) {{
            for (usize i = 0; i < size; ++i) {store};
        }} else {{
            for (usize i = 0; i < size; ++i) local[i] = {load};
        }}
        return 0;
    }}""")
    source, obj = work / "secondary.c", work / "secondary.o"
    source.write_text("\n".join(declarations) + """
unsigned __wros_secondary_copy(unsigned memory, u64 raw, byte *local, usize size, unsigned write) {
    switch (memory) {
""" + "".join(cases) + """
    default: return 22;
    }
}
""")
    tools = sdk / TOOLS
    subprocess.run([tools / "clang", "--no-default-config", "--target=" + profile.triple,
                    *profile.llvm_feature_flags(), *isa.clang_flags(profile), *flags,
                    "-O2", "-ffreestanding", "-fno-delete-null-pointer-checks", "-c", source, "-o", obj],
                   cwd=work, env=compiler_environment(tools.parent), check=True)
    return obj


def ld(sdk, profile, incoming, work, *, optimize="2", debug=False, pages=None, reactor=False,
       runtime_root=None, isa=APPLICATION_ISA):
    libs = c_library_dir(Path(runtime_root) if runtime_root else sdk, profile)
    tools = sdk / TOOLS
    args = []
    expanded = expand_responses(incoming, Path.cwd())
    if expanded[:2] == ["-flavor", "wasm"]:
        expanded = expanded[2:]
    for item in expanded:
        # Normalize upstream Rust's provisional WASI threads linker options.
        # The exact memory flags below come from the selected WROS profile.
        if item in ("--import-memory", "--export-memory", "--shared-memory") or item.startswith(
                ("--max-memory=", "--memory-adm-bits=")):
            continue
        path = Path(item)
        if not item.startswith("-") and path.is_file() and magic(path) in BITCODE_MAGICS:
            output = work / f"{len(args)}.o"
            lower_bitcode(sdk, profile, path, output, optimize=optimize, debug=debug, isa=isa)
            args.append(output)
        else:
            args.append(item)
    flags = link_flags(profile, pages, import_memory=pages is not None, reactor=reactor)
    if not isa.reference_types:
        # Older sysroot objects carry an overlong relocation for the implicit
        # table. Engines with reference types disabled expect a literal zero.
        flags.extend(("--strip-debug", "--compress-relocations"))
    if profile.threads and not isa.bulk_memory:
        flags.extend(("-mllvm", "-wasm-scalar-bss", "--undefined=__wros_scalar_zero_bss"))
    if profile.mte:
        transfer = work / "memory-primitives.o"
        if isa.bulk_memory:
            source = Path(__file__).with_name("bulk_memory.S")
            mode = []
        else:
            source = Path(__file__).with_name("scalar_memory.c")
            mode = ["-fsanitize=memtag", "-O3"]
        if debug:
            mode.append("-g")
        subprocess.run([tools / "clang", "--no-default-config", "--target=" + profile.triple,
                        *profile.llvm_feature_flags(), *isa.clang_flags(profile), *mode,
                        "-c", source, "-o", transfer],
                       env=compiler_environment(tools.parent), check=True)
        # rustc can request libc itself. Place our weak definitions before
        # its archive, after the application objects that can override them.
        libc_names = {"-lc", "--library=c", str(libs / "libc.a")}
        for index, item in enumerate(args):
            if (str(item) in libc_names or
                    (item in ("-l", "--library") and args[index + 1:index + 2] == ["c"])):
                args.insert(index, transfer)
                break
        else:
            args.append(transfer)
    runtime = [libs / "libc.a", libs / "libclang_rt.builtins.a"]
    if profile.exceptions == "eh":
        runtime.extend(libs / name for name in ("libunwind.a", "libc++abi.a"))
    if not reactor:
        args.insert(0, libs / "crt1-command.o")
    subprocess.run([tools / "wasm-ld", "-m", "wasm" + str(profile.address_bits),
                    "-L" + str(libs), *flags, *args, *runtime],
                   env=compiler_environment(tools.parent), check=True)


def main():
    # Only wrrs sets this private subprocess contract. The public driver checks
    # the profile before allowing rustc to call the linker.
    import json

    options = json.loads(os.environ["WROS_RUST_LINK"])
    profile = select(**options.pop("profile"))
    isa = Instructions(**options.pop("isa"))
    work = Path(os.environ["TMPDIR"])
    with tempfile.TemporaryDirectory(prefix="link-", dir=work) as temp:
        ld(SDK, profile, sys.argv[1:], Path(temp), isa=isa, **options)


if __name__ == "__main__":
    try:
        main()
    except (KeyError, OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"wrrs linker: {error}")
