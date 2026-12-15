"""Build a Core WASIp1 ECL interpreter using a release-matched native Lisp."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
SOURCE = HERE / "upstream"


def sha256(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def verify_source():
    """Reconstruct the official Git tree, substituting the recorded upstream blobs."""
    release = json.loads((HERE / "upstream.json").read_bytes())
    changes = dict(release["local_source_modifications"])

    def git_object(kind, data):
        return hashlib.sha1(kind + b" " + str(len(data)).encode() + b"\0" + data).digest()

    def tree(directory):
        entries = []
        for p in directory.iterdir():
            name = os.fsencode(p.name)
            if p.is_symlink():
                raise ValueError("unexpected symbolic link in ECL release: " + str(p))
            if p.is_dir():
                entries.append((name + b"/", b"40000 " + name + b"\0" + tree(p)))
                continue
            contents = p.read_bytes()
            # libffi's .gitattributes checks these project files out as CRLF.
            if p.is_relative_to(SOURCE / "src/libffi") and (p.match("*.sln") or p.match("*.vcxproj*")):
                contents = contents.replace(b"\r\n", b"\n")
            original = git_object(b"blob", contents)
            change = changes.pop(p.relative_to(SOURCE).as_posix(), None)
            if change is not None:
                if hashlib.sha256(contents).hexdigest() != change["modified_sha256"]:
                    raise ValueError("ECL port digest mismatch: " + str(p))
                original = bytes.fromhex(change["upstream_git_blob"])
            mode = b"100755" if p.stat().st_mode & 0o111 else b"100644"
            entries.append((name, mode + b" " + name + b"\0" + original))
        return git_object(b"tree", b"".join(entry for _, entry in sorted(entries)))

    if tree(SOURCE).hex() != release["tree"] or changes:
        raise ValueError("ECL sources differ from the recorded release tree and port")
    return release


def configure(build, env, arguments, jobs, *, install=False):
    build.mkdir()
    env = dict(env, buildir=str(build))
    command = ["sh", SOURCE / "src/configure", "--srcdir=" + str(SOURCE / "src"), *arguments]
    subprocess.run(command, check=True, cwd=build, env=env)
    subprocess.run(["make", "-j", str(jobs)], check=True, cwd=build, env=env)
    if install:
        subprocess.run(["make", "install"], check=True, cwd=build, env=env)


def record_link(work, compiler, arguments):
    """Preserve ECL's generated entry object so the project reader can be relinked."""
    replay = []
    for i, arg in enumerate(arguments):
        source = Path(arg)
        if not arg.startswith("-") and source.suffix in (".o", ".c") and source.is_file():
            kept = work / f"entry-{i}{source.suffix}"
            shutil.copyfile(source, kept)
            arg = str(kept)
        replay.append(arg)
    (work / "release-link.json").write_text(json.dumps(dict(cwd=os.getcwd(), command=[compiler, *replay])))
    os.execv(compiler, [compiler, *arguments])


def link_recorder(work, compiler):
    # The native ECL compiler removes its generated program object after linking.
    # Only the final command needs to retain it. Other configure and compile
    # invocations go directly to the original Clang.
    wrapper = work / "ecl-cc"
    record = shlex.join([sys.executable, "-IB", str(HERE / "build_runtime.py"),
                         "--record-release-link", str(work), compiler])
    wrapper.write_text("#!/bin/sh\nprevious=\nfor arg do\n"
                       "    if [ \"$previous\" = -o ] && [ \"$arg\" = bin/ecl.wasm ]; then\n"
                       f"        exec {record} \"$@\"\n"
                       "    fi\n    previous=$arg\ndone\n"
                       f"exec {shlex.quote(compiler)} \"$@\"\n")
    wrapper.chmod(0o755)
    return str(wrapper)


def cross_config(work, width):
    """Combine the upstream Wasm libc settings with the target C integer model."""
    configs = SOURCE / "src/util"
    lines = (configs / "wasm32-unknown-emscripten.cross_config").read_text().splitlines()
    if width == 64:
        model = dict(line.split("=", 1) for line in
                     (configs / "x86_64-linux-gnu.cross_config").read_text().splitlines())
        for i, line in enumerate(lines):
            key = line.split("=", 1)[0]
            if key.startswith("CL_"):
                lines[i] = key + "=" + model[key]
    path = work / "wasi.cross_config"
    path.write_text("\n".join(lines) + "\n")
    return path


def build(args, work, release):
    sys.path.insert(0, str(args.sdk / "install"))
    from compiler import compiler_environment, make_command
    from guest_profile import Profile
    from imports import inspect
    from portable_cc import prepare
    sys.path.insert(0, str(HERE))
    import project

    profile = Profile.for_target(args.target, mte=args.mte, exceptions="eh", threads=False)
    tools, closure = prepare(args.sdk, language="c", profile=profile)
    cc, producer = make_command(tools, [closure], profile, "c", ["-c"], verify=True, sjlj=True)
    cc.remove("-c")
    cc.append("-Wno-unused-command-line-argument")
    if profile.mte:
        cc.append("-DECL_WASI_TAGGED_ROOTS")
    scratch = work / "temp"
    scratch.mkdir()
    env = compiler_environment(tools)
    env.update(TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch), HOME=str(work), MAKEINFO="true")
    host = args.host_prefix
    if host is None:
        host = work / "host"
        configure(work / "host-build", dict(env, CFLAGS="-O2 -g0"), [
            "--prefix=" + str(host), "--disable-threads", "--with-tcp=no",
            "--with-dffi=no", "--with-system-gmp=yes"], args.jobs, install=True)
    tag = release["tag"]
    host_ecl = host / "bin/ecl"
    env.update(ECL_TO_RUN=str(host_ecl), ECLDIR=str(host / "lib" / ("ecl-" + tag)) + "/",
               LD_LIBRARY_PATH=str(host / "lib"))
    reply = subprocess.check_output([host_ecl, "-norc", "-eval",
        '(progn (format t "WROS-ECL ~A~%" (lisp-implementation-version)) (ext:quit 0))'],
        cwd=work, env=env, text=True)
    if "WROS-ECL " + tag not in reply.splitlines():
        raise ValueError("the native cross-compiler does not match the ECL release")
    flags = "-O2 -g0 -D_WASI_EMULATED_SIGNAL"
    ar = str(tools / "bin/llvm-ar")
    application_object = work / "project.o"
    reader_object = work / "project_read.o"
    project_library = work / "libwrosecl.a"
    subprocess.run([*cc, "-O2", "-c", HERE / "project.c", "-o", application_object], cwd=work, env=env, check=True)

    def compile_reader(index):
        subprocess.run([*cc, "-DWROS_ECL_PROJECT_INDEX=" + str(index), "-c", HERE / "project_read.S",
                        "-o", reader_object], cwd=work, env=env, check=True)
        subprocess.run([ar, "rcs", project_library, application_object, reader_object], cwd=work, env=env, check=True)

    compile_reader(0)
    recorded_cc = [link_recorder(work, str(cc[0])), *cc[1:]]
    env.update(CC=shlex.join(recorded_cc), CXX=shlex.join([*recorded_cc, "--driver-mode=g++"]),
               CPP=shlex.join([*cc, "-E"]), LD=shlex.join(recorded_cc), AR=ar,
               RANLIB=shlex.join([ar, "s"]), CC_FOR_BUILD="cc", CFLAGS=flags,
               CPPFLAGS="-D_WASI_EMULATED_SIGNAL", LDFLAGS="-Wl,-z,stack-size=1048576 -Wl,--wrap=cl_boot",
               LIBS=shlex.join([str(project_library), "-lwasi-emulated-signal", "-lsetjmp", "-lunwind", "-lm"]))
    host_triplet = subprocess.check_output(["sh", SOURCE / "src/config.guess"], cwd=work, env=env, text=True).strip()
    target = work / "target-build"
    configure(target, env, [
        "--host=wasm" + str(profile.address_bits) + "-unknown-wasi", "--build=" + host_triplet,
        "--prefix=/wros/ecl", "--with-cross-config=" + str(cross_config(work, profile.address_bits)),
        "--disable-shared", "--disable-threads", "--with-tcp=no", "--with-dffi=no", "--with-cmp=no",
        "--enable-gmp=portable", "--with-gmp-args=--enable-alloca=malloc-reentrant"], args.jobs)
    # The native Lisp generates these comparisons for the guest. An unmodified
    # host compiler can have the same version and still compare boxed integers
    # as masked C addresses, even when the target headers are correct.
    clos_source = target / "clos/fixup.c"
    if profile.adm_bits and b"ecl_same_object(" not in clos_source.read_bytes():
        raise ValueError("the native ECL compiler must implement boxed identity for ADM targets")
    raw = target / "bin/ecl.wasm"
    if not raw.is_file():
        raise RuntimeError("ECL did not link the WASIp1 command; see the native cross-compiler link output")
    if args.robot_state:
        # ecl/config.h and the configured ABI are available only after the
        # initial cross build. Relink once before fixing the final data index.
        base = HERE.parents[2]
        state = base / "platform/robot_state"
        for unit in (HERE / "project.c", state / "projection.c", state / "session.c",
                     base / "include/u2rosv2/platform/robot_state/cl/embedded.c"):
            obj = work / (unit.stem + ".o")
            subprocess.run([*cc, "-DWROS_ROBOT_STATE", "-D_WASI_EMULATED_SIGNAL", "-O2",
                            "-I", target, "-I", target / "include", "-ffp-contract=off",
                            "-c", unit, "-o", obj], cwd=work, env=env, check=True)
            subprocess.run([ar, "rcs", project_library, obj], cwd=work, env=env, check=True)
        link = json.loads((work / "release-link.json").read_bytes())
        raw.unlink()
        subprocess.run(link["command"], cwd=link["cwd"], env=env, check=True)
    index = project.data_count(raw.read_bytes())
    compile_reader(index)
    # Reuse the generated entry and all libraries with the final data index.
    # A second bootstrap would regenerate the Lisp modules and their static data.
    link = json.loads((work / "release-link.json").read_bytes())
    raw.unlink()
    subprocess.run(link["command"], cwd=link["cwd"], env=env, check=True)
    reserved = work / "ecl-project.wasm"
    reserved.write_bytes(project.reserve(raw.read_bytes(), index))
    spilled = work / "ecl.wasm"
    # ecl_min is a configure placeholder when cross compiling. Check the linked program itself.
    subprocess.run([args.wasm_opt, reserved, "--all-features", "--disable-compact-imports",
                    "--spill-pointers", "-g", "-o", spilled], check=True, cwd=work,
                   env=dict(env, BINARYEN_CORES=str(args.jobs)))
    layouts, exports = [], {}
    image = spilled.read_bytes()
    imports = inspect(image, memory_layouts=layouts, defined_function_exports=exports)
    allowed = set()
    if args.robot_state:
        import runpy
        allowed = runpy.run_path(str(state / "runtime_imports.py"))["session_imports"](imports)
    if (layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]
            or exports.get("_start") != ([], [])
            or any((row["module"] != "wasi_snapshot_preview1" and (row["module"], row["name"]) not in allowed)
                   or row["kind"] != 0 for row in imports)):
        raise ValueError("the ECL image has an unexpected memory, command entry or host import")
    if project.data_count(image) != index + 1 or project.embed(image, project.EMPTY) != image:
        raise ValueError("the stack spill transform changed the ECL project segment")
    receipt = dict(ecl=tag, source_commit=release["commit"], upstream_tree=release["tree"],
                   profile=profile.to_dict(), compiler_sha256=producer["compiler_sha256"],
                   closure_sha256=producer["closure_sha256"], host_ecl_sha256=sha256(host_ecl),
                   generated_clos_fixup_sha256=sha256(clos_source),
                   project_segment=index, source_manifest_sha256=sha256(HERE / "upstream.json"),
                   producer_sources={name: sha256(HERE / name) for name in
                                     ("build_runtime.py", "project.py", "project.c", "project_read.S")},
                   wasm_opt_sha256=sha256(args.wasm_opt), raw_sha256=sha256(raw), sha256=sha256(spilled),
                   imports=imports)
    # The caller publishes the validated image and its receipt together from an empty directory.
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.output.parent, prefix=".ecl-release-") as stage:
        stage = Path(stage)
        shutil.copyfile(spilled, stage / "ecl.wasm")
        (stage / "producer.json").write_text(json.dumps(receipt, indent=2) + "\n")
        stage.rename(args.output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="installed binary WROS C SDK")
    parser.add_argument("--wasm-opt", required=True, type=Path, help="WROS Binaryen producer executable")
    parser.add_argument("--host-prefix", type=Path, help="native ECL built from this port of the exact release")
    parser.add_argument("--work", type=Path, required=True, help="project disk build directory")
    parser.add_argument("--output", type=Path, required=True, help="new release directory")
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("-j", "--jobs", type=int, default=2)
    parser.add_argument("--robot-state", action="store_true", help="register the static WROS-GUEST package")
    args = parser.parse_args()
    if args.jobs < 1 or args.output.exists():
        parser.error("supply a positive job count and an unused output directory")
    args.sdk = args.sdk.resolve(strict=True)
    args.wasm_opt = args.wasm_opt.resolve(strict=True)
    if args.host_prefix:
        args.host_prefix = args.host_prefix.resolve(strict=True)
    args.output = args.output.resolve()
    args.work.mkdir(parents=True, exist_ok=True)
    release = verify_source()
    with tempfile.TemporaryDirectory(dir=args.work.resolve(), prefix="ecl-") as directory:
        build(args, Path(directory), release)


if __name__ == "__main__":
    if sys.argv[1:2] == ["--record-release-link"]:
        record_link(Path(sys.argv[2]), sys.argv[3], sys.argv[4:])
    else:
        main()
