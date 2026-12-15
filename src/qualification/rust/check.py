"""Qualify one installed Rust toolchain with an original WASIp1 application."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys


def on(enabled):
    return str(enabled).lower()


def capture(command, directory, label):
    result = subprocess.run(command, cwd=directory, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                            timeout=180, check=False)
    (directory / (label + ".stdout")).write_bytes(result.stdout)
    (directory / (label + ".stderr")).write_bytes(result.stderr)
    return result


def run(args):
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "src/compilers/rust"))
    from profiles import matrix, profile_dir

    frontend = sdk / "bin/wrrs"
    rustc = sdk / "bin/rustc"
    runner = sdk / "tools/xmake/run_guest.py"
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    source = Path(__file__).with_name("secondary.rs" if args.secondary else "stdlib.rs")
    extra = []
    if args.secondary:
        extra = ["--secondary-memory", "64", "16", "3", "0", "65536", "65536",
                 "--secondary-memory", "32", "0", "0", "16", "1", "1"]
    rows = []
    for request, profile, error in matrix():
        target, threads, eh, mte = (request[name] for name in ("target", "threads", "eh", "mte"))
        if args.target is not None and target != args.target:
            continue
        if args.available_only and profile is not None and not (sdk / profile_dir(profile) / "lib").is_dir():
            continue
        opts = ["--" + ("" if request[name] else "no-") + name for name in ("threads", "eh", "mte")]
        directory = work / (request["target"] + "-" + "-".join(opts).replace("--", ""))
        directory.mkdir(exist_ok=True)
        output = directory / "guest.wasm"
        if output.exists():
            output.unlink()
        row = {"request": request, "profile": profile.to_dict() if profile else None}
        compile_result = capture([frontend, "--target", target, *opts, *extra, source, "-o", output], directory, "build")
        row["compiler_exit"] = compile_result.returncode
        if error is not None:
            row["passed"] = (compile_result.returncode != 0 and not output.exists()
                             and b"requires an ADM ABI with at least four" in compile_result.stderr)
        elif compile_result.returncode != 0:
            row["passed"] = False
        else:
            width = profile.address_bits
            expected = (f"rust-stdlib:47 pointer:{width} unwind:{on(eh)} threads:{on(threads)} "
                        f"heap_tag:{on(mte)} stack_tag:{on(mte)}\n").encode()
            row["sha256"] = hashlib.sha256(output.read_bytes()).hexdigest()
            row["engine"] = {}
            for engine in ("int", "aot"):
                flags = ["--adm"] if profile.adm_bits else []
                if args.secondary:
                    flags = ["--shared-secondary", "--custom-page-sizes", "--adm", "--mte"]
                result = capture([sys.executable, "-I", "-B", runner, output, "--engine", engine, "--core", "3.0",
                                  "--memory64", *opts, *flags, "--workdir", directory, "--query", "rust-runtime", "--query", "abi"],
                                 directory, engine)
                row["engine"][engine] = {"exit": result.returncode, "matches": result.stdout == expected}
            row["passed"] = all(e["exit"] == 0 and e["matches"] for e in row["engine"].values())
        rows.append(row)
        print(json.dumps(row), flush=True)

    unavailable = ("wasm32-wasip2", "wasm32-wasip3")
    targets = capture([rustc, "--print=target-list"], work, "targets")
    exclusions = {}
    for forbidden in unavailable:
        result = capture([frontend, "--target", forbidden, source, "-o", work / "forbidden.wasm"],
                         work, "reject-" + forbidden)
        exclusions[forbidden] = (targets.returncode == 0 and forbidden.encode() not in targets.stdout.splitlines()
                                 and result.returncode != 0 and not (work / "forbidden.wasm").exists())

    result = {"requests": rows, "excluded_targets": exclusions,
              "passed": sum(row["passed"] for row in rows), "total": len(rows)}
    (work / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
    return 0 if result["passed"] == len(rows) and all(exclusions.values()) else 1


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"))
    parser.add_argument("--secondary", action="store_true", help="add two mixed memories to each Rust command")
    parser.add_argument("--available-only", action="store_true")
    sys.exit(run(parser.parse_args()))
