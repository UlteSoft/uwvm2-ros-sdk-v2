#!/usr/bin/env python3
"""Official Python build, configuration, and verification driver for WROS SDK v2 guests.

This module provides a pure-Python standard library build system alongside Xmake
(`tools/xmake/ros.lua`). Guest projects may use:

1. A per-project `build.py` calling `WrosProject` / `WrosTarget` and `run_cli(...)`.
2. Direct invocation on an existing project containing `build.py`, `wros_project.json`,
   or `xmake.lua`:

       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" configure --abi wasm64_adm16
       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" build
       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" test
       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" run
       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" info --json
       python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" clean
"""
from __future__ import annotations

import argparse
from dataclasses import dataclass, field
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from typing import Any, Iterable

LANGUAGE_ALIASES: dict[str, str] = {
    "c++": "cpp",
    "rs": "rust",
    "wrwat": "wat",
    "assemblyscript": "as",
    "javascript": "js",
    "ts": "typescript",
    "common-lisp": "cl",
    "ecl": "cl",
    "python": "py",
    "mruby": "ruby",
    "rb": "ruby",
    "cs": "csharp",
    "fs": "fsharp",
    "vb": "visual-basic",
}

CFAMILY: frozenset[str] = frozenset({"c", "cpp", "objc", "objcpp"})
ECMASCRIPT: frozenset[str] = frozenset({"js", "typescript"})
JVM_LANGS: frozenset[str] = frozenset({"java", "kotlin"})
DOTNET_LANGS: frozenset[str] = frozenset({"csharp", "fsharp", "visual-basic"})
GO_BACKENDS: frozenset[str] = frozenset({"go", "tinygo"})
NATIVE_FRONTENDS: frozenset[str] = frozenset({
    "nim", "fortran", "moonbit", "pascal", "d", "ada", "swift", "odin", "zig",
})
INTERPRETERS: frozenset[str] = frozenset({
    "cl", "perl", "r", "py", "lua", "tcl", "ruby", "php", "js", "typescript",
})
FULL_ADM_ARCH_SENTINELS: tuple[str, ...] = (
    "bin/wrwat", "bin/wras.py", "bin/wrzig", "bin/wrodin.py", "bin/wrd.py",
)
STANDARD_ADM_ARCH_SENTINELS: tuple[str, ...] = (
    "bin/wrgo", "bin/wrrs", "bin/wrcl.py", "bin/wrnim.py", "bin/wrf.py",
    "bin/wrmoonbit.py", "bin/wrpascaliso.py", "bin/wrd.py", "bin/wrada.py",
    "bin/wrswift.py", "bin/wrjava", "bin/wrkt.py", "bin/wrperl.py",
    "bin/wrlua.py", "bin/wrtcl.py", "bin/wrts.py", "bin/wrjs.py", "bin/wrr.py",
    "bin/wrphp.py", "bin/wrruby.py", "bin/wrpy.py", "bin/wrcs.py",
    "bin/wrfs.py", "bin/wrvb.py", "share/toolchains/portable/distribution.json",
)
OPTIMIZE_LEVELS: dict[str, str] = {
    "none": "0",
    "fast": "1",
    "faster": "2",
    "fastest": "3",
    "smallest": "s",
    "size": "z",
    "0": "0",
    "1": "1",
    "2": "2",
    "3": "3",
    "s": "s",
    "z": "z",
}
VALID_QUERIES: frozenset[str] = frozenset({
    "abi", "platform-extension", "realtime-clock", "monotonic-clock",
    "go-runtime", "rust-runtime", "nim-runtime", "fortran-runtime",
    "moonbit-runtime", "pascal-runtime", "d-runtime", "swift-runtime",
    "ada-runtime", "odin-runtime", "zig-runtime", "python-runtime",
    "python-stdin", "java-runtime", "dotnet-runtime", "lua-runtime",
    "lua-stdin", "tcl-runtime", "tcl-stdin", "ruby-runtime", "ruby-stdin",
    "php-runtime", "php-stdin", "r-runtime", "r-stdin", "cl-runtime",
    "cl-stdin", "perl-runtime", "perl-stdin", "js-runtime",
})
PROFILE_KEYS: frozenset[str] = frozenset({
    "abi", "core", "memory64", "eh", "threads", "betterc", "max_memory_pages",
    "reactor", "mte", "runtime_memtag", "sjlj", "herbceptions", "std",
    "as_driver", "freestanding",
})


class WrosBuildError(RuntimeError):
    """Raised when a WROS build configuration, source expansion, or step fails."""


def normalize_language(name: str) -> str:
    """Return the canonical WROS SDK language identifier."""
    key = name.strip().lower()
    return LANGUAGE_ALIASES.get(key, key)


def _as_bool(value: Any, name: str) -> bool:
    if isinstance(value, bool):
        return value
    if isinstance(value, str):
        low = value.strip().lower()
        if low == "true":
            return True
        if low == "false":
            return False
    raise WrosBuildError(f"profile option {name!r} expects a boolean, got {value!r}")


@dataclass
class WrosTarget:
    """Declarative specification for one Core WebAssembly guest target."""

    name: str
    kind: str = "binary"
    filename: str | None = None
    language: str | None = None
    platform: str | None = None
    abi: str | None = None
    core: str | None = None
    memory64: bool | None = None
    mte: bool | None = None
    eh: bool | None = None
    threads: bool | None = None
    runtime_memtag: str | None = None
    std: str | None = None
    herbceptions: bool | None = None
    sjlj: bool | None = None
    max_memory_pages: int | None = None
    reactor: bool | None = None
    as_driver: bool | None = None
    freestanding: bool | None = None
    betterc: bool | None = None
    entry: str | None = None
    main_class: str | None = None
    swift_package: str | None = None
    optimize: str | None = None
    symbols: list[str] = field(default_factory=list)
    files: list[str] = field(default_factory=list)
    includedirs: list[str] = field(default_factory=list)
    defines: list[str] = field(default_factory=list)
    links: list[str] = field(default_factory=list)
    operations: list[str] = field(default_factory=list)
    wasip1_imports: list[str] = field(default_factory=list)
    exports: list[str] = field(default_factory=list)
    classpaths: list[str] = field(default_factory=list)
    references: list[str] = field(default_factory=list)
    zig_modules: list[str] = field(default_factory=list)
    queries: list[str] = field(default_factory=list)
    tests: list[str] = field(default_factory=list)
    runargs: list[str] = field(default_factory=list)

    def set_kind(self, kind: str) -> WrosTarget:
        """Declare the target kind (must be `'binary'`)."""
        if kind != "binary":
            raise WrosBuildError(f"unsupported target kind {kind!r}; expected 'binary'")
        self.kind = kind
        return self

    def set_filename(self, filename: str) -> WrosTarget:
        """Override the output `.wasm` filename."""
        self.filename = filename
        return self

    def set_language(self, language: str) -> WrosTarget:
        """Select the guest programming language."""
        self.language = language
        return self

    def set_platform(self, platform: str) -> WrosTarget:
        """Bind this target to a specific WROS platform identifier."""
        self.platform = platform
        return self

    def set_abi(self, abi: str) -> WrosTarget:
        """Select the guest linear-memory ABI (e.g., `wasm64_adm16`, `wasm64`, `wasm32`)."""
        self.abi = abi
        return self

    def set_core(self, core: str) -> WrosTarget:
        """Select the WebAssembly core profile (`'3.0'` or `'mvp'`)."""
        self.core = core
        return self

    def set_memory64(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable VM Memory64 parser support."""
        self.memory64 = bool(enabled)
        return self

    def set_mte(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable WasmMTE instrumentation and runtime tag metadata."""
        self.mte = bool(enabled)
        return self

    def set_eh(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable native WebAssembly exception handling."""
        self.eh = bool(enabled)
        return self

    def set_threads(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable WASIp1 threads and shared linear memory."""
        self.threads = bool(enabled)
        return self

    def set_runtime_memtag(self, mode: str) -> WrosTarget:
        """Select the VM runtime memory-tag policy (`'no'`, `'unchecked'`, `'checked'`)."""
        self.runtime_memtag = mode
        return self

    def set_std(self, std: str) -> WrosTarget:
        """Select the C/C++ language standard (e.g., `'c17'`, `'c++20'`)."""
        self.std = std
        return self

    def set_herbceptions(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable C++ Herbceptions."""
        self.herbceptions = bool(enabled)
        return self

    def set_sjlj(self, enabled: bool = True) -> WrosTarget:
        """Enable or disable native `setjmp`/`longjmp` EH lowering for C-family guests."""
        self.sjlj = bool(enabled)
        return self

    def set_max_memory_pages(self, pages: int) -> WrosTarget:
        """Set the maximum linear memory page count."""
        self.max_memory_pages = int(pages)
        return self

    def set_reactor(self, enabled: bool = True) -> WrosTarget:
        """Select Rust `no_std` reactor runtime mode."""
        self.reactor = bool(enabled)
        return self

    def set_as_driver(self, enabled: bool = True) -> WrosTarget:
        """Select bounded AssemblyScript `--ros-driver` staging mode."""
        self.as_driver = bool(enabled)
        return self

    def set_freestanding(self, enabled: bool = True) -> WrosTarget:
        """Select freestanding compilation without hosted WASI startup."""
        self.freestanding = bool(enabled)
        return self

    def set_betterc(self, enabled: bool = True) -> WrosTarget:
        """Select D `-betterC` entry without druntime."""
        self.betterc = bool(enabled)
        return self

    def set_entry(self, entry: str) -> WrosTarget:
        """Declare the primary entry source file for script/Zig/Ada projects."""
        self.entry = entry
        return self

    def set_main_class(self, main_class: str) -> WrosTarget:
        """Declare the JVM binary entry class name for Java/Kotlin guests."""
        self.main_class = main_class
        return self

    def set_swift_package(self, package_name: str) -> WrosTarget:
        """Set the Embedded Swift module/package name."""
        self.swift_package = package_name
        return self

    def set_optimize(self, level: str) -> WrosTarget:
        """Set optimization level (`none`/`fast`/`faster`/`fastest`/`smallest` or `0`..`3`/`s`/`z`)."""
        if level not in OPTIMIZE_LEVELS:
            raise WrosBuildError(f"unsupported optimization level {level!r}")
        self.optimize = level
        return self

    def set_symbols(self, *symbols: str) -> WrosTarget:
        """Set debug symbol options (e.g., `'debug'`)."""
        self.symbols = list(symbols)
        return self

    def set_profile(self, profile: dict[str, Any]) -> WrosTarget:
        """Apply a dictionary of WROS profile options matching Xmake `set_wros_profile`."""
        for key, value in profile.items():
            if key not in PROFILE_KEYS:
                raise WrosBuildError(f"unknown WROS profile option {key!r}")
            if key == "abi":
                self.set_abi(str(value))
            elif key == "core":
                self.set_core(str(value))
            elif key == "runtime_memtag":
                self.set_runtime_memtag(str(value))
            elif key == "std":
                self.set_std(str(value))
            elif key == "max_memory_pages":
                self.set_max_memory_pages(int(value))
            else:
                setattr(self, key, _as_bool(value, key))
        return self

    def add_files(self, *patterns: str) -> WrosTarget:
        """Append source/resource file paths or glob patterns (including `**.<ext>`)."""
        self.files.extend(patterns)
        return self

    def add_includedirs(self, *dirs: str) -> WrosTarget:
        """Append project-relative or absolute include search directories."""
        self.includedirs.extend(dirs)
        return self

    def add_defines(self, *defines: str) -> WrosTarget:
        """Append preprocessor / compiler `-D` definitions."""
        self.defines.extend(defines)
        return self

    def add_links(self, *libraries: str) -> WrosTarget:
        """Append sysroot static libraries (e.g., `'wasi-emulated-mman'`)."""
        self.links.extend(libraries)
        return self

    def add_operations(self, *operations: str) -> WrosTarget:
        """Append explicit ROSv2 operations (for WAT/AS/JS/TS/Python)."""
        self.operations.extend(operations)
        return self

    def add_wasip1_imports(self, *imports: str) -> WrosTarget:
        """Append explicit WASIp1 Preview 1 imports (for WAT targets)."""
        self.wasip1_imports.extend(imports)
        return self

    def add_exports(self, *exports: str) -> WrosTarget:
        """Append extra Wasm linker exports for C-family targets."""
        self.exports.extend(exports)
        return self

    def add_classpaths(self, *entries: str) -> WrosTarget:
        """Append JARs or class directories for Java/Kotlin targets."""
        self.classpaths.extend(entries)
        return self

    def add_references(self, *assemblies: str) -> WrosTarget:
        """Append managed `.dll` references for .NET targets."""
        self.references.extend(assemblies)
        return self

    def add_zig_module(self, name: str, filename: str) -> WrosTarget:
        """Register an additional Zig module `<name>=<filename>`."""
        self.zig_modules.append(f"{name}={filename}")
        return self

    def set_test_queries(self, *queries: str) -> WrosTarget:
        """Replace VM test/runtime permission queries."""
        self.queries = list(queries)
        return self

    def add_test_queries(self, *queries: str) -> WrosTarget:
        """Append VM test/runtime permission queries."""
        self.queries.extend(queries)
        return self

    def add_tests(self, *engines: str) -> WrosTarget:
        """Append VM test engines (`'int'` and/or `'aot'`)."""
        for engine in engines:
            if engine not in ("int", "aot"):
                raise WrosBuildError(f"unsupported VM test engine {engine!r}; expected 'int' or 'aot'")
            if engine not in self.tests:
                self.tests.append(engine)
        return self

    def set_runargs(self, *args: str) -> WrosTarget:
        """Set default guest CLI arguments (for R or Common Lisp)."""
        self.runargs = list(args)
        return self

    def to_dict(self) -> dict[str, Any]:
        """Serialize non-default target fields to a JSON-compatible dictionary."""
        data: dict[str, Any] = {"name": self.name, "kind": self.kind}
        scalar_fields = (
            "filename", "language", "platform", "abi", "core", "memory64", "mte",
            "eh", "threads", "runtime_memtag", "std", "herbceptions", "sjlj",
            "max_memory_pages", "reactor", "as_driver", "freestanding", "betterc",
            "entry", "main_class", "swift_package", "optimize",
        )
        list_fields = (
            "symbols", "files", "includedirs", "defines", "links", "operations",
            "wasip1_imports", "exports", "classpaths", "references", "zig_modules",
            "queries", "tests", "runargs",
        )
        for key in scalar_fields:
            val = getattr(self, key)
            if val is not None:
                data[key] = val
        for key in list_fields:
            val = getattr(self, key)
            if val:
                data[key] = list(val)
        return data

    @classmethod
    def from_dict(cls, data: dict[str, Any]) -> WrosTarget:
        """Construct a `WrosTarget` from a JSON dictionary."""
        target = cls(name=str(data["name"]))
        if "kind" in data:
            target.set_kind(str(data["kind"]))
        for key in (
            "filename", "language", "platform", "abi", "core", "memory64", "mte",
            "eh", "threads", "runtime_memtag", "std", "herbceptions", "sjlj",
            "max_memory_pages", "reactor", "as_driver", "freestanding", "betterc",
            "entry", "main_class", "swift_package", "optimize",
        ):
            if key in data and data[key] is not None:
                setattr(target, key, data[key])
        for key in (
            "symbols", "files", "includedirs", "defines", "links", "operations",
            "wasip1_imports", "exports", "classpaths", "references", "zig_modules",
            "queries", "tests", "runargs",
        ):
            if key in data and data[key]:
                setattr(target, key, [str(x) for x in data[key]])
        return target


class WrosProject:
    """Collection of one or more `WrosTarget` instances rooted in a project directory."""

    def __init__(self, name: str, version: str = "2.0.0", root: Path | str | None = None) -> None:
        self.name: str = name
        self.version: str = version
        self.root: Path = Path(root).resolve() if root is not None else Path.cwd().resolve()
        self.targets: list[WrosTarget] = []

    def target(self, name: str) -> WrosTarget:
        """Create (or retrieve) a named `WrosTarget` attached to this project."""
        for existing in self.targets:
            if existing.name == name:
                return existing
        item = WrosTarget(name=name)
        self.targets.append(item)
        return item

    def to_dict(self) -> dict[str, Any]:
        """Serialize the project and its targets into `wros_project.json` schema."""
        return {
            "schema": 1,
            "name": self.name,
            "version": self.version,
            "targets": [t.to_dict() for t in self.targets],
        }

    def save_json(self, path: Path | str) -> None:
        """Write this project definition as formatted `wros_project.json`."""
        Path(path).write_text(json.dumps(self.to_dict(), indent=2) + "\n", encoding="utf-8")

    @classmethod
    def from_json(cls, path: Path | str) -> WrosProject:
        """Load a `WrosProject` from `wros_project.json`."""
        json_path = Path(path).resolve()
        raw = json.loads(json_path.read_text(encoding="utf-8"))
        project = cls(
            name=str(raw["name"]),
            version=str(raw.get("version", "2.0.0")),
            root=json_path.parent,
        )
        for item in raw.get("targets", ()):
            project.targets.append(WrosTarget.from_dict(item))
        return project

    @classmethod
    def from_xmake_lua(cls, path: Path | str) -> WrosProject:
        """Parse an Xmake `xmake.lua` guest manifest using `ros.lua` rules."""
        lua_path = Path(path).resolve()
        return _parse_xmake_lua(lua_path)


# ---------------------------------------------------------------------------
# Minimal, deterministic Lua subset parser for WROS xmake.lua manifests
# ---------------------------------------------------------------------------

def _strip_lua_comments(text: str) -> str:
    out: list[str] = []
    i = 0
    n = len(text)
    in_str: str | None = None
    while i < n:
        ch = text[i]
        if in_str is not None:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(text[i + 1])
                i += 2
                continue
            if ch == in_str:
                in_str = None
            i += 1
            continue
        if ch in ('"', "'"):
            in_str = ch
            out.append(ch)
            i += 1
            continue
        if text.startswith("--[[", i):
            end = text.find("]]", i + 4)
            if end == -1:
                break
            out.append("\n" * text[i:end + 2].count("\n"))
            i = end + 2
            continue
        if text.startswith("--", i):
            while i < n and text[i] != "\n":
                i += 1
            continue
        out.append(ch)
        i += 1
    return "".join(out)


def _split_top_level(text: str, sep: str = ",") -> list[str]:
    parts: list[str] = []
    buf: list[str] = []
    depth = 0
    in_str: str | None = None
    i = 0
    while i < len(text):
        ch = text[i]
        if in_str is not None:
            buf.append(ch)
            if ch == "\\" and i + 1 < len(text):
                buf.append(text[i + 1])
                i += 2
                continue
            if ch == in_str:
                in_str = None
        else:
            if ch in ('"', "'"):
                in_str = ch
                buf.append(ch)
            elif ch in "({[":
                depth += 1
                buf.append(ch)
            elif ch in ")}]":
                depth = max(0, depth - 1)
                buf.append(ch)
            elif ch == sep and depth == 0:
                part = "".join(buf).strip()
                if part:
                    parts.append(part)
                buf = []
                i += 1
                continue
            else:
                buf.append(ch)
        i += 1
    tail = "".join(buf).strip()
    if tail:
        parts.append(tail)
    return parts


def _eval_lua_expr(expr: str, env: dict[str, Any]) -> Any:
    s = expr.strip()
    if not s:
        return None
    if s == "true":
        return True
    if s == "false":
        return False
    if s == "nil":
        return None
    if re.fullmatch(r"-?\d+", s):
        return int(s)
    if (s.startswith('"') and s.endswith('"')) or (s.startswith("'") and s.endswith("'")):
        if len(s) >= 2 and s[0] == s[-1]:
            return bytes(s[1:-1], "utf-8").decode("unicode_escape")
    if s.startswith("{") and s.endswith("}"):
        inner = s[1:-1].strip()
        if not inner:
            return []
        items = _split_top_level(inner, ",")
        if any("=" in item and not item.lstrip().startswith(('"', "'")) for item in items):
            mapping: dict[str, Any] = {}
            for item in items:
                k, eq, v = item.partition("=")
                if not eq:
                    raise WrosBuildError(f"unsupported mixed Lua table entry: {item!r}")
                key = k.strip()
                if (key.startswith('"') and key.endswith('"')) or (key.startswith("'") and key.endswith("'")):
                    key = key[1:-1]
                mapping[key] = _eval_lua_expr(v, env)
            return mapping
        return [_eval_lua_expr(item, env) for item in items]
    # Handle Lua string concatenation (`a .. b`) outside quotes/parens
    parts: list[str] = []
    buf: list[str] = []
    depth = 0
    in_str: str | None = None
    i = 0
    while i < len(s):
        ch = s[i]
        if in_str is not None:
            buf.append(ch)
            if ch == "\\" and i + 1 < len(s):
                buf.append(s[i + 1])
                i += 2
                continue
            if ch == in_str:
                in_str = None
        else:
            if ch in ('"', "'"):
                in_str = ch
                buf.append(ch)
            elif ch in "({[":
                depth += 1
                buf.append(ch)
            elif ch in ")}]":
                depth = max(0, depth - 1)
                buf.append(ch)
            elif depth == 0 and s.startswith("..", i):
                parts.append("".join(buf).strip())
                buf = []
                i += 2
                continue
            else:
                buf.append(ch)
        i += 1
    if parts:
        parts.append("".join(buf).strip())
        return "".join(str(_eval_lua_expr(p, env)) for p in parts)
    if s in env:
        return env[s]
    return s


def _extract_statements(text: str) -> list[tuple[str, str]]:
    """Extract ordered Lua calls and control tokens from stripped Xmake source."""
    tokens: list[tuple[str, str]] = []
    n = len(text)
    i = 0

    def skip_ws(pos: int) -> int:
        while pos < n and text[pos] in " \t\r\n;":
            pos += 1
        return pos

    while i < n:
        i = skip_ws(i)
        if i >= n:
            break
        if text.startswith("for ", i) or text.startswith("for\t", i):
            do_pos = text.find(" do", i)
            if do_pos == -1:
                raise WrosBuildError("unterminated Lua for loop in xmake.lua")
            tokens.append(("FOR", text[i + 4:do_pos].strip()))
            i = do_pos + 3
            continue
        if re.match(r"end(?:\s|$)", text[i:]):
            tokens.append(("END", ""))
            i += 3
            continue
        m = re.match(r"([A-Za-z_][A-Za-z0-9_]*)\s*\(", text[i:])
        if m:
            fn = m.group(1)
            start = i + m.end()
            depth = 1
            in_str: str | None = None
            j = start
            while j < n and depth > 0:
                ch = text[j]
                if in_str is not None:
                    if ch == "\\" and j + 1 < n:
                        j += 2
                        continue
                    if ch == in_str:
                        in_str = None
                else:
                    if ch in ('"', "'"):
                        in_str = ch
                    elif ch == "(":
                        depth += 1
                    elif ch == ")":
                        depth -= 1
                j += 1
            if depth != 0:
                raise WrosBuildError(f"unbalanced parentheses in call to {fn}")
            tokens.append(("CALL", f"{fn}\x00{text[start:j - 1]}"))
            i = j
            continue
        # Handle simple Lua syntax sugar calls like `set_wros_profile { ... }` or unexpected tokens
        line_end = text.find("\n", i)
        i = n if line_end == -1 else line_end + 1
    return tokens


def _parse_xmake_lua(lua_path: Path) -> WrosProject:
    stripped = _strip_lua_comments(lua_path.read_text(encoding="utf-8"))
    tokens = _extract_statements(stripped)

    # Expand simple `for _, v in ipairs({...}) do ... end` loops deterministically
    expanded: list[tuple[str, str]] = []
    idx = 0

    def run_tokens(toks: list[tuple[str, str]], env: dict[str, Any]) -> None:
        nonlocal expanded
        k = 0
        while k < len(toks):
            kind, payload = toks[k]
            if kind == "FOR":
                m = re.match(r"[A-Za-z_][A-Za-z0-9_]*\s*,\s*([A-Za-z_][A-Za-z0-9_]*)\s+in\s+ipairs\((.+)\)$", payload, re.DOTALL)
                if not m:
                    raise WrosBuildError(f"unsupported Lua for header in xmake.lua: {payload!r}")
                var_name, list_expr = m.group(1), m.group(2)
                depth = 1
                end_k = k + 1
                while end_k < len(toks) and depth > 0:
                    if toks[end_k][0] == "FOR":
                        depth += 1
                    elif toks[end_k][0] == "END":
                        depth -= 1
                    end_k += 1
                if depth != 0:
                    raise WrosBuildError("unclosed Lua for loop in xmake.lua")
                body = toks[k + 1:end_k - 1]
                items = _eval_lua_expr(list_expr, env)
                if not isinstance(items, list):
                    raise WrosBuildError(f"ipairs expected list in xmake.lua, got {items!r}")
                for item in items:
                    child_env = dict(env)
                    child_env[var_name] = item
                    run_tokens(body, child_env)
                k = end_k
                continue
            elif kind == "CALL":
                fn, raw_args = payload.split("\x00", 1)
                args = [_eval_lua_expr(a, env) for a in _split_top_level(raw_args, ",")] if raw_args.strip() else []
                expanded.append((fn, args))
            k += 1

    run_tokens(tokens, {})

    project_name = lua_path.parent.name
    project_version = "2.0.0"
    project = WrosProject(name=project_name, version=project_version, root=lua_path.parent)
    current: WrosTarget | None = None

    for fn, args in expanded:
        if fn in ("set_xmakever", "includes"):
            continue
        if fn == "set_project" and args:
            project.name = str(args[0])
            continue
        if fn == "set_version" and args:
            project.version = str(args[0])
            continue
        if fn == "target":
            current = project.target(str(args[0]))
            continue
        if fn == "target_end":
            current = None
            continue
        if current is None:
            continue
        if fn == "set_kind":
            current.set_kind(str(args[0]))
        elif fn == "set_filename":
            current.set_filename(str(args[0]))
        elif fn in ("set_language", "set_wros_language"):
            current.set_language(str(args[0]))
        elif fn in ("set_ros_platform", "set_wros_platform"):
            current.set_platform(str(args[0]))
        elif fn == "set_wros_abi":
            current.set_abi(str(args[0]))
        elif fn == "set_wros_core":
            current.set_core(str(args[0]))
        elif fn == "set_wros_memory64":
            current.set_memory64(_as_bool(args[0], fn))
        elif fn == "set_wros_mte":
            current.set_mte(_as_bool(args[0], fn))
        elif fn == "set_wros_eh":
            current.set_eh(_as_bool(args[0], fn))
        elif fn == "set_wros_threads":
            current.set_threads(_as_bool(args[0], fn))
        elif fn == "set_wros_runtime_memtag":
            current.set_runtime_memtag(str(args[0]))
        elif fn == "set_wros_std":
            current.set_std(str(args[0]))
        elif fn == "set_wros_herbceptions":
            current.set_herbceptions(_as_bool(args[0], fn))
        elif fn == "set_wros_sjlj":
            current.set_sjlj(_as_bool(args[0], fn))
        elif fn == "set_wros_max_memory_pages":
            current.set_max_memory_pages(int(args[0]))
        elif fn == "set_wros_reactor":
            current.set_reactor(_as_bool(args[0], fn))
        elif fn == "set_wros_as_driver":
            current.set_as_driver(_as_bool(args[0], fn))
        elif fn == "set_wros_freestanding":
            current.set_freestanding(_as_bool(args[0], fn))
        elif fn == "set_wros_betterc":
            current.set_betterc(_as_bool(args[0], fn))
        elif fn == "set_wros_entry":
            current.set_entry(str(args[0]))
        elif fn == "set_wros_main_class":
            current.set_main_class(str(args[0]))
        elif fn == "set_wros_swift_package":
            current.set_swift_package(str(args[0]))
        elif fn == "set_optimize":
            current.set_optimize(str(args[0]))
        elif fn == "set_symbols":
            current.set_symbols(*(str(x) for x in args))
        elif fn == "set_wros_profile":
            if not isinstance(args[0], dict):
                raise WrosBuildError(f"set_wros_profile expects a Lua table, got {args[0]!r}")
            current.set_profile(args[0])
        elif fn == "add_files":
            current.add_files(*(str(x) for x in args))
        elif fn == "add_includedirs":
            current.add_includedirs(*(str(x) for x in args))
        elif fn == "add_defines":
            current.add_defines(*(str(x) for x in args))
        elif fn == "add_links":
            current.add_links(*(str(x) for x in args))
        elif fn == "add_wros_operations":
            current.add_operations(*(str(x) for x in args))
        elif fn == "add_wros_wasip1_imports":
            current.add_wasip1_imports(*(str(x) for x in args))
        elif fn == "add_wros_exports":
            current.add_exports(*(str(x) for x in args))
        elif fn == "add_wros_classpaths":
            current.add_classpaths(*(str(x) for x in args))
        elif fn == "add_wros_references":
            current.add_references(*(str(x) for x in args))
        elif fn == "add_wros_zig_module":
            current.add_zig_module(str(args[0]), str(args[1]))
        elif fn == "set_wros_test_queries":
            current.set_test_queries(*(str(x) for x in args))
        elif fn == "add_wros_test_queries":
            current.add_test_queries(*(str(x) for x in args))
        elif fn == "add_wros_tests":
            current.add_tests(*(str(x) for x in args))
        elif fn == "set_runargs":
            current.set_runargs(*(str(x) for x in args))
    return project


# ---------------------------------------------------------------------------
# SDK resolution, source globbing, profile derivation, and command execution
# ---------------------------------------------------------------------------

def default_abi(sdk: Path, selected: dict[str, Any]) -> str:
    """Compute the default ABI matching `tools/xmake/ros.lua`."""
    if selected.get("language") == "rust" and selected.get("mode") == "bindings":
        return "wasm32"
    if any((sdk / rel).is_file() for rel in (*FULL_ADM_ARCH_SENTINELS, *STANDARD_ADM_ARCH_SENTINELS)):
        return "wasm64_adm16"
    return "wasm32"


def resolve_sdk(explicit_sdk: Path | str | None = None) -> Path:
    """Locate an installed WROS SDK directory containing `selection.json`."""
    candidates: list[Path] = []
    if explicit_sdk is not None:
        candidates.append(Path(explicit_sdk))
    env_sdk = os.environ.get("UWVM_ROS_SDK_ROOT")
    if env_sdk:
        candidates.append(Path(env_sdk))
    here_sdk = Path(__file__).resolve().parents[2]
    if (here_sdk / "selection.json").is_file():
        candidates.append(here_sdk)
    for cand in candidates:
        resolved = cand.resolve()
        if (resolved / "selection.json").is_file() and (resolved / "tools/xmake/build_guest.py").is_file():
            return resolved
    raise WrosBuildError(
        "Unable to locate an installed WROS SDK. Pass --sdk PATH or set UWVM_ROS_SDK_ROOT "
        "to an installed SDK directory containing selection.json."
    )


def expand_sources(root: Path, patterns: Iterable[str]) -> list[Path]:
    """Expand explicit filenames and Xmake-style globs (`**.<ext>`, `*`) deterministically."""
    resolved: list[Path] = []
    seen: set[Path] = set()
    for pat in patterns:
        p = Path(pat)
        if not any(ch in pat for ch in "*?["):
            candidate = (p if p.is_absolute() else root / p).resolve()
            if not candidate.exists():
                raise WrosBuildError(f"missing source file declared in project: {pat}")
            if candidate not in seen:
                seen.add(candidate)
                resolved.append(candidate)
            continue
        # Convert Xmake `dir/**.ext` shorthand into Python `dir/**/*.ext`
        norm = re.sub(r"\*\*\.([A-Za-z0-9_+]+)", r"**/*.\1", pat)
        matches = sorted(
            item.resolve() for item in root.glob(norm) if item.is_file()
        )
        if not matches:
            raise WrosBuildError(f"source glob matched no files: {pat}")
        for match in matches:
            if match not in seen:
                seen.add(match)
                resolved.append(match)
    if not resolved:
        raise WrosBuildError("target declares no source files")
    return resolved


@dataclass(frozen=True)
class ResolvedTarget:
    """Validated target parameters ready to invoke `build_guest.py` and `run_guest.py`."""

    target: WrosTarget
    sdk: Path
    lang: str
    platform: str
    abi: str
    core: str
    memory64: bool
    eh: bool
    mte: bool
    threads: bool
    herbceptions: bool
    sjlj: bool | None
    reactor: bool
    as_driver: bool
    freestanding: bool
    betterc: bool
    max_memory_pages: int | None
    std: str | None
    runtime_memtag: str | None
    optimize: str | None
    debug_symbols: bool
    sources: list[Path]
    output: Path
    queries: list[str]
    tests: list[str]


def _resolve_target(
    project: WrosProject,
    target: WrosTarget,
    sdk: Path,
    config: dict[str, Any],
    *,
    abi_override: str | None = None,
    core_override: str | None = None,
    mte_override: bool | None = None,
    eh_override: bool | None = None,
    memory64_override: bool | None = None,
    threads_override: bool | None = None,
    memtag_override: str | None = None,
    mode: str = "release",
    optimize_override: str | None = None,
    debug_override: bool | None = None,
    output_override: Path | None = None,
) -> ResolvedTarget:
    selected = json.loads((sdk / "selection.json").read_bytes())
    if not target.language:
        raise WrosBuildError(f"target {target.name!r} did not set a language")
    lang = normalize_language(target.language)
    expected_lang = "go" if lang in GO_BACKENDS else lang
    if selected["language"] != expected_lang:
        raise WrosBuildError(
            f"target {target.name!r} requests language {lang!r}, installed SDK has {selected['language']!r}"
        )
    if target.platform and target.platform != selected["platform"]:
        raise WrosBuildError(
            f"target {target.name!r} requests platform {target.platform!r}, installed SDK has {selected['platform']!r}"
        )

    core = core_override or config.get("core") or target.core or "3.0"
    if core not in ("3.0", "mvp"):
        raise WrosBuildError(f"core must be '3.0' or 'mvp', got {core!r}")

    abi = abi_override or config.get("abi") or target.abi or default_abi(sdk, selected)
    adm_match = re.fullmatch(r"wasm(\d+)_adm(\d+)", abi)
    rust_native = lang == "rust" and selected.get("mode") != "bindings"
    rust_bindings = lang == "rust" and selected.get("mode") == "bindings"
    bare = bool(target.freestanding)
    betterc = bool(target.betterc)
    supports_bare = lang in ("zig", "odin") or betterc
    if adm_match:
        width, ignored = adm_match.group(1), adm_match.group(2)
        adm_bits = int(ignored)
        width_ok = width in ("32", "64") and str(adm_bits) == ignored and adm_bits < int(width)
        lang_ok = (
            lang in CFAMILY
            or lang in ("as", "wat", "go")
            or betterc
            or (supports_bare and bare)
            or (
                (rust_native or lang == "tinygo" or lang in NATIVE_FRONTENDS or lang in JVM_LANGS or lang in DOTNET_LANGS or lang in INTERPRETERS)
                and abi == "wasm64_adm16"
            )
        )
        if not (width_ok and lang_ok):
            raise WrosBuildError(f"invalid WasmADM pointer ABI {abi!r} for language {lang!r}")
    else:
        adm_bits = 0
        if abi not in ("wasm32", "wasm64"):
            raise WrosBuildError(f"invalid guest pointer ABI {abi!r}")

    memory64 = (
        memory64_override
        if memory64_override is not None
        else config["memory64"]
        if "memory64" in config and config["memory64"] is not None
        else target.memory64
        if target.memory64 is not None
        else (core == "3.0")
    )
    eh = (
        eh_override
        if eh_override is not None
        else config["eh"]
        if "eh" in config and config["eh"] is not None
        else target.eh
        if target.eh is not None
        else (core == "3.0" and not rust_bindings)
    )
    per_memory_mte = (
        lang in CFAMILY
        or lang == "as"
        or rust_native
        or lang in GO_BACKENDS
        or lang in NATIVE_FRONTENDS
        or lang in JVM_LANGS
        or lang in DOTNET_LANGS
        or lang in INTERPRETERS
    )
    mte = (
        mte_override
        if mte_override is not None
        else config["mte"]
        if "mte" in config and config["mte"] is not None
        else target.mte
        if target.mte is not None
        else (not rust_bindings and (not per_memory_mte or adm_bits >= 4))
    )
    if per_memory_mte and mte and adm_bits < 4:
        raise WrosBuildError("MTE requires at least four ADM bits")
    threads = (
        threads_override
        if threads_override is not None
        else config["threads"]
        if "threads" in config and config["threads"] is not None
        else target.threads
        if target.threads is not None
        else False
    )
    if rust_bindings and (abi != "wasm32" or core != "3.0" or eh or mte or threads):
        raise WrosBuildError("upstream Rust bindings support wasm32, Core 3, panic=abort, no MTE and no threads")
    if core == "mvp" and (memory64 or eh or threads):
        raise WrosBuildError("MVP requires memory64, EH and threads disabled")

    herbceptions = target.herbceptions if target.herbceptions is not None else True
    reactor = rust_native and bool(target.reactor)
    as_driver = bool(target.as_driver)
    runtime_memtag = memtag_override or config.get("runtime_memtag") or target.runtime_memtag
    if runtime_memtag not in (None, "no", "unchecked", "checked"):
        raise WrosBuildError(f"runtime_memtag must be no, unchecked or checked, got {runtime_memtag!r}")

    queries = list(target.queries)
    if lang == "perl" and not queries:
        queries = ["perl-runtime"]
    elif lang in ("r", "cl") and not queries:
        queries = [f"{lang}-runtime"]
    for query in queries:
        if query not in VALID_QUERIES:
            raise WrosBuildError(f"unknown WROS test query {query!r}")

    sources = expand_sources(project.root, target.files)
    filename = target.filename or f"{target.name}.wasm"
    if Path(filename).suffix != ".wasm":
        raise WrosBuildError(f"guest filename must end in .wasm, got {filename!r}")
    if output_override is not None:
        output = output_override.resolve()
    else:
        output = (project.root / "build" / "py" / abi / mode / filename).resolve()

    opt_key = optimize_override or target.optimize
    opt_val = OPTIMIZE_LEVELS[opt_key] if opt_key is not None else None
    debug_symbols = bool(debug_override) or ("debug" in target.symbols) or (mode == "debug" and not target.symbols and debug_override is not False)
    # Keep interpreter /JVM / .NET targets without explicit symbols free of -g unless requested via -g
    if debug_override is None and not target.symbols:
        debug_symbols = False

    return ResolvedTarget(
        target=target,
        sdk=sdk,
        lang=lang,
        platform=selected["platform"],
        abi=abi,
        core=core,
        memory64=memory64,
        eh=eh,
        mte=mte,
        threads=threads,
        herbceptions=herbceptions,
        sjlj=target.sjlj,
        reactor=reactor,
        as_driver=as_driver,
        freestanding=bare,
        betterc=betterc,
        max_memory_pages=target.max_memory_pages,
        std=target.std,
        runtime_memtag=runtime_memtag,
        optimize=opt_val,
        debug_symbols=debug_symbols,
        sources=sources,
        output=output,
        queries=queries,
        tests=list(target.tests),
    )


def _build_with_root(project: WrosProject, resolved: ResolvedTarget, *, quiet: bool = False) -> Path:
    """Compile one resolved target into a Core WebAssembly module via `tools/xmake/build_guest.py`."""
    t = resolved.target
    resolved.output.parent.mkdir(parents=True, exist_ok=True)
    cmd: list[str] = [
        sys.executable, "-I", "-B", str(resolved.sdk / "tools/xmake/build_guest.py"),
        "--sdk", str(resolved.sdk),
        "--language", resolved.lang,
        "--platform", resolved.platform,
        "--abi", resolved.abi,
        "--core", resolved.core,
        "-o", str(resolved.output),
        "--mte" if resolved.mte else "--no-mte",
        "--eh" if resolved.eh else "--no-eh",
        "--memory64" if resolved.memory64 else "--no-memory64",
        "--threads" if resolved.threads else "--no-threads",
    ]
    if resolved.lang == "cpp":
        cmd.append("--herbceptions" if resolved.herbceptions else "--no-herbceptions")
    if resolved.max_memory_pages is not None:
        cmd.extend(("--max-memory-pages", str(resolved.max_memory_pages)))
    if resolved.sjlj is not None:
        cmd.append("--sjlj" if resolved.sjlj else "--no-sjlj")
    if resolved.as_driver:
        cmd.append("--as-driver")
    if resolved.freestanding:
        cmd.append("--freestanding")
    if resolved.betterc:
        cmd.append("--betterc")
    if t.swift_package:
        cmd.extend(("--swift-package", t.swift_package))
    for mod in t.zig_modules:
        name, sep, fname = mod.partition("=")
        if not sep:
            raise WrosBuildError(f"invalid zig_module spec {mod!r}")
        fpath = (Path(fname) if Path(fname).is_absolute() else (project.root / fname)).resolve()
        cmd.extend(("--zig-module", f"{name}={fpath}"))
    if resolved.lang in ("py", "lua", "tcl", "ruby", "php", "perl", "r", "cl"):
        cmd.extend(("--project-root", str(project.root)))
    if t.entry:
        entry_path = (Path(t.entry) if Path(t.entry).is_absolute() else (project.root / t.entry)).resolve()
        cmd.extend(("--entry", str(entry_path)))
    if t.main_class:
        cmd.extend(("--main-class", t.main_class))
    for item in t.classpaths:
        cpath = (Path(item) if Path(item).is_absolute() else (project.root / item)).resolve()
        cmd.extend(("--class-path", str(cpath)))
    for item in t.references:
        rpath = (Path(item) if Path(item).is_absolute() else (project.root / item)).resolve()
        cmd.extend(("--reference", str(rpath)))
    if resolved.std:
        cmd.extend(("--std", resolved.std))
    if resolved.optimize is not None:
        cmd.extend(("-O", resolved.optimize))
    if resolved.debug_symbols:
        cmd.append("-g")
    if resolved.reactor:
        cmd.append("--reactor")
    for op in t.operations:
        cmd.extend(("--operation", op))
    for imp in t.wasip1_imports:
        cmd.extend(("--wasip1-import", imp))
    for lib in t.links:
        cmd.extend(("--link-library", lib))
    for exp in t.exports:
        cmd.extend(("--export", exp))
    for inc in t.includedirs:
        ipath = (Path(inc) if Path(inc).is_absolute() else (project.root / inc)).resolve()
        cmd.extend(("-I", str(ipath)))
    for dfn in t.defines:
        cmd.extend(("-D", dfn))
    cmd.append("--")
    cmd.extend(str(src) for src in resolved.sources)

    if not quiet:
        print(f"[build] {t.name} ({resolved.lang}/{resolved.platform}, {resolved.abi}) -> {resolved.output}", flush=True)
    proc = subprocess.run(cmd)
    if proc.returncode != 0:
        raise WrosBuildError(f"build failed for target {t.name!r} (exit {proc.returncode})")
    return resolved.output


def run_target(
    resolved: ResolvedTarget,
    engine: str,
    *,
    workdir: Path | None = None,
    runargs: list[str] | None = None,
    timeout: int | None = None,
) -> int:
    """Execute one built guest module under `uwvm2-ros` via `tools/xmake/run_guest.py`."""
    if engine not in ("int", "aot"):
        raise WrosBuildError(f"engine must be 'int' or 'aot', got {engine!r}")
    if not resolved.output.is_file():
        raise WrosBuildError(f"built Wasm artifact not found: {resolved.output}")
    cmd: list[str] = [
        sys.executable, "-I", "-B", str(resolved.sdk / "tools/xmake/run_guest.py"),
        str(resolved.output),
        "--engine", engine,
        "--core", resolved.core,
        "--mte" if resolved.mte else "--no-mte",
        "--eh" if resolved.eh else "--no-eh",
        "--memory64" if resolved.memory64 else "--no-memory64",
        "--threads" if resolved.threads else "--no-threads",
    ]
    if re.search(r"_adm[1-9]\d*$", resolved.abi):
        cmd.append("--adm")
    if resolved.runtime_memtag:
        cmd.extend(("--memtag-mode", resolved.runtime_memtag))
    if workdir is not None:
        cmd.extend(("--workdir", str(workdir)))
    elif env_tmp := os.environ.get("TMPDIR"):
        cmd.extend(("--workdir", env_tmp))
    if timeout is not None:
        cmd.extend(("--timeout", str(timeout)))
    if resolved.lang in ("r", "cl", "perl"):
        effective_args = runargs if runargs is not None else resolved.target.runargs
        for val in effective_args:
            cmd.append(f"--{resolved.lang}-arg={val}")
    for query in resolved.queries:
        cmd.extend(("--query", query))
    return subprocess.run(cmd).returncode


def _config_path(project: WrosProject) -> Path:
    return project.root / "build" / "py" / "config.json"


def _load_config(project: WrosProject) -> dict[str, Any]:
    cfg = _config_path(project)
    if cfg.is_file():
        return json.loads(cfg.read_text(encoding="utf-8"))
    return {}


def _discover_project(project_dir: Path) -> WrosProject:
    build_py = project_dir / "build.py"
    if build_py.is_file():
        spec = importlib.util.spec_from_file_location("_wros_user_build", build_py)
        if spec is None or spec.loader is None:
            raise WrosBuildError(f"cannot import {build_py}")
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        if hasattr(mod, "configure_project"):
            proj = mod.configure_project()
            if isinstance(proj, WrosProject):
                return proj
        if hasattr(mod, "PROJECT") and isinstance(mod.PROJECT, WrosProject):
            return mod.PROJECT
    proj_json = project_dir / "wros_project.json"
    if proj_json.is_file():
        return WrosProject.from_json(proj_json)
    xmake_lua = project_dir / "xmake.lua"
    if xmake_lua.is_file():
        return WrosProject.from_xmake_lua(xmake_lua)
    raise WrosBuildError(f"no build.py, wros_project.json, or xmake.lua found in {project_dir}")


# ---------------------------------------------------------------------------
# Normative build.py generator
# ---------------------------------------------------------------------------

def _lit(val: Any) -> str:
    """Format a Python literal cleanly using PEP 8 double quotes for strings."""
    if isinstance(val, str):
        return json.dumps(val, ensure_ascii=False)
    return repr(val)


def _lit_args(items: Iterable[Any]) -> str:
    return ", ".join(_lit(x) for x in items)


def _lua_lit(val: Any) -> str:
    """Format a Lua string/boolean/number literal cleanly."""
    if isinstance(val, bool):
        return "true" if val else "false"
    if isinstance(val, int):
        return str(val)
    return json.dumps(str(val), ensure_ascii=False)


def _lua_args(items: Iterable[Any]) -> str:
    return ", ".join(_lua_lit(x) for x in items)


def render_xmake_lua(project: WrosProject, *, description: str | None = None) -> str:
    """Render an official, well-commented `xmake.lua` using granular `set_wros_*()` controls."""
    banner = description or f"WROS SDK v2 guest project for {project.name}."
    lines: list[str] = [
        f"-- {banner}",
        "-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).",
        "-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.",
        'set_xmakever("2.8.0")',
        f"set_project({_lua_lit(project.name)})",
        f"set_version({_lua_lit(project.version)})",
        'includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))',
    ]
    for t in project.targets:
        lines += [
            "",
            f"target({_lua_lit(t.name)})",
            f"    set_kind({_lua_lit(t.kind)})",
        ]
        if t.filename:
            lines.append(f"    set_filename({_lua_lit(t.filename)})")
        if t.language:
            lines.append(f"    set_wros_language({_lua_lit(t.language)})")
        if t.platform:
            lines.append(f"    set_wros_platform({_lua_lit(t.platform)})")
        if t.abi:
            lines.append(f"    set_wros_abi({_lua_lit(t.abi)})")
        if t.core:
            lines.append(f"    set_wros_core({_lua_lit(t.core)})")
        if t.memory64 is not None:
            lines.append(f"    set_wros_memory64({_lua_lit(t.memory64)})")
        if t.mte is not None:
            lines.append(f"    set_wros_mte({_lua_lit(t.mte)})")
        if t.eh is not None:
            lines.append(f"    set_wros_eh({_lua_lit(t.eh)})")
        if t.threads is not None:
            lines.append(f"    set_wros_threads({_lua_lit(t.threads)})")
        if t.runtime_memtag:
            lines.append(f"    set_wros_runtime_memtag({_lua_lit(t.runtime_memtag)})")
        if t.std:
            lines.append(f"    set_wros_std({_lua_lit(t.std)})")
        if t.herbceptions is not None:
            lines.append(f"    set_wros_herbceptions({_lua_lit(t.herbceptions)})")
        if t.sjlj is not None:
            lines.append(f"    set_wros_sjlj({_lua_lit(t.sjlj)})")
        if t.max_memory_pages is not None:
            lines.append(f"    set_wros_max_memory_pages({int(t.max_memory_pages)})")
        if t.reactor:
            lines.append("    set_wros_reactor(true)")
        if t.as_driver:
            lines.append("    set_wros_as_driver(true)")
        if t.freestanding:
            lines.append("    set_wros_freestanding(true)")
        if t.betterc:
            lines.append("    set_wros_betterc(true)")
        if t.entry:
            lines.append(f"    set_wros_entry({_lua_lit(t.entry)})")
        if t.main_class:
            lines.append(f"    set_wros_main_class({_lua_lit(t.main_class)})")
        if t.swift_package:
            lines.append(f"    set_wros_swift_package({_lua_lit(t.swift_package)})")
        if t.optimize:
            lines.append(f"    set_optimize({_lua_lit(t.optimize)})")
        if t.symbols:
            lines.append(f"    set_symbols({_lua_args(t.symbols)})")
        if t.includedirs:
            lines.append(f"    add_includedirs({_lua_args(t.includedirs)})")
        if t.defines:
            lines.append(f"    add_defines({_lua_args(t.defines)})")
        if t.links:
            lines.append(f"    add_links({_lua_args(t.links)})")
        if t.operations:
            lines.append(f"    add_wros_operations({_lua_args(t.operations)})")
        if t.wasip1_imports:
            lines.append(f"    add_wros_wasip1_imports({_lua_args(t.wasip1_imports)})")
        if t.exports:
            lines.append(f"    add_wros_exports({_lua_args(t.exports)})")
        if t.classpaths:
            lines.append(f"    add_wros_classpaths({_lua_args(t.classpaths)})")
        if t.references:
            lines.append(f"    add_wros_references({_lua_args(t.references)})")
        for zm in t.zig_modules:
            mname, _, mfile = zm.partition("=")
            lines.append(f"    add_wros_zig_module({_lua_lit(mname)}, {_lua_lit(mfile)})")
        if t.files:
            lines.append(f"    add_files({_lua_args(t.files)})")
        if t.queries:
            lines.append(f"    set_wros_test_queries({_lua_args(t.queries)})")
        if t.tests:
            lines.append(f"    add_wros_tests({_lua_args(t.tests)})")
        if t.runargs:
            lines.append(f"    set_runargs({_lua_args(t.runargs)})")
        lines.append("target_end()")
    lines.append("")
    return "\n".join(lines)


def render_build_py(project: WrosProject, *, description: str | None = None) -> str:
    """Render a standalone, PEP 8 compliant `build.py` for any `WrosProject`."""
    header_desc = description or f"Normative Python build script for `{project.name}`."
    lines: list[str] = [
        "#!/usr/bin/env python3",
        f'"""{header_desc}',
        "",
        "Coexists cleanly alongside `xmake.lua` using the SDK's `wros_build.py` driver.",
        "Examples:",
        "    python3 build.py configure --abi wasm64_adm16",
        "    python3 build.py build",
        "    python3 build.py test",
        "    python3 build.py run",
        "    python3 build.py info --json",
        "    python3 build.py clean",
        '"""',
        "from __future__ import annotations",
        "",
        "import os",
        "from pathlib import Path",
        "import sys",
        "",
        "",
        "def _load_wros_build():",
        '    """Locate `tools/xmake/wros_build.py` in `--sdk`, `$UWVM_ROS_SDK_ROOT`, or source tree."""',
        "    candidates: list[Path] = []",
        "    for idx, arg in enumerate(sys.argv[1:]):",
        '        if arg == "--sdk" and idx + 2 < len(sys.argv):',
        '            candidates.append(Path(sys.argv[idx + 2]) / "tools/xmake")',
        '        elif arg.startswith("--sdk="):',
        '            candidates.append(Path(arg.split("=", 1)[1]) / "tools/xmake")',
        '    if env_sdk := os.environ.get("UWVM_ROS_SDK_ROOT"):',
        '        candidates.append(Path(env_sdk) / "tools/xmake")',
        "    here = Path(__file__).resolve()",
        "    for parent in here.parents:",
        '        if (parent / "tools/xmake/wros_build.py").is_file():',
        '            candidates.append(parent / "tools/xmake")',
        '        if (parent / "src/xmake/wros_build.py").is_file():',
        '            candidates.append(parent / "src/xmake")',
        "    for candidate in candidates:",
        '        if (candidate / "wros_build.py").is_file():',
        "            c_str = str(candidate)",
        "            if c_str not in sys.path:",
        "                sys.path.insert(0, c_str)",
        "            import wros_build",
        "            return wros_build",
        '    raise SystemExit("Unable to locate wros_build.py; set UWVM_ROS_SDK_ROOT or pass --sdk PATH")',
        "",
        "",
        "wros_build = _load_wros_build()",
        "",
        "",
        "def configure_project() -> wros_build.WrosProject:",
        '    """Declare the WROS project targets, profiles, sources, and VM tests."""',
        "    project = wros_build.WrosProject(",
        f"        name={_lit(project.name)},",
        f"        version={_lit(project.version)},",
        "        root=Path(__file__).resolve().parent,",
        "    )",
    ]

    for t in project.targets:
        lines += [
            "",
            f"    t = project.target({_lit(t.name)})",
            f"    t.set_kind({_lit(t.kind)})",
        ]
        if t.filename:
            lines.append(f"    t.set_filename({_lit(t.filename)})")
        if t.language:
            lines.append(f"    t.set_language({_lit(t.language)})")
        if t.platform:
            lines.append(f"    t.set_platform({_lit(t.platform)})")
        if t.abi:
            lines.append(f"    t.set_abi({_lit(t.abi)})")
        if t.core:
            lines.append(f"    t.set_core({_lit(t.core)})")
        if t.memory64 is not None:
            lines.append(f"    t.set_memory64({_lit(t.memory64)})")
        if t.mte is not None:
            lines.append(f"    t.set_mte({_lit(t.mte)})")
        if t.eh is not None:
            lines.append(f"    t.set_eh({_lit(t.eh)})")
        if t.threads is not None:
            lines.append(f"    t.set_threads({_lit(t.threads)})")
        if t.runtime_memtag:
            lines.append(f"    t.set_runtime_memtag({_lit(t.runtime_memtag)})")
        if t.std:
            lines.append(f"    t.set_std({_lit(t.std)})")
        if t.herbceptions is not None:
            lines.append(f"    t.set_herbceptions({_lit(t.herbceptions)})")
        if t.sjlj is not None:
            lines.append(f"    t.set_sjlj({_lit(t.sjlj)})")
        if t.max_memory_pages is not None:
            lines.append(f"    t.set_max_memory_pages({_lit(t.max_memory_pages)})")
        if t.reactor:
            lines.append("    t.set_reactor(True)")
        if t.as_driver:
            lines.append("    t.set_as_driver(True)")
        if t.freestanding:
            lines.append("    t.set_freestanding(True)")
        if t.betterc:
            lines.append("    t.set_betterc(True)")
        if t.entry:
            lines.append(f"    t.set_entry({_lit(t.entry)})")
        if t.main_class:
            lines.append(f"    t.set_main_class({_lit(t.main_class)})")
        if t.swift_package:
            lines.append(f"    t.set_swift_package({_lit(t.swift_package)})")
        if t.optimize:
            lines.append(f"    t.set_optimize({_lit(t.optimize)})")
        if t.symbols:
            lines.append(f"    t.set_symbols({_lit_args(t.symbols)})")
        if t.includedirs:
            lines.append(f"    t.add_includedirs({_lit_args(t.includedirs)})")
        if t.defines:
            lines.append(f"    t.add_defines({_lit_args(t.defines)})")
        if t.links:
            lines.append(f"    t.add_links({_lit_args(t.links)})")
        if t.operations:
            lines.append(f"    t.add_operations({_lit_args(t.operations)})")
        if t.wasip1_imports:
            lines.append(f"    t.add_wasip1_imports({_lit_args(t.wasip1_imports)})")
        if t.exports:
            lines.append(f"    t.add_exports({_lit_args(t.exports)})")
        if t.classpaths:
            lines.append(f"    t.add_classpaths({_lit_args(t.classpaths)})")
        if t.references:
            lines.append(f"    t.add_references({_lit_args(t.references)})")
        for zm in t.zig_modules:
            mname, _, mfile = zm.partition("=")
            lines.append(f"    t.add_zig_module({_lit(mname)}, {_lit(mfile)})")
        if t.files:
            lines.append(f"    t.add_files({_lit_args(t.files)})")
        if t.queries:
            lines.append(f"    t.set_test_queries({_lit_args(t.queries)})")
        if t.tests:
            lines.append(f"    t.add_tests({_lit_args(t.tests)})")
        if t.runargs:
            lines.append(f"    t.set_runargs({_lit_args(t.runargs)})")

    lines += [
        "",
        "    return project",
        "",
        "",
        "def main(argv: list[str] | None = None) -> int:",
        '    """Execute the standard WROS Python build CLI for this project."""',
        "    return wros_build.run_cli(configure_project(), argv)",
        "",
        "",
        'if __name__ == "__main__":',
        "    raise SystemExit(main())",
        "",
    ]
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# CLI frontend
# ---------------------------------------------------------------------------

def _add_common_flags(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("-C", "--project-dir", type=Path, help="project directory (default: current directory)")
    parser.add_argument("--sdk", type=Path, help="installed WROS SDK prefix (defaults to $UWVM_ROS_SDK_ROOT)")
    parser.add_argument("-a", "--abi", help="override guest ABI (e.g., wasm64_adm16, wasm64, wasm32)")
    parser.add_argument("--core", choices=("3.0", "mvp"), help="override WebAssembly core baseline")
    for flag in ("mte", "eh", "memory64", "threads"):
        parser.add_argument("--" + flag, action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"), help="runtime WasmMTE policy")
    parser.add_argument("-m", "--mode", choices=("release", "debug"), default="release")
    parser.add_argument("-O", "--optimize", choices=tuple(OPTIMIZE_LEVELS.keys()), help="optimization level override")
    parser.add_argument("-g", "--debug", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--target", dest="targets", action="append", default=[], help="select specific target(s)")


def run_cli(project: WrosProject | None = None, argv: list[str] | None = None) -> int:
    """Parse CLI arguments and execute configure/build/test/run/info/clean."""
    parser = argparse.ArgumentParser(prog="wros_build", description="Build and verify WROS SDK v2 guests in Python")
    sub = parser.add_subparsers(dest="command")

    p_cfg = sub.add_parser("configure", help="persist build options into build/py/config.json")
    _add_common_flags(p_cfg)
    p_cfg.add_argument("--reset", action="store_true", help="clear saved configuration first")

    p_bld = sub.add_parser("build", help="compile target(s) to Core WebAssembly")
    _add_common_flags(p_bld)
    p_bld.add_argument("-o", "--output", type=Path, help="explicit output .wasm path (single-target only)")
    p_bld.add_argument("-q", "--quiet", action="store_true")

    p_tst = sub.add_parser("test", help="build (unless --no-build) and execute VM tests")
    _add_common_flags(p_tst)
    p_tst.add_argument("-o", "--output", type=Path, help="explicit output .wasm path")
    p_tst.add_argument("--engine", choices=("int", "aot", "both"), default="both")
    p_tst.add_argument("--no-build", action="store_true", help="reuse already-built .wasm module")
    p_tst.add_argument("--workdir", type=Path, help="temporary working directory passed to run_guest.py")
    p_tst.add_argument("--timeout", type=int, default=600, help="per-test timeout in seconds (default 600)")

    p_run = sub.add_parser("run", help="build (unless --no-build) and execute the guest entry")
    _add_common_flags(p_run)
    p_run.add_argument("-o", "--output", type=Path, help="explicit output .wasm path")
    p_run.add_argument("--engine", choices=("int", "aot"), default="int")
    p_run.add_argument("--no-build", action="store_true")
    p_run.add_argument("--workdir", type=Path)
    p_run.add_argument("--timeout", type=int)
    p_run.add_argument("guest_args", nargs="*", help="arguments forwarded to R/CL/Perl guests")

    p_inf = sub.add_parser("info", help="inspect resolved targets, SDK selection, and output paths")
    _add_common_flags(p_inf)
    p_inf.add_argument("--json", action="store_true", help="emit machine-readable JSON")

    p_cln = sub.add_parser("clean", help="remove Python build outputs under build/py")
    p_cln.add_argument("-C", "--project-dir", type=Path)
    p_cln.add_argument("--all", action="store_true", help="remove the entire build/ directory")

    raw_argv = list(sys.argv[1:] if argv is None else argv)
    known = {"configure", "build", "test", "run", "info", "clean", "-h", "--help"}
    if not raw_argv or raw_argv[0] not in known:
        raw_argv = ["build", *raw_argv]
    args = parser.parse_args(raw_argv)

    if project is None:
        pdir = (args.project_dir or Path.cwd()).resolve()
        project = _discover_project(pdir)
    elif args.project_dir is not None:
        project.root = args.project_dir.resolve()

    if args.command == "clean":
        target_dir = project.root / ("build" if args.all else "build/py")
        if target_dir.exists():
            shutil.rmtree(target_dir)
            print(f"[clean] removed {target_dir}")
        else:
            print(f"[clean] nothing to remove in {target_dir}")
        return 0

    try:
        cfg_file = _config_path(project)
        config = {} if (args.command == "configure" and args.reset) else _load_config(project)
        if args.command == "configure":
            updates = {
                "abi": args.abi,
                "core": args.core,
                "mte": args.mte,
                "eh": args.eh,
                "memory64": args.memory64,
                "threads": args.threads,
                "runtime_memtag": args.memtag_mode,
                "mode": args.mode,
            }
            for k, v in updates.items():
                if v is not None:
                    config[k] = v
            cfg_file.parent.mkdir(parents=True, exist_ok=True)
            cfg_file.write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")
            print(f"[configure] wrote {cfg_file}")
            return 0

        selected_targets = (
            [t for t in project.targets if t.name in args.targets]
            if args.targets else list(project.targets)
        )
        if not selected_targets:
            raise WrosBuildError(f"no matching targets found in project {project.name!r}")
        if getattr(args, "output", None) is not None and len(selected_targets) != 1:
            raise WrosBuildError("--output requires a single selected target")

        if args.command == "info":
            try:
                sdk: Path | None = resolve_sdk(args.sdk)
            except WrosBuildError:
                sdk = None
            effective_mode = config.get("mode", "release") if args.mode == "release" else args.mode
            if sdk is not None:
                resolved_list = [
                    _resolve_target(
                        project, t, sdk, config,
                        abi_override=args.abi,
                        core_override=args.core,
                        mte_override=args.mte,
                        eh_override=args.eh,
                        memory64_override=args.memory64,
                        threads_override=args.threads,
                        memtag_override=args.memtag_mode,
                        mode=effective_mode,
                        optimize_override=args.optimize,
                        debug_override=args.debug,
                        output_override=getattr(args, "output", None),
                    )
                    for t in selected_targets
                ]
                target_items = [
                    {
                        "name": r.target.name,
                        "language": r.lang,
                        "platform": r.platform,
                        "abi": r.abi,
                        "core": r.core,
                        "memory64": r.memory64,
                        "eh": r.eh,
                        "mte": r.mte,
                        "threads": r.threads,
                        "queries": r.queries,
                        "tests": r.tests,
                        "sources": [str(s) for s in r.sources],
                        "output": str(r.output),
                    }
                    for r in resolved_list
                ]
            else:
                target_items = [
                    {
                        "name": t.name,
                        "language": t.language,
                        "platform": t.platform,
                        "abi": t.abi or args.abi or "auto",
                        "core": t.core or args.core or "3.0",
                        "memory64": t.memory64 if t.memory64 is not None else args.memory64,
                        "eh": t.eh if t.eh is not None else args.eh,
                        "mte": t.mte if t.mte is not None else args.mte,
                        "threads": t.threads if t.threads is not None else args.threads,
                        "queries": list(t.queries),
                        "tests": list(t.tests),
                        "files": list(t.files),
                        "operations": list(t.operations),
                    }
                    for t in selected_targets
                ]
            payload = {
                "project": project.name,
                "version": project.version,
                "root": str(project.root),
                "sdk": str(sdk) if sdk is not None else None,
                "targets": target_items,
            }
            if args.json:
                print(json.dumps(payload, indent=2))
            else:
                print(f"Project: {payload['project']} ({payload['version']})")
                print(f"SDK:     {payload['sdk'] or '<uninstalled (source tree)>'}")
                for item in payload["targets"]:
                    print(
                        f"  Target {item['name']}: {item['language']}/{item['platform']} "
                        f"abi={item['abi']} core={item['core']} mte={item['mte']} eh={item['eh']} "
                        f"tests={item['tests']}"
                    )
            return 0

        sdk = resolve_sdk(args.sdk)
        effective_mode = config.get("mode", "release") if args.mode == "release" else args.mode
        resolved_list = [
            _resolve_target(
                project, t, sdk, config,
                abi_override=args.abi,
                core_override=args.core,
                mte_override=args.mte,
                eh_override=args.eh,
                memory64_override=args.memory64,
                threads_override=args.threads,
                memtag_override=args.memtag_mode,
                mode=effective_mode,
                optimize_override=args.optimize,
                debug_override=args.debug,
                output_override=getattr(args, "output", None),
            )
            for t in selected_targets
        ]

        if args.command == "build":
            for r in resolved_list:
                _build_with_root(project, r, quiet=args.quiet)
            return 0

        if args.command == "test":
            failures = 0
            total = 0
            for r in resolved_list:
                if not args.no_build:
                    _build_with_root(project, r)
                engines = list(r.tests) if r.tests else ["int", "aot"]
                if args.engine != "both":
                    engines = [e for e in engines if e == args.engine]
                for engine in engines:
                    total += 1
                    rc = run_target(r, engine, workdir=args.workdir, timeout=args.timeout)
                    status = "PASS" if rc == 0 else "FAIL"
                    print(f"[{status}] {r.target.name}/{engine} (rc={rc})", flush=True)
                    if rc != 0:
                        failures += 1
            if total == 0:
                print("[test] no matching test engines configured", flush=True)
            else:
                print(f"[test] {total - failures}/{total} passed", flush=True)
            return 1 if failures else 0

        if args.command == "run":
            r = resolved_list[0]
            if not args.no_build:
                _build_with_root(project, r)
            return run_target(
                r, args.engine, workdir=args.workdir,
                runargs=list(args.guest_args) if args.guest_args else None,
                timeout=args.timeout,
            )

    except (WrosBuildError, OSError, ValueError) as exc:
        print(f"wros_build error: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(run_cli())
