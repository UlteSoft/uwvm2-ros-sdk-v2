#!/usr/bin/env python3
"""Build and decode real language guests with default Wasm EH and with explicit --no-eh."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from optional_isa_suite import LANGUAGES, PROFILE_KEYS, fields
from sysroot_suite import add_vm_identity_options, capture, digest, installed_frontend, release_targets, runtime_args, verified_vm


def require(condition, message):
    if not condition:
        raise ValueError(message)


def cell(args, sdk, frontend, target, out, inspect):
    out.mkdir(parents=True)
    language = frontend["language"]
    _, driver, suffix, _ = LANGUAGES[language]
    guest = out / "guest.wasm"
    flags = ["-D", "EXPECT_WASM_EH"] if target.eh else ["--no-eh"]
    command = [sdk / "bin" / driver, *flags, "--build-receipt", HERE / ("probe" + suffix), "-o", guest]
    build = capture(command, out, "compile", args.timeout)
    require(build.get("returncode") == 0, f"compile failed: {out / 'compile.err'}")
    receipt_path = Path(str(guest) + ".wros-build.json")
    receipt = json.loads(receipt_path.read_bytes())
    key = Path(target.profile.triple) / target.profile.flavor
    tools = sdk / "share/toolchains/portable"
    entry = json.loads((tools / "distribution.json").read_bytes())["libraries"][str(key)]
    sysroots = tools / "sysroots" / key / "sysroots.json"
    require(digest(sysroots) == entry["sysroots_sha256"], "installed sysroot receipt differs from catalog")
    record, = json.loads(sysroots.read_bytes())["targets"]
    closure = hashlib.sha256(json.dumps(record, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
    require(receipt["format"] == "wros-build-receipt" and receipt["language"] == language
            and receipt["profile"] == record["guest_profile"] == target.profile.to_dict()
            and receipt["compiler_sha256"] == frontend["frontend_sha256"] and receipt["sysroot_sha256"] == closure
            and receipt["artifact_sha256"] == digest(guest), "compiler, sysroot, profile or output receipt differs")
    if language in ("objc", "objcpp"):
        runtime = sdk / "share/uwros/objc" / key / "runtime.json"
        require(receipt["objc_runtime_sha256"] == digest(runtime)
                and json.loads(runtime.read_bytes())["sysroot_sha256"] == closure, "GNUstep receipt differs")
    imports = target.inspect_guest(inspect, guest.read_bytes())
    decode = capture([args.decoder, guest], out, "decode", args.timeout)
    require(decode.get("returncode") == 0, f"decode failed: {out / 'decode.err'}")
    line = (out / "decode.out").read_text().splitlines()[0]
    require(line.startswith("MODULE "), "missing module decoder counts")
    counts = fields(line, PROFILE_KEYS)
    require(counts["memtag_total"] > 0 and not any(counts[k] for k in ("shared_memories", "thread_spawn_imports", "threads_total")),
            "expected MTE operations and private single-threaded memory")
    if not target.eh:
        require(counts["eh_total"] == counts["tags"] == 0, "--no-eh module contains Wasm EH")
    elif language != "c":
        require(counts["eh_total"] > 0 and counts["tags"] > 0, "default EH guest lacks native exception instructions or tags")
    runs = {}
    if args.vm:
        for engine in ("int", "aot"):
            argv = runtime_args(args.vm, engine, target, imports, None, guest)
            argv[1:1] = ["--wasm-policy-global", "runtime.memtag-backend", "software"]
            runs[engine] = capture(argv, out, engine, args.timeout)
            require(runs[engine].get("returncode") == 0 and (out / (engine + ".out")).read_bytes() == b"profile-ok\n",
                    f"guest result differs: {out}/{engine}")
    return dict(language=language, build=build, profile=target.name, wasm_sha256=receipt["artifact_sha256"],
                receipt_sha256=digest(receipt_path), sysroot_sha256=closure, decode=decode, counts=counts, runs=runs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("cc-sdk", "cxx-sdk", "objc-sdk", "objcpp-sdk", "decoder", "vm", "work"):
        parser.add_argument("--" + name, type=lambda path: Path(path).resolve(), required=name in ("decoder", "work"))
    parser.add_argument("--language", choices=LANGUAGES, action="append")
    parser.add_argument("--sdk-commit", required=True, help="expected full SDK installation revision")
    parser.add_argument("--timeout", type=int, default=240)
    add_vm_identity_options(parser)
    args = parser.parse_args()
    languages = list(dict.fromkeys(args.language or LANGUAGES))
    sdks = {lang: getattr(args, LANGUAGES[lang][0]) for lang in languages}
    if not all(sdks.values()) or args.timeout <= 0:
        parser.error("supply each selected SDK and a positive timeout")
    args.work.mkdir(parents=True, exist_ok=False)
    scratch = args.work / "scratch"
    scratch.mkdir()
    os.environ.update(TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch))
    frontends = {l: installed_frontend(s, l, LANGUAGES[l][1]) for l, s in sdks.items()}
    require(all(f["commit"] == args.sdk_commit for f in frontends.values()) and
            len({(f["host"], f["mode"], f["imports_reader_sha256"]) for f in frontends.values()}) == 1,
            "installed frontends differ from the requested revision or each other")
    sys.path.insert(0, str(next(iter(sdks.values())) / "install"))
    from imports import inspect
    targets = [t for t in release_targets() if t.image == "wasm64_adm16" and t.mte and not t.threads]
    require(len(targets) == 2 and {t.eh for t in targets} == {False, True}, "incomplete ADM16 inventory")
    summary = dict(frontends=frontends, decoder_sha256=digest(args.decoder), vm=verified_vm(args) if args.vm else None,
                   sources={p.name: digest(p) for p in sorted(HERE.iterdir()) if p.is_file()}, results=[])
    for lang in languages:
        for target in sorted(targets, key=lambda t: not t.eh):
            out = args.work / lang / ("default" if target.eh else "noeh")
            summary["results"].append(cell(args, sdks[lang], frontends[lang], target, out, inspect))
    (args.work / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")


if __name__ == "__main__":
    main()
