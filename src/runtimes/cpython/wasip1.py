"""Limit guest libc imports to the CPython command, clocks, console and read-only script inputs."""
import re

# Status codes, descriptor indices and flags retain their Preview1 i32 representation.
# Only pointers and __wasi_size_t widen in the WROS memory64 ABI.
def signatures(bits):
    """Describe the imported fields for one guest pointer width."""
    if bits not in (32, 64):
        raise ValueError("invalid Preview1 pointer width")
    p, i, q = "i" + str(bits), "i32", "i64"
    return {
        "args_get": [p, p], "args_sizes_get": [p, p],
        "clock_res_get": [i, p], "clock_time_get": [i, q, p],
        "fd_fdstat_get": [i, p], "fd_filestat_get": [i, p], "fd_write": [i, p, p, p],
        "fd_read": [i, p, p, p], "fd_close": [i], "fd_seek": [i, q, i, p], "fd_tell": [i, p],
        "fd_readdir": [i, p, p, q, p], "fd_prestat_get": [i, p], "fd_prestat_dir_name": [i, p, p],
        "path_open": [i, i, p, p, i, q, q, i, p], "path_filestat_get": [i, i, p, p, p],
        "proc_exit": [i], "sched_yield": [],
    }


SHARED_ONLY = {"fd_prestat_get", "fd_prestat_dir_name", "path_open", "path_filestat_get", "fd_readdir"}


def allowed(shared, threaded=False):
    names = set(signatures(32))
    if not shared:
        names -= SHARED_ONLY
    if not threaded:
        names.remove("sched_yield")
    return names


def declarations(header, shared, threaded=False):
    """Return type-correct local denials for libc operations outside this runtime ABI."""
    text = re.sub(r"/\*.*?\*/", "", header.read_text(), flags=re.S)
    pattern = r"\b__wasi_errno_t\s+(__wasi_[a-z0-9_]+)\s*(\([^()]*\))\s*__attribute__\(\(__warn_unused_result__\)\);"
    prototypes = dict(re.findall(pattern, text))
    permitted = allowed(shared, threaded)
    required = {"__wasi_" + name for name in signatures(32) if name != "proc_exit"}
    if not required <= prototypes.keys():
        raise ValueError("unexpected WASI libc declarations")
    lines, wrapped = ["#include <wasi/api.h>"], []
    for symbol, args in sorted(prototypes.items()):
        name = symbol.removeprefix("__wasi_")
        if name in permitted:
            continue
        if name == "environ_sizes_get":
            body = "*retptr0 = 0; *retptr1 = 0; return __WASI_ERRNO_SUCCESS;"
        elif name == "environ_get":
            body = "return __WASI_ERRNO_SUCCESS;"
        else:
            code = "__WASI_ERRNO_BADF" if name.startswith("fd_") else "__WASI_ERRNO_NOTCAPABLE"
            body = f"return {code};"
        lines.append(f"__wasi_errno_t __wrap_{symbol}{args} {{ {body} }}")
        wrapped.append("-Wl,--wrap=" + symbol)
    return "\n".join(lines) + "\n", wrapped
