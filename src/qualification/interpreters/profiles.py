"""Check shipped WASIp1 interpreter profiles against their installed bytes and code."""

import argparse
from dataclasses import asdict, dataclass
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "compilers/cc/policy"))
from imports import Reader, inspect, require_core


IMAGES = {"cl": "ecl", "js": "quickjs", "typescript": "quickjs", "py": "cpython", "lua": "lua",
          "perl": "perl", "php": "php", "r": "R", "ruby": "mruby", "tcl": "tclsh"}
METRIC = re.compile(r"^\s*(\[\w[\w -]*\]|\w+)\s*:\s*(\d+)\s*$", re.MULTILINE)
EXCEPTION_OPS = ("Try", "TryTable", "Throw", "ThrowRef", "Rethrow", "ResumeThrow")


@dataclass(frozen=True)
class Profile:
    width: int
    adm: int
    threads: bool
    eh: bool
    mte: bool

    def member(self, language):
        triple = f"wasm{self.width}-wasip1" + ("-threads" if self.threads else "")
        flavor = "core3.0-" + ("eh" if self.eh else "noeh") + ("-mte" if self.mte else "-nomte")
        if self.adm:
            flavor += f"-adm{self.adm}"
        return f"shared/{triple}/{flavor}/{IMAGES[language]}.wasm"


def profiles(language, *, full=False, perl_threads=False, perl_noeh=None):
    """Enumerate the shipped profiles or the complete sixteen-profile qualification target."""
    single_threaded = language == "cl" or (language == "perl" and not perl_threads)
    thread_modes = (False,) if single_threaded and not full else (False, True)
    exception_modes = (True,) if language in ("cl", "r", "perl") and not full else (False, True)
    memory_modes = ((32, 0, False), (64, 0, False), (64, 16, False), (64, 16, True))
    selected = [Profile(width, adm, threads, eh, mte) for width, adm, mte in memory_modes
                for threads in thread_modes for eh in exception_modes]
    if language == "perl" and not full and perl_noeh is not None:
        selected.extend(Profile(width, adm, False, False, mte) for width, adm, mte in memory_modes
                        if not mte or perl_noeh == "all")
    return selected


def validation_input(data, imports):
    """Keep executable sections byte-for-byte and give the validator control of its features."""
    flags = [row["limits"][0] for row in imports if row["kind"] == 2]
    reader = Reader(data)
    require_core(reader)
    view = memoryview(data)
    kept = []
    start = 0
    while reader.position < len(reader.data):
        section_start = reader.position
        section = reader.byte()
        body = Reader(reader.take(reader.uint()))
        if section == 5:
            flags.extend(body.limits(memory=True)[0] for _ in range(body.count()))
            body.end()
        elif section == 0 and body.name() == "target_features":
            # Binaryen enables features from this custom section after it reads CLI options.
            kept.append(view[start:section_start])
            start = reader.position
    if not kept:
        return flags, data
    kept.append(view[start:])
    return flags, b"".join(kept)


def verify_image(prefix, member, profile, record, tool):
    path = prefix / member
    data = path.read_bytes()
    digest = sha256(data).hexdigest()
    if len(data) != record["bytes"] or digest != record["sha256"]:
        raise ValueError("installed bytes differ from selection.json")
    layouts, exports = [], {}
    imports = inspect(data, memory_limits=True, memory_layouts=layouts, defined_function_exports=exports)
    if exports.get("_start") != ([], []):
        raise ValueError("missing locally defined _start of type () -> ()")
    if layouts != [(profile.width, profile.adm, profile.mte, 16)]:
        raise ValueError(f"unexpected main memory layout {layouts}")
    all_flags, validation_bytes = validation_input(data, imports)
    flags, = all_flags
    if bool(flags & 2) != profile.threads:
        raise ValueError(f"shared memory flag differs from profile (flags {flags:#x})")
    if profile.threads and path.name == "perl.wasm":
        spawn = [row for row in imports if row["module"] == "wasi" and row["name"] == "thread-spawn"]
        if (len(spawn) != 1 or spawn[0].get("params") != ["i32"] or spawn[0].get("results") != ["i32"]
                or exports.get("wasi_thread_start") != (["i32", "i32"], [])):
            raise ValueError("Perl ithreads template lacks its WASI spawn import or worker entry point")
    wasi = sorted(i["name"] for i in imports if i["kind"] == 0 and i["module"] == "wasi_snapshot_preview1")
    if not wasi or any(name.endswith("_wasm64") != (profile.width == 64) for name in wasi):
        raise ValueError(f"WASIp1 imports do not match the address ABI: {wasi}")

    args = [str(tool), "-", "--all-features"]
    if not profile.threads:
        args.append("--disable-threads")
    if not profile.eh:
        args.append("--disable-exception-handling")
    args.append("--metrics")
    with tempfile.TemporaryFile(dir=Path.cwd()) as diagnostics:
        run = subprocess.run(args, input=validation_bytes, stdout=subprocess.PIPE, stderr=diagnostics, timeout=300)
        if run.returncode:
            diagnostics.seek(0)
            detail = diagnostics.read(2048).decode(errors="replace").strip()
            raise ValueError(f"wasm-opt exit {run.returncode}: {detail}")
    counts = {k: int(v) for k, v in METRIC.findall(run.stdout.decode())}
    function_count = counts.get("[funcs]", 0)
    tag_count = counts.get("MemoryTag", 0)
    if not function_count or (tag_count > 0) != profile.mte:
        raise ValueError(f"decoded {function_count} functions and {tag_count} MemoryTag expressions")
    exception_tags = counts.get("[tags]", 0) + sum(i["kind"] == 4 for i in imports)
    exception_ops = {name: counts[name] for name in EXCEPTION_OPS if counts.get(name)}
    if not profile.eh and (exception_tags or exception_ops):
        raise ValueError(f"no-EH profile has {exception_tags} exception tags and operations {exception_ops}")
    return dict(bytes=len(data), sha256=digest, memory_flags=flags, wasi_imports=wasi,
                functions=function_count, memory_tag_expressions=tag_count,
                exception_tags=exception_tags, exception_operations=exception_ops,
                metrics_sha256=sha256(run.stdout).hexdigest())


def verify_selection(prefix, tool):
    manifest = (prefix / "selection.json").read_bytes()
    selected = json.loads(manifest)
    language = selected["language"]
    if selected["mode"] != "binary" or language not in IMAGES:
        raise ValueError(f"{prefix} must be an installed binary interpreter selection")
    image_prefix = prefix
    files = selected["files"]
    companion = None
    if language == "typescript":
        # wrts runs QuickJS from the sibling JavaScript installation.
        image_prefix = prefix.resolve().parent.parent / "js/binary"
        try:
            runtime_manifest = (image_prefix / "selection.json").read_bytes()
        except FileNotFoundError as error:
            raise ValueError(f"TypeScript requires its JavaScript installation at {image_prefix}") from error
        runtime = json.loads(runtime_manifest)
        if (runtime["language"] != "js" or runtime["mode"] != "binary" or
                any(runtime[key] != selected[key] for key in ("commit", "platform", "host"))):
            raise ValueError("TypeScript and its JavaScript runtime must match in commit, platform and host")
        files = runtime["files"]
        companion = dict(language="js", selection_sha256=sha256(runtime_manifest).hexdigest())
    perl_threads = False
    perl_noeh = None
    if language == "perl":
        flags = set()
        for target in ("wasm32", "wasm64", "wasm64_adm16"):
            name = f"share/uwros/perl/{target}-wasip1/release.json"
            content = (prefix / name).read_bytes()
            if sha256(content).hexdigest() != selected["files"][name]["sha256"]:
                raise ValueError(f"installed release manifest differs from selection.json: {name}")
            release = json.loads(content)
            threads, noeh = release.get("ithreads", False), release.get("serial_noeh")
            if type(threads) is not bool or ("serial_noeh" in release and noeh not in ("nomte", "all")):
                raise ValueError(f"invalid Perl release profiles in {name}")
            flags.add((threads, noeh))
        if len(flags) != 1:
            raise ValueError("Perl release manifests disagree on available profiles")
        perl_threads, perl_noeh = flags.pop()
    expected = {p.member(language): p for p in profiles(language, perl_threads=perl_threads, perl_noeh=perl_noeh)}
    full_matrix = {p.member(language) for p in profiles(language, full=True)}
    actual = {name for name in files if name.startswith("shared/") and name.endswith(".wasm")}
    result = dict(language=language, host=selected["host"], commit=selected["commit"],
                  selection_sha256=sha256(manifest).hexdigest(), missing=sorted(expected.keys() - actual),
                  unexpected=sorted(actual - expected.keys()), missing_from_full_matrix=sorted(full_matrix - actual),
                  images=[])
    if companion is not None:
        result["runtime_selection"] = companion
    for member in sorted(expected.keys() & actual):
        profile = expected[member]
        row = dict(member=member, profile=asdict(profile))
        try:
            row.update(verify_image(image_prefix, member, profile, files[member], tool))
        except (OSError, ValueError, subprocess.TimeoutExpired) as error:
            row["error"] = str(error)
        result["images"].append(row)
    result["passed"] = (not result["missing"] and not result["unexpected"] and
                        all("error" not in entry for entry in result["images"]))
    result["full_matrix_passed"] = result["passed"] and not result["missing_from_full_matrix"]
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--wasm-opt", type=Path, required=True, help="ADM/MTE-aware WROS Binaryen executable")
    parser.add_argument("--require-full", action="store_true", help="require all sixteen profiles for each selection")
    parser.add_argument("prefix", type=Path, nargs="+", help="installed interpreter directories containing selection.json")
    args = parser.parse_args()
    tool = args.wasm_opt.resolve(strict=True)
    selections = [verify_selection(prefix, tool) for prefix in args.prefix]
    json.dump(dict(tool_sha256=sha256(tool.read_bytes()).hexdigest(), selections=selections), sys.stdout, indent=2)
    print()
    required = "full_matrix_passed" if args.require_full else "passed"
    return 0 if all(item[required] for item in selections) else 1


if __name__ == "__main__":
    sys.exit(main())
