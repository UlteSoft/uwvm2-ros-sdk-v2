#!/usr/bin/env python3
"""Qualify public C-family binary selections and assemble their reviewed default routes."""
import argparse
from dataclasses import replace
import hashlib
import io
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
CFAMILY = HERE.parent
POLICY = ROOT / "src/compilers/cc/policy"
sys.path[:0] = [str(HERE), str(CFAMILY), str(POLICY)]
from records import observations, require
from sysroot_suite import Target, capture, digest, runtime_args
import qualification as q
from artifacts import read_bounded, sections, unique_object
from guest_profile import Profile
from imports import inspect

HOSTS = ("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf")
DRIVERS = {"c": "wrc", "cpp": "wrcc"}
SETTINGS = {"optimization": "3", "debug": True}
PROFILE = Profile()
TARGET = Target(PROFILE.target, PROFILE)
UNWIND = Target(PROFILE.target, replace(PROFILE, exceptions="eh"))
ENGINES = ("int", "aot")
PROGRAMS = ("c", "cpp", "herbceptions", "unwind")
BUILDS = (*PROGRAMS, "bridge")
SRC = HERE.relative_to(ROOT)
LIFECYCLE = SRC.parent / "memtag_fixtures/allocation_lifecycle.c"
TYPED_ERROR = Path("src/examples/cpp/herbceptions/typed-error.cpp")
VM_TARGET = Path("document/qualification/runtime-qualification.json")
INDEX = Path("src/compilers/cc/distribution/memory-neighbors.json")
SYSROOTS = Path("share/toolchains/portable/sysroots") / PROFILE.triple
SYSROOT = SYSROOTS / PROFILE.flavor / "sysroots.json"
UNWIND_SYSROOT = SYSROOTS / UNWIND.profile.flavor / "sysroots.json"
SOURCES = [SRC / n for n in ("run.py", "records.py", "measure.py", "fixtures.h", "objects.c", "guest.c",
                            "bridge.c", "unwind.cpp", "new_delete.cpp")]
SOURCES += [SRC.parents[1] / "isolated.py", SRC.parent / "sysroot_suite.py", LIFECYCLE,
            LIFECYCLE.with_name("tag_access.h"), TYPED_ERROR]


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True, allow_nan=False) + "\n").encode()


def sha(data):
    return hashlib.sha256(data).hexdigest()


def save(path, value):
    with path.open("xb") as out:
        out.write(encoded(value))


def read(path):
    return q.read_json(path, 16 << 20)


def scratch(path):
    path = path.resolve()
    require(any(root in path.parents for root in (ROOT / ".tmp", Path("/work"))),
            "choose a new output under the project's .tmp (mounted as /work in the workload namespace)")
    return path


def source_path(installed):
    if installed.startswith("install/"):
        return POLICY.relative_to(ROOT) / Path(installed).name
    if installed == "share/abi/ros.json":
        return Path("src/abi/contract.json")
    return Path(installed)


def runner_sources():
    return [*SOURCES, *(source_path(p) for p in q.COMMON if p.startswith("install/"))]


def release_plan(commit):
    """Read pins from the operator's Git revision, including the SDK digest used by admit()."""
    require(re.fullmatch("[0-9a-f]{40}", commit), "supply a full SDK commit")
    require(subprocess.check_output(["git", "-C", ROOT, "cat-file", "-t", commit]).strip() == b"commit",
            "the supplied SDK revision must identify a Git commit")
    inputs = {source_path(p) for p in q.COMMON}
    includes = {lang: Path(q.SDK_INPUTS[lang][1]) for lang in DRIVERS}
    paths = [*SOURCES, *inputs, *includes.values(), INDEX, SYSROOT, UNWIND_SYSROOT, VM_TARGET, "src/host-tools/releases.json",
             "src/compilers/cc/distribution/distribution.json",
             *(f"bin/packages/{h}/wrcc/cc-distribution.json" for h in HOSTS if h != "linux-x86_64"),
             *(f"bin/packages/{h}/manifest.json" for h in HOSTS)]
    archive = subprocess.check_output(["git", "-C", ROOT, "archive", commit, "--", *map(str, paths)])
    with tarfile.open(fileobj=io.BytesIO(archive)) as archive:
        files = {p.name: archive.extractfile(p).read() for p in archive if p.isfile()}

    def value(path):
        return json.loads(files[str(path)], object_pairs_hook=unique_object)

    sources = {str(p): sha(files[str(p)]) for p in runner_sources()}
    for p, expected in sources.items():
        require(digest(ROOT / p) == expected, f"qualification source differs from {commit}: {p}")
    vm = value(VM_TARGET)
    vm_release = value("src/host-tools/releases.json")["tools"]["uwvm2-ros"]
    require(vm_release["commit"] == vm["vm_commit"], "the release and VM target revisions differ")
    target, = value(SYSROOT)["targets"]
    require(target["guest_profile"] == PROFILE.to_dict(), "wrong distribution sysroot profile")
    closure = q.canonical(target)
    unwind_target, = value(UNWIND_SYSROOT)["targets"]
    require(unwind_target["guest_profile"] == UNWIND.profile.to_dict(), "wrong explicit-EH sysroot profile")
    common = {p: {"": sha(files[str(source_path(p))])} for p in q.COMMON}
    bindings = {lang: {str(Path(p).relative_to(prefix)): sha(data) for p, data in files.items()
                       if Path(p).is_relative_to(prefix)} for lang, prefix in includes.items()}
    require(all(bindings.values()), "public binding headers are missing")
    hosts = {}
    for host in HOSTS:
        manifest = value(f"bin/packages/{host}/manifest.json")
        require(manifest["host"] == host, "host package identity differs")
        packages = manifest["packages"]
        compiler = packages["clang"]["sha256"]
        inputs = {}
        dist_hashes = set()
        for lang, driver in DRIVERS.items():
            selection = manifest["selections"][lang]
            require("bin/" + driver in selection["artifacts"]["clang"], "frontend is not the packaged compiler")
            distribution, = [p for p, dest in selection["support_map"].items()
                             if dest == "share/toolchains/portable/distribution.json"]
            dist_hashes.add(sha(files[distribution]))
            sdk = dict(common, **{"bin/" + driver: {"": compiler}, str(includes[lang]): bindings[lang]})
            inputs[lang] = dict(compiler=compiler, linker=packages["wasm-ld"]["sha256"],
                                archiver=packages["llvm-ar"]["sha256"], sysroot=closure, sdk=q.canonical(sdk))
        distribution_sha, = dist_hashes
        hosts[host] = dict(inputs=inputs, vm_sha256=vm_release["hosts"][host]["sha256"], distribution_sha256=distribution_sha)
    return dict(format="wros-strict-neighbor-plan-v1", sdk_commit=commit, profile=PROFILE.to_dict(), settings=SETTINGS,
                vm_commit=vm["vm_commit"], vm_tree=vm["vm_tree"], sources=sources, hosts=hosts,
                vm_target_sha256=sha(files[str(VM_TARGET)]), sysroots_sha256=sha(files[str(SYSROOT)]),
                unwind_closure_sha256=q.canonical(unwind_target), index_sha256=sha(files[str(INDEX)]))


def measure(sdk, language, plan):
    # Authenticate the installed policy before importing it in the measuring process.
    for path in q.COMMON:
        if path.startswith("install/"):
            require(digest(sdk / path) == plan["sources"][str(source_path(path))], "installed policy differs: " + path)
    output = subprocess.check_output([sys.executable, "-I", "-B", HERE / "measure.py", sdk, language, ROOT / VM_TARGET])
    evidence = json.loads(output, object_pairs_hook=unique_object)
    check_input(language, evidence, plan)
    return evidence


def check_input(language, result, plan):
    frontend, vm = result["frontend"], result["vm"]
    host = plan["hosts"][frontend["host"]]
    require(frontend["language"] == language and frontend["platform"] == "generic" and frontend["mode"] == "binary"
            and frontend["commit"] == plan["sdk_commit"] and frontend["frontend_sha256"] == host["inputs"][language]["compiler"]
            and result["inputs"] == host["inputs"][language] and result["sysroots_sha256"] == plan["sysroots_sha256"]
            and result["distribution_sha256"] == host["distribution_sha256"]
            and (vm["commit"], vm["tree"], vm["sha256"]) == (plan["vm_commit"], plan["vm_tree"], host["vm_sha256"]),
            "installed " + language + " inputs differ from the approved release plan")


def artifact(out, name):
    return out / name / ("bridge.o" if name == "bridge" else "guest.wasm")


def logfiles():
    files = ["cpp-src/" + name for name in ("guest.cpp", "objects.cpp", "allocation_lifecycle.cpp")]
    for name in BUILDS:
        binary = "bridge.o" if name == "bridge" else "guest.wasm"
        files.extend(f"{name}/{path}" for path in (binary, binary + ".wros-build.json", "compile.out", "compile.err"))
    for name in PROGRAMS:
        files.extend(f"{name}/{engine}.{ext}" for engine in ENGINES for ext in ("out", "err"))
    return files


def workload_target(name):
    return UNWIND if name in ("bridge", "unwind") else TARGET


def check_artifact(out, name, inputs, plan):
    wasm = artifact(out, name)
    r = read(Path(str(wasm) + ".wros-build.json"))
    lang = "c" if name in ("bridge", "c") else "cpp"
    target = workload_target(name)
    closure = plan["unwind_closure_sha256"] if target.eh else inputs[lang]["inputs"]["sysroot"]
    require(r["language"] == lang and r["profile"] == target.profile.to_dict() and r["settings"] == SETTINGS
            and r["artifact_sha256"] == digest(wasm) and r["compiler_sha256"] == inputs[lang]["inputs"]["compiler"]
            and r["sysroot_sha256"] == closure and r["mode"] in ("instrumented", "strict"),
            "compile receipt differs for " + name)
    data = read_bounded(wasm)
    if name == "bridge":
        from artifacts import check_object
        check_object(data, target.profile.to_dict(), compiler_sha256=r["compiler_sha256"], closure_sha256=r["sysroot_sha256"])
        return []
    parsed = list(sections(data))
    require({".debug_info", ".debug_line"} <= {s[2] for s in parsed}, "missing linked debug information: " + name)
    require(any(data[start] == 13 for start, *_ in parsed) == target.eh, "unexpected Wasm tag section: " + name)
    return target.inspect_guest(inspect, data)


def build_commands(out, sdks, source):
    here = source / SRC
    lifecycle = source / LIFECYCLE
    common = [here / "guest.c", here / "objects.c", lifecycle]
    cpp = out / "cpp-src"
    cpp_sources = [cpp / s.with_suffix(".cpp").name for s in common]
    jobs = {"c": common, "cpp": [*cpp_sources, here / "new_delete.cpp"],
            "bridge": ["-c", here / "bridge.c"], "unwind": [here / "unwind.cpp", here / "new_delete.cpp", cpp / "objects.cpp", artifact(out, "bridge")],
            "herbceptions": ["-D", "EXPECT_PTR=64", sdks["cpp"] / "examples/cpp/herbceptions/typed-error.cpp"]}
    commands = {}
    for name, sources in jobs.items():
        lang = "c" if name in ("c", "bridge") else "cpp"
        flags = ["--eh", "-D", "EXPECT_WASM_EH"] if workload_target(name).eh else []
        commands[name] = [sdks[lang] / "bin" / DRIVERS[lang], *flags, "--build-receipt", "-D", "TEST_MTE=1",
                          "-I", here, "-I", lifecycle.parent, "--std", "c17" if lang == "c" else "c++20",
                          *sources, "-o", artifact(out, name)]
    return commands


def run_command(vm, engine, target, imports, wasm):
    command = runtime_args(vm, engine, target, imports, None, wasm)
    return [command[0], "--log-color", "disable", "--wasm-policy-global", "runtime.memtag-backend", "software", *command[1:]]


def build_host(out, sdks, plan, isolation):
    host_sources = {str(p): digest(ROOT / p) for p in runner_sources()}
    require(host_sources == plan["sources"] and digest(ROOT / VM_TARGET) == plan["vm_target_sha256"],
            "workload source or VM target differs from the release plan")
    inputs = {lang: measure(sdk, lang, plan) for lang, sdk in sdks.items()}
    host = inputs["c"]["frontend"]["host"]
    require(inputs["cpp"]["frontend"]["host"] == host, "pair the C and C++ selections from the same host")
    # Compile every common translation unit in the chosen frontend's own dialect.
    # Separate translation units keep the aggregate and escaping object ABI observable at -O3.
    common = [HERE / "guest.c", HERE / "objects.c", ROOT / LIFECYCLE]
    cpp = out / "cpp-src"
    cpp.mkdir()
    for source in common:
        shutil.copyfile(source, cpp / source.with_suffix(".cpp").name)
    example = sdks["cpp"] / "examples/cpp/herbceptions/typed-error.cpp"
    require(digest(example) == plan["sources"][str(TYPED_ERROR)], "installed Herbceptions example differs")
    builds, runs = {}, {}
    for name, command in build_commands(out, sdks, ROOT).items():
        lang = "c" if name in ("c", "bridge") else "cpp"
        directory = out / name
        directory.mkdir()
        builds[name] = capture(command, directory, "compile", 1200)
        require(builds[name].get("returncode") == 0, f"{name} build failed, see {directory}/compile.err")
        imports = check_artifact(out, name, inputs, plan)
        if name == "bridge":
            continue
        runs[name] = {}
        for engine in ENGINES:
            command = run_command(sdks[lang] / "bin/uwvm2-ros", engine, workload_target(name), imports, artifact(out, name))
            runs[name][engine] = capture(command, directory, engine, 600)
            check_execution(out, name, engine, runs[name][engine])
    require(inputs == {lang: measure(sdk, lang, plan) for lang, sdk in sdks.items()}, "installed inputs changed")
    session = dict(host=host, plan_sha256=sha(encoded(plan)), inputs=inputs, builds=builds, runs=runs,
                   source=str(ROOT), work=str(out), isolation=isolation,
                   files={path: digest(out / path) for path in logfiles()})
    save(out / "session.json", session)
    return review(out, plan, exporting=True)


def check_execution(out, name, engine, run):
    argv = run["argv"]
    require(run.get("returncode") == (42 if name == "herbceptions" else 0)
            and "--runtime-" + engine in argv and "--runtime-" + ("int" if engine == "aot" else "aot") not in argv,
            f"{name}/{engine} did not complete with the expected engine and exit")
    require(not re.search(rb"\[crash\]|host_denied_", (out / name / (engine + ".err")).read_bytes()),
            f"{name}/{engine} reported a VM fault or denied operation")
    return observations(name, (out / name / (engine + ".out")).read_bytes())


def review(out, plan, *, exporting=False):
    session_path = out / "session.json"
    session = read(session_path)
    host = session["host"]
    inputs = session["inputs"]
    isolation = session["isolation"]
    require(isolation["parent_and_child_memory_max"] == 64 << 30 and isolation["parent_and_child_swap_max"] == 0
            and isolation["parent_memory_oom_group"] == 0 and isolation["child_memory_oom_group"] == 1
            and isolation["work_filesystem"] not in ("tmpfs", "ramfs")
            and set(isolation["namespaces"]) == {"mnt", "net", "pid", "ipc", "uts", "user"}, "missing offline isolation record")
    require(session["plan_sha256"] == sha(encoded(plan)) and set(inputs) == DRIVERS.keys()
            and set(session["builds"]) == set(BUILDS) and set(session["runs"]) == set(PROGRAMS)
            and session["files"] == {path: digest(out / path) for path in logfiles()}, "incomplete or changed host records")
    for lang in DRIVERS:
        check_input(lang, inputs[lang], plan)
        require(inputs[lang]["frontend"]["host"] == host, "host evidence is mixed")
    original = Path(session["work"])
    sdks = {lang: Path(result["frontend"]["root"]) for lang, result in inputs.items()}
    commands = build_commands(original, sdks, Path(session["source"]))
    for name in BUILDS:
        require(session["builds"][name] == {"returncode": 0, "argv": list(map(str, commands[name]))},
                "compile command or exit differs for " + name)
        imports = check_artifact(out, name, inputs, plan)
        if name in PROGRAMS:
            vm = sdks["c" if name == "c" else "cpp"] / "bin/uwvm2-ros"
            for engine in ENGINES:
                expected = run_command(vm, engine, workload_target(name), imports, artifact(original, name))
                require(session["runs"][name][engine]["argv"] == list(map(str, expected)), "VM command differs")
    for src in (SRC / "guest.c", SRC / "objects.c", LIFECYCLE):
        require(session["files"]["cpp-src/" + src.with_suffix(".cpp").name] == plan["sources"][str(src)],
                "C++ translation unit differs from the approved source")
    observed = {name: {engine: check_execution(out, name, engine, session["runs"][name][engine])
                       for engine in ENGINES} for name in PROGRAMS}
    session_sha = digest(session_path)
    routes = []
    for lang in DRIVERS:
        runs = observed[lang]
        proofs = {key: {engine: runs[engine][key] for engine in ENGINES}
                  for key in ("compiler-stack", "global-layout", "aggregate-pointers", "heap")}
        proofs["language"] = {engine: (runs[engine]["libc"] if lang == "c" else observed["herbceptions"][engine]["typed-error"])
                              for engine in ENGINES}
        for engine in ENGINES:
            applicable = (lang, "herbceptions") if lang == "cpp" else (lang,)
            proofs["vm-" + engine] = {name: session["runs"][name][engine] for name in applicable}
        evidence = {}
        for key, outcomes in proofs.items():
            proof = dict(host=host, language=lang, proof=key, session_sha256=session_sha, outcomes=outcomes)
            path = out / f"{lang}/{key}.json"
            if exporting:
                save(path, proof)
            require(path.read_bytes() == encoded(proof), "proof differs: " + str(path))
            evidence[key] = digest(path)
        row = dict(host=host, language=lang, profile=PROFILE.to_dict(), settings=SETTINGS, inputs=inputs[lang]["inputs"],
                   vm_sha256=plan["hosts"][host]["vm_sha256"], sdk_commit=plan["sdk_commit"], evidence=evidence)
        require(q.complete_release(row), "release admission rejected the candidate")
        routes.append(row)
    return dict(format="wros-strict-neighbor-candidates-v1", host=host, session_sha256=session_sha, routes=routes)


def collect(args):
    plan = release_plan(args.sdk_commit)
    rows = {}
    for directory, approved in args.result:
        out = Path(directory)
        result = out / "candidates.json"
        require(q.HEX.fullmatch(approved) and digest(result) == approved, "host export differs from the reviewed SHA-256")
        expected = review(out, plan)
        require(read(result) == expected and expected["host"] not in rows, "candidate differs or host occurs twice")
        rows[expected["host"]] = expected["routes"]
    require(rows.keys() == set(HOSTS), "ten language/host routes from five completed hosts are required")
    base = subprocess.check_output(["git", "-C", ROOT, "show", f"{args.sdk_commit}:{INDEX}"])
    require(sha(base) == plan["index_sha256"], "base release index changed")
    index = json.loads(base, object_pairs_hook=unique_object)
    require(index["format"] == "wros-memory-neighbor-releases" and index["managed_gap_bytes"] == 64, "bad base release index")
    defaults = index.setdefault("defaults", {})
    known = {q.canonical(r) for r in index["routes"]}
    for lang in DRIVERS:
        defaults[lang] = {}
        for host in HOSTS:
            row, = [r for r in rows[host] if r["language"] == lang]
            pin = q.canonical(row)
            if pin not in known:
                index["routes"].append(row)
                known.add(pin)
            defaults[lang][host] = pin
    return index


def launch_host(args):
    sys.path.insert(0, str(CFAMILY.parent))
    import isolated
    work = scratch(args.work)
    require(ROOT / ".tmp" in work.parents, "place the isolated phase under the checkout's .tmp")
    if not args.scope:
        return isolated.scope([sys.executable, "-I", "-B", __file__, *sys.argv[1:], "--scope"])
    inside = Path("/checkout")
    mounts = [(ROOT / p, inside / p) for p in [*SOURCES, VM_TARGET, POLICY.relative_to(ROOT)]]
    mounts.extend([(args.cc_sdk, "/sdk/c"), (args.cxx_sdk, "/sdk/cpp"), (args.plan, "/plan.json")])
    command = ["/usr/bin/python3", "-I", "-B", inside / SRC / "run.py", "host", "--inside",
               "--cc-sdk", "/sdk/c", "--cxx-sdk", "/sdk/cpp", "--plan", "/plan.json",
               "--plan-sha256", args.plan_sha256, "--work", "/work/evidence"]
    for source, _ in mounts:
        Path(source).resolve(strict=True)
    work.mkdir(mode=0o700, parents=True)
    namespace = argparse.Namespace(network="offline", vm=None, xmake=None, xmake_data=None, rust=None, command=command)
    return isolated.sandbox(namespace, work, readonly=mounts, strict_offline=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_subparsers(dest="action", required=True)
    plan = group.add_parser("plan", help="derive immutable pins from the exact public SDK Git revision")
    host = group.add_parser("host", help="execute both installed frontends on this host in a read-only SDK namespace")
    index = group.add_parser("index", help="verify five independently reviewed host exports and stage the complete index")
    for sub in (plan, index):
        sub.add_argument("--sdk-commit", required=True)
        sub.add_argument("--output", type=Path, required=True)
    host.add_argument("--plan", type=Path, required=True)
    host.add_argument("--plan-sha256", required=True)
    host.add_argument("--cc-sdk", type=Path, required=True)
    host.add_argument("--cxx-sdk", type=Path, required=True)
    host.add_argument("--work", type=Path, required=True)
    host.add_argument("--scope", action="store_true", help=argparse.SUPPRESS)
    host.add_argument("--inside", action="store_true", help="run within an existing strict SDK qualification namespace")
    index.add_argument("--result", action="append", nargs=2, metavar=("HOST_DIRECTORY", "APPROVED_SHA256"), required=True)
    args = parser.parse_args()
    if args.action == "host":
        if not args.inside:
            return launch_host(args)
        sys.path.insert(0, str(CFAMILY.parent))
        from isolated import verify_offline_namespace
        isolation = verify_offline_namespace()
        require(q.HEX.fullmatch(args.plan_sha256) and digest(args.plan) == args.plan_sha256, "release plan SHA-256 differs")
        pins = read(args.plan)
        require(pins["format"] == "wros-strict-neighbor-plan-v1" and pins["profile"] == PROFILE.to_dict()
                and pins["settings"] == SETTINGS, "wrong release plan")
        sdks = {"c": args.cc_sdk.resolve(strict=True), "cpp": args.cxx_sdk.resolve(strict=True)}
        out = scratch(args.work)
        require(all(os.statvfs(s).f_flag & os.ST_RDONLY and not out.is_relative_to(s) for s in sdks.values()),
                "mount both SDKs read-only and choose a separate output directory")
        out.mkdir(mode=0o700, parents=True)
        temp = out / "scratch"
        temp.mkdir()
        for key in ("TMPDIR", "TMP", "TEMP"):
            os.environ[key] = str(temp)
        os.environ["PYTHONDONTWRITEBYTECODE"] = "1"
        data = build_host(out, sdks, pins, isolation)
        path = out / "candidates.json"
    else:
        data = release_plan(args.sdk_commit) if args.action == "plan" else collect(args)
        path = scratch(args.output)
        path.parent.mkdir(parents=True, exist_ok=True)
    save(path, data)
    print(digest(path), path)


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, KeyError, ValueError, subprocess.SubprocessError) as exc:
        raise SystemExit(str(exc))
