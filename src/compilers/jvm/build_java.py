"""Build an external Java application with the repository's TeaVM C port and installed WROS C SDK."""
import argparse
from contextlib import nullcontext
from hashlib import file_digest
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile
import urllib.request


HERE = Path(__file__).resolve().parent
CORE = HERE / "upstream/core/src/main"
DRIVER = HERE / "driver"


def verified(path, artifact):
    if path.stat().st_size != artifact["size"]:
        return False
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest() == artifact["sha256"]


def jars(cache, offline):
    """Use the same verified Maven artifacts for online and offline builds."""
    paths = []
    cache.mkdir(parents=True, exist_ok=True)
    for artifact in json.loads((HERE / "java-jars.json").read_text()):
        url = artifact["url"]
        path = cache / url.rsplit("/", 1)[1]
        if path.exists():
            if not verified(path, artifact):
                raise ValueError(f"size or SHA-256 mismatch for {path}")
        elif offline:
            raise ValueError(f"missing offline artifact {path}")
        else:
            with tempfile.NamedTemporaryFile(dir=cache, delete=False) as pending:
                pending_path = Path(pending.name)
            try:
                with urllib.request.urlopen(url, timeout=90) as source, pending_path.open("wb") as output:
                    remaining = artifact["size"]
                    while remaining:
                        block = source.read(min(remaining, 1024 * 1024))
                        if not block:
                            raise ValueError(f"short download for {url}")
                        output.write(block)
                        remaining -= len(block)
                    if source.read(1):
                        raise ValueError(f"oversize download for {url}")
                if not verified(pending_path, artifact):
                    raise ValueError(f"SHA-256 mismatch for {url}")
                os.replace(pending_path, path)
            finally:
                pending_path.unlink(missing_ok=True)
        paths.append(path)
    return paths


def build(args, work, artifacts, sources):
    scratch = work / "tmp"
    scratch.mkdir()
    sdk = work / "sdk"
    toolchain = sdk / "share/toolchains/teavm"
    toolchain.mkdir(parents=True)
    (toolchain / "jars").symlink_to(args.jars.resolve(), target_is_directory=True)
    (toolchain / "jars.list").write_text("".join(path.name + "\n" for path in artifacts))
    (toolchain / "platform").write_text("generic\n")

    for relative, target in (
        ("src/compilers/jvm/driver", DRIVER),
        ("include/u2rosv2/universal/java", HERE.parents[2] / "include/u2rosv2/universal/java"),
        ("libexec/java-c", args.c_sdk),
    ):
        link = sdk / relative
        link.parent.mkdir(parents=True, exist_ok=True)
        link.symlink_to(target, target_is_directory=True)

    build_classes = runpy.run_path(str(HERE / "prepare.py"))["build_classes"]
    build_classes(HERE, args.jdk, artifacts, toolchain, scratch)
    host_cp = os.pathsep.join(map(str, (toolchain / "host", CORE / "resources", toolchain / "runtime", *artifacts)))
    command = [args.jdk / "bin/java", "-XX:-UsePerfData", f"-Djava.io.tmpdir={scratch}",
               "-cp", host_cp, "WrosJava", sdk, "--main-class", args.main_class, "--target", args.target,
               "--eh" if args.eh else "--no-eh", "-o", args.output]
    if args.mte is not None:
        command.append("--mte" if args.mte else "--no-mte")
    if args.keep_work:
        command.extend(("--keep-work", work / "guest"))
    subprocess.run([*command, "--", *sources], check=True, env=dict(os.environ, TMPDIR=str(scratch)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jdk", required=True, type=Path, help="OpenJDK 21 home with bin/java and the jdk.compiler module")
    parser.add_argument("--c-sdk", required=True, type=Path, help="installed C SDK containing bin/wrc and its sysroot")
    parser.add_argument("--jars", required=True, type=Path, help="directory for the SHA-256-locked compiler JARs")
    parser.add_argument("--offline", action="store_true", help="require all locked JARs to be present")
    parser.add_argument("--main-class", required=True, help="binary name of the Java main class")
    parser.add_argument("--target", default="wasm64_adm16", help="Wasm pointer ABI")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--source-root", required=True, action="append", type=Path,
                        help="compile .java files in this source directory (repeat for dependencies)")
    parser.add_argument("--keep-work", type=Path, help="retain .class files and generated C in this new directory")
    parser.add_argument("-o", "--output", required=True, type=Path)
    args = parser.parse_args()
    if not all(part.replace("$", "_").isidentifier() for part in args.main_class.split(".")):
        parser.error("expected the Java binary name of a main class")
    roots = [root.resolve(strict=True) for root in args.source_root]
    sources = set()
    for root in roots:
        files = list(root.rglob("*.java")) if root.is_dir() else []
        if not files:
            parser.error(f"no Java sources under {root}")
        sources.update(file.resolve(strict=True) for file in files)
    args.output = args.output.absolute()
    if args.output.suffix != ".wasm":
        parser.error("expected a .wasm output filename")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.jdk = args.jdk.resolve(strict=True)
    args.c_sdk = args.c_sdk.resolve(strict=True)
    release = (args.jdk / "release").read_text().splitlines()
    if not any(line == 'JAVA_VERSION="21"' or line.startswith('JAVA_VERSION="21.') for line in release):
        parser.error(f"this producer requires an OpenJDK 21 image: {args.jdk}")
    for program in (args.jdk / "bin/java", args.c_sdk / "bin/wrc"):
        if not program.is_file() or not os.access(program, os.X_OK):
            parser.error(f"missing executable {program}")
    artifacts = jars(args.jars.resolve(), args.offline)
    if args.keep_work:
        work = args.keep_work.resolve()
        work.mkdir(parents=True, exist_ok=False)
        stage = nullcontext(work)
    else:
        stage = tempfile.TemporaryDirectory(prefix=".java-build-", dir=args.output.parent)
    with stage as directory:
        build(args, Path(directory), artifacts, sorted(sources))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Java guest build failed: {error}")
