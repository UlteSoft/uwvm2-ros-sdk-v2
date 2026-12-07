"""Package the selected WASIp1 Perl templates and check their producer inputs."""

import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "compilers/cc/policy")]
from build_host import verify_source
from guest_profile import CFAMILY_TARGETS, Profile
from imports import inspect
from project import EMPTY, data_count, embed


def sha(data):
    return hashlib.sha256(data).hexdigest()


def continuation_inputs(wasm_opt):
    """Identify the sources and Binaryen used to lower setjmp without Wasm EH."""
    src = HERE.parents[1]
    php = src / "runtimes/php"
    files = [php / "asyncify_libc.py", HERE / "continuations.py", src / "compilers/cc/policy/scalar_memory.c"]
    files.extend(p for p in (php / "wasi/asyncify").rglob("*") if p.is_file())
    return sha(wasm_opt.read_bytes()), {p.relative_to(src).as_posix(): sha(p.read_bytes()) for p in files}


def publish(root, paths, include_threads=False, serial_noeh=None, wasm_opt=None):
    upstream = verify_source()
    verify_source("cross")
    version = upstream["tag"].removeprefix("v")
    expected = {Profile.for_target(target, threads=threads, mte=mte, exceptions="eh").identity
                for target in CFAMILY_TARGETS for mte in ((False, True) if target == "wasm64_adm16" else (False,))
                for threads in ((False, True) if include_threads else (False,))}
    if serial_noeh is not None:
        if serial_noeh not in ("nomte", "all") or wasm_opt is None:
            raise ValueError("serial no-EH packaging requires a selected MTE mode and the producer wasm-opt")
        for target in CFAMILY_TARGETS:
            expected.add(Profile.for_target(target, threads=False, mte=False, exceptions="noeh").identity)
        if serial_noeh == "all":
            expected.add(Profile.for_target("wasm64_adm16", threads=False, mte=True, exceptions="noeh").identity)
        tool_hash, continuation_sources = continuation_inputs(wasm_opt)
    groups = {target: {} for target in CFAMILY_TARGETS}
    sources = None
    for path in paths:
        record = json.loads(path.read_bytes())
        profile = Profile.from_receipt(record["profile"])
        if profile.identity not in expected:
            raise ValueError(f"duplicate or unselected Perl profile in {path}")
        expected.remove(profile.identity)
        if sources is None:
            names = ("build_runtime.py", "build_host.py", "configure_wasip1.py", "core_modules.py", "project.py",
                     "project.c", "project.h", "project_read.S", "upstream.json", "upstream.git-blobs", "cross.json", "cross.git-blobs")
            sources = {name: sha((HERE / name).read_bytes()) for name in names}
        producer = dict(sources)
        if profile.threads:
            producer["thread_modules.py"] = sha((HERE / "thread_modules.py").read_bytes())
        if record["sources"] != producer or record["upstream"] != upstream["commit"]:
            raise ValueError(f"Perl producer sources differ in {path}")
        data = path.with_suffix(".wasm").read_bytes()
        layout, exports = [], {}
        imports = inspect(data, memory_layouts=layout, defined_function_exports=exports)
        if (len(data) != record["bytes"] or sha(data) != record["sha256"] or embed(data, EMPTY) != data
                or record["project_segment"] != data_count(data) - 1 or imports != record["imports"]
                or layout != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or exports.get("_start") != ([], [])):
            raise ValueError(f"Perl template differs from its release profile in {path}")
        host = [item for item in imports if item["module"] != "wasi_snapshot_preview1"]
        worker = exports.get("wasi_thread_start")
        if profile.threads:
            memory = {"module": "env", "name": "memory", "kind": 2}
            spawn = {"module": "wasi", "name": "thread-spawn", "kind": 0, "params": ["i32"], "results": ["i32"]}
            if len(host) != 2 or memory not in host or spawn not in host or worker != (["i32", "i32"], []):
                raise ValueError(f"Perl thread entry or imports differ from the WASI threads ABI in {path}")
        elif host or worker is not None:
            raise ValueError(f"unexpected worker import or export in serial Perl template {path}")
        key = f"shared/{profile.triple}/{profile.flavor}/perl.wasm"
        member = dict(profile=record["profile"], sha256=record["sha256"], bytes=len(data),
                      compiler_sha256=record["compiler"], closure_sha256=record["closure_sha256"])
        if profile.exceptions == "noeh":
            continuation = record["continuations"]
            if continuation["wasm_opt_sha256"] != tool_hash or continuation["sources"] != continuation_sources:
                raise ValueError(f"Perl continuation inputs differ from the release sources in {path}")
            member["continuations"] = continuation
        groups[profile.target][key] = data, member
    if expected:
        raise ValueError("missing Perl profiles: " + ", ".join(sorted(expected)))
    for target, files in groups.items():
        folder = root / (target + "-wasip1") / "wrperl"
        folder.mkdir(parents=True, exist_ok=True)
        profile = next(iter(files.values()))[1]["profile"]
        with tempfile.TemporaryDirectory(dir=folder) as directory:
            pending = Path(directory) / "perl.tar.xz"
            with tarfile.open(pending, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as bundle:
                for name, (data, _) in sorted(files.items()):
                    member = tarfile.TarInfo(name)
                    member.size, member.mode = len(data), 0o644
                    bundle.addfile(member, io.BytesIO(data))
            digest = sha(pending.read_bytes())
            archive = f"wrperl-{version}-{digest[:20]}.tar.xz"
            lock = dict(language="perl", version=version, schema=2, width=profile["address_bits"], adm_bits=profile["adm_bits"],
                        archive=archive, bytes=pending.stat().st_size, sha256=digest, source_index_sha256=upstream["git_blobs_sha256"],
                        upstream=upstream["commit"], members={name: item for name, (_, item) in files.items()})
            if include_threads:
                lock["ithreads"] = True
            if serial_noeh is not None:
                lock["serial_noeh"] = serial_noeh
            meta = Path(directory) / "release.json"
            meta.write_text(json.dumps(lock, indent=2, sort_keys=True) + "\n", encoding="utf-8")
            os.replace(pending, folder / archive)
            os.replace(meta, folder / "release.json")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--output", type=Path, required=True)
    cli.add_argument("--include-threads", action="store_true", help="require both serial and ithread EH images for every ABI")
    cli.add_argument("--serial-noeh", choices=("nomte","all"), help="include serial no-EH templates with the selected instrumentation")
    cli.add_argument("--wasm-opt", type=Path, help="Binaryen executable used by the no-EH producer")
    cli.add_argument("receipts", nargs="+", type=Path)
    args = cli.parse_args()
    publish(args.output, args.receipts, args.include_threads, args.serial_noeh, args.wasm_opt)
