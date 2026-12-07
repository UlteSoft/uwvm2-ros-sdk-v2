"""Build PHP's private wasi-libc archive with resumable call sites for Binaryen Asyncify."""
from pathlib import Path
import shlex
import shutil
import subprocess


def build(work, source, profile, toolchain, resource, jobs):
    """Compile the SDK's original libc sources, preserving the selected memory and SjLj ABI."""
    scalar_memory = source.parent/'policy/scalar_memory.c'
    # Upstream CMake configures two WIT templates in its source tree even for
    # the p1-only static target. Keep those writes inside this profile's build.
    local_source = work / 'wasi-libc-source'
    if not local_source.exists():
        shutil.copytree(source, local_source)
    source = local_source
    cc = toolchain / 'bin/clang'
    ar = toolchain / 'bin/llvm-ar'
    ranlib = work / 'llvm-ranlib'
    if not ranlib.exists():
        ranlib.symlink_to(ar.resolve())
    builtins = subprocess.check_output([cc, '--target=' + profile.triple, '-resource-dir=' + str(resource),
                                        '--print-libgcc-file-name'], text=True).strip()
    if not Path(builtins).is_file():
        raise ValueError('the selected compiler-rt builtins archive is missing')
    # Asyncify needs to observe the call after it returns to store its continuation.
    # Other SDK consumers retain their normal optimized libc.
    flags = ['--no-default-config', '-resource-dir=' + str(resource), *profile.llvm_feature_flags(),
             '-madm', '-mmte', '-mwasm-adm-bits=' + str(profile.adm_bits),
             '-fsanitize=memtag' if profile.mte else '-fno-sanitize=memtag',
             '-mno-tail-call', '-fno-optimize-sibling-calls', '-mno-relaxed-simd', '-mno-simd128',
             '-mllvm', '-wasm-disable-bulk-memory-opt', '-ffile-prefix-map=' + str(source) + '=/wros/wasi-libc']
    if profile.mte and not profile.threads:
        flags += ['-mllvm', '-wasm-memtag-private-memory']
    if profile.exceptions == 'eh':
        eh_dialect = '-wasm-use-legacy-eh=true' if profile.mte else '-wasm-use-legacy-eh=false'
        flags += ['-fwasm-exceptions', '-mllvm', eh_dialect, '-mllvm', '-wasm-enable-sjlj']
    directory = work / 'php-libc-objects'
    options = dict(CMAKE_BUILD_TYPE='Release', CMAKE_TRY_COMPILE_TARGET_TYPE='STATIC_LIBRARY',
                   CMAKE_C_COMPILER=cc, CMAKE_ASM_COMPILER=cc, CMAKE_AR=ar, CMAKE_RANLIB=ranlib,
                   CMAKE_SYSTEM_NAME='WASI', CMAKE_SYSTEM_PROCESSOR='wasm' + str(profile.address_bits),
                   CMAKE_C_COMPILER_TARGET=profile.triple, CMAKE_ASM_COMPILER_TARGET=profile.triple,
                   TARGET_TRIPLE=profile.triple, BUILTINS_LIB=builtins, BINDINGS_TARGET='OFF', BUILD_TESTS='OFF',
                   CMAKE_C_FLAGS=shlex.join(flags), CMAKE_ASM_FLAGS=shlex.join(flags), SIMD='OFF',
                   BUILD_SHARED='OFF', USE_WASM_COMPONENT_LD='OFF', SETJMP='ON' if profile.exceptions=='eh' else 'OFF',
                   ENABLE_MEMTAG='ON' if profile.mte else 'OFF', MEMTAG_NOVERBOSE='ON',
                   WROS_SCALAR_MEMORY_SOURCE=scalar_memory)
    subprocess.run(['cmake','-G','Ninja','-S',str(source),'-B',str(directory),
                    *(f'-D{k}={v}' for k,v in options.items())], check=True)
    subprocess.run(['cmake','--build',str(directory),'--target','sysroot-c-static','--parallel',str(jobs)],check=True)
    archive = directory / 'sysroot/lib' / profile.triple / 'libc.a'
    if not archive.is_file():
        raise ValueError('wasi-libc did not produce its static archive')
    return archive
