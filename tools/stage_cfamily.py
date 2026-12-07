"""Merge C-family host and guest producer outputs into a sparse, reviewable SDK release."""
import argparse
import hashlib
from io import BytesIO
import json
import os
from pathlib import Path
import re
import runpy
import subprocess
import sys
import tarfile
import tempfile

SDK = Path(__file__).resolve().parents[1]
CC = Path("src/compilers/cc")
sys.path[:0] = [str(SDK / CC), str(SDK / CC / "policy"), str(SDK / "src/compilers/objc/driver")]
from compiler import digest
from guest_profile import RUNTIME_ISA_FLAGS
from portable_cc import (DIRECTORY, PUBLIC_HEADERS, RECEIPT, RESOURCE_ARCHIVE, SYSROOTS, header_entries,
                         libraries, library_entries, library_key, package_directory, target_profile)
from rebuild import build_profiles
import runtime

INSTALLER = runpy.run_path(str(SDK / "install/install.py"))
HOSTS = INSTALLER["HOSTS"]
COMMANDS = {lang: INSTALLER["COMMANDS"][lang] for lang in ("c", "cpp", "objc", "objcpp")}
PROGRAMS = {"clang", "wasm-ld", "llvm-ar"}
OBJC = Path("share/uwros/objc")
SNAPSHOTS = {name: Path("src") / project / "objc/upstream.json"
             for name, project in (("compiler", "compilers"), ("runtime", "runtimes"))}
CATALOG = CC / "distribution/distribution.json"
LFS_RULE = "filter=lfs diff=lfs merge=lfs -text"
NATIVE_CC_ARCHIVE = re.compile(r"bin/packages/linux-(?:x86_64|i686|aarch64|arm|armhf)/wrcc/"
                               r"(?:clang|llvm-ar|wasm-ld)(?:-[0-9a-f]{20})?\.tar\.xz")
PACKED_GUEST = re.compile(r"(?:lib|share/toolchains/portable/sysroots|share/uwros/objc)/"
                          r"wasm(?:32|64)-wasip1(?:-threads)?/core3\.0-(?:eh|noeh)-mte/[^/]+")


def require(ok, message):
    if not ok:
        raise ValueError(str(message))


def sha(data):
    return hashlib.sha256(data).hexdigest()


def git_blob(data):
    return hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()


def json_bytes(value, *, sort=True):
    return (json.dumps(value, indent=2, sort_keys=sort) + "\n").encode()


def read(path):
    return json.loads(path.read_bytes())


def regular(path):
    require(path.resolve(strict=True) == path and path.is_file(), f"expected regular producer file: {path}")
    return path


class Release:
    def __init__(self, repo, base, output):
        self.repo, self.base, self.output = repo, base, output
        roots = [".gitattributes", ".gitignore", CATALOG, "bin/packages", "include/sysroot", "lib", SYSROOTS, OBJC, "share/uwros/cpython"]
        rows = self.git("ls-tree", "-rz", base, "--", *roots)
        self.base_blobs = {}
        for row in filter(None, rows.split(b"\0")):
            info, name = row.split(b"\t", 1)
            mode, kind, oid = info.decode().split()
            require(kind == "blob" and mode in ("100644", "100755"), name)
            self.base_blobs[os.fsdecode(name)] = oid
        self.seen, self.changed, self.retired = {}, {}, {}

    def git(self, *args):
        return subprocess.check_output(["git", "-C", self.repo, "--literal-pathspecs", *args])

    def source(self, commit, path):
        return self.git("cat-file", "blob", f"{commit}:{path}")

    def oid(self, commit, path):
        return self.git("rev-parse", "--verify", f"{commit}:{path}").decode().strip()

    def original(self, path):
        return json.loads(self.source(self.base, path))

    def old_sha(self, path):
        oid = self.base_blobs.get(path)
        if oid is None:
            return None
        data = self.git("cat-file", "blob", oid)
        pointer = INSTALLER["LFS"].fullmatch(data)
        return pointer[1].decode() if pointer else sha(data)

    def put(self, path, data, expected=None):
        path = INSTALLER["safe_path"](str(path))
        actual = sha(data)
        require(expected is None or actual == expected, f"SHA-256 mismatch: {path}")
        if path in self.seen:
            require(self.seen[path] == actual, f"profiles disagree on {path}")
            return
        self.seen[path] = actual
        pointer = f"version https://git-lfs.github.com/spec/v1\noid sha256:{actual}\nsize {len(data)}\n".encode()
        if self.base_blobs.get(path) in (git_blob(data), git_blob(pointer)):
            return
        destination = self.output / "stage" / path
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(data)
        destination.chmod(0o644)
        self.changed[path] = dict(before=self.old_sha(path), after=actual, bytes=len(data), mode="0o644")

    def file(self, path, source, expected):
        self.put(path, regular(source).read_bytes(), expected)

    def retire(self, paths):
        for path in sorted(set(map(str, paths)) - self.seen.keys()):
            require(path in self.base_blobs, f"previous catalog references missing {path}")
            self.retired[path] = self.old_sha(path)


def native_packages(release, args):
    host_records, lfs = {}, set()
    llvm = release.oid(args.compiler_commit, CC / "llvm-project")
    for host in HOSTS:
        arch = host.removeprefix("linux-")
        build, packed = args.host_builds / ("host-" + arch), args.host_packages / arch
        candidate, package = read(build / "candidate.json"), read(packed / "packages.json")
        require(candidate["host"] == package["host"] == arch and package["source"] == candidate["commit"]
                == args.compiler_commit and candidate["source_tree"] == llvm, f"wrong compiler source for {host}")
        require(set(package["packages"]) == PROGRAMS, f"incomplete native packages for {host}")
        records = {}
        for name, item in package["packages"].items():
            relative = Path("bin/packages") / host / "wrcc"
            filename = name + ".tar.xz" if arch == "x86_64" else f"{name}-{item['compressed_sha256'][:20]}.tar.xz"
            archive, elf = regular(packed / filename), regular(build / "out" / name)
            require(item["path"] == str(relative / filename) and item["host"] == host
                    and item["format"] == "tar.xz" and item["member"] == name
                    and item.get("required_hwcap", []) == (["vfp", "vfpv3"] if arch == "armhf" else []),
                    f"incorrect archive metadata for {host}/{name}")
            require(archive.stat().st_size == item["compressed_bytes"] and elf.stat().st_size == item["bytes"]
                    and digest(elf) == candidate["files"][name] == item["sha256"], f"native bytes differ: {host}/{name}")
            # Use the installer's exact USTAR, XZ, mode, length, hash and ELF checks.
            # Cross-host package metadata is checked above without executing the ELF.
            with tempfile.TemporaryDirectory(dir=release.output) as scratch:
                INSTALLER["unpack_native_member"](archive, item, Path(scratch) / name, host)
            # Reuse the current release path only when the archive is byte-identical.
            path = relative / f"{name}-{item['compressed_sha256'][:20]}.tar.xz"
            prior = release.original(relative / "cc.json")["packages"][name]
            if prior["compressed_sha256"] == item["compressed_sha256"]:
                path = Path(prior["path"])
            release.file(path, archive, item["compressed_sha256"])
            records[name] = dict(item, path=str(path))
            lfs.add("/" + str(path) + " " + LFS_RULE)
        host_records[host] = dict(packages=records, producer_sha256=digest(build / "candidate.json"),
                                  packaging_sha256=digest(packed / "packages.json"))
    return host_records, lfs


def expected_profiles():
    options = argparse.Namespace(matrix=True, list_profiles=False, core="3.0", target=None,
                                 mte=None, threads=None, eh=None)
    return {profile.identity: profile for profile in build_profiles(options)}


def verify_resource(compressed, target, loose):
    prefix = target["resource"] + "/include/"
    remaining = {name: want for name, want in target["files"].items() if name not in loose}
    require(remaining and all(name.startswith(prefix) for name in remaining), "unclassified sysroot files")
    with tarfile.open(fileobj=BytesIO(compressed), mode="r|xz") as stream:
        for member in stream:
            require(member.isreg() and member.name in remaining, f"unexpected resource header: {member.name}")
            INSTALLER["safe_path"](member.name)
            with stream.extractfile(member) as source:
                require(hashlib.file_digest(source, "sha256").hexdigest() == remaining.pop(member.name),
                        f"resource header digest differs: {member.name}")
    require(not remaining, "incomplete Clang resource header archive")


def frozen_sources(release, args):
    frozen = read(args.guests / "evidence/frozen-inputs.json")
    compiler, guest = args.compiler_commit, args.guest_commit
    require(frozen["compiler_commit"] == compiler and frozen["sysroot_commit"] == guest and
            frozen["llvm_tree"] == release.oid(guest, CC / "llvm-project"), "guest source freeze differs")
    inputs = [CC / path for path in ("llvm-project", "wasi-libc", "UPSTREAM.json", "build_sysroot.py",
                                      "herbceptions_sysroot.py", "policy/guest_profile.py", "policy/scalar_memory.c")]
    inputs += [Path("src/compilers/objc") / path for path in ("rebuild.py", "driver", "upstream.json")]
    inputs += [Path("src/runtimes/objc") / path for path in ("libobjc2", "robin-map", "bindings", "upstream.json")]
    inputs += [Path("include/u2rosv2/universal") / lang for lang in ("c", "objc")]
    trees = {str(path): release.oid(guest, path) for path in inputs}
    for path, oid in trees.items():
        require(oid == release.oid(release.base, path), f"release source differs from guest producer: {path}")
    return dict(compiler_commit=compiler, compiler_llvm_tree=release.oid(compiler, CC / "llvm-project"),
                guest_commit=guest, guest_git_objects=trees)


def guest_packages(release, args, hosts):
    evidence = args.guests / "evidence"
    sources, tools = read(evidence / "sysroot-inputs.json"), read(evidence / "producer.json")["tools"]
    require(sources["upstreams"] == json.loads(release.source(args.guest_commit, CC / "UPSTREAM.json"))["upstreams"],
            "guest upstream pins differ")
    for name, want in tools.items():
        require(digest(regular(args.guests / "producer/bin" / name)) == want, f"guest producer differs: {name}")
    for name, native in hosts["linux-x86_64"]["packages"].items():
        require(tools[name] == native["sha256"], f"guest {name} differs from the released x86_64 producer")
    require(tools["clang++"] == tools["clang"] and tools["llvm-ranlib"] == tools["llvm-ar"], "guest tool aliases differ")
    profiles = expected_profiles()
    require(len(profiles) == len(sources["profiles"]) == 16
            and {json_bytes(p) for p in sources["profiles"]} == {json_bytes(p.to_dict()) for p in profiles.values()},
            "guest producer matrix differs from the source release")
    work = args.guests / "work"
    require(set(profiles) == {p.name for p in work.iterdir() if p.is_dir()}, "incomplete or extra guest profiles")
    snapshots = {name: sha(release.source(args.guest_commit, path)) for name, path in SNAPSHOTS.items()}
    recipes = {name: sha(release.source(args.guest_commit, CC / name))
               for name in ("build_sysroot.py", "herbceptions_sysroot.py", "policy/guest_profile.py", "policy/scalar_memory.c")}
    entries, records, objc_roots = {}, {}, {str(OBJC / "sources" / (name + ".json")) for name in SNAPSHOTS}
    for identity, profile in sorted(profiles.items()):
        slot = work / identity
        sdk = slot / "packed"
        key = library_key(profile)
        package = libraries(dict(format="wros-native-cc-v4", libraries=read(slot / "package.json")))
        require(set(package) == {key} and package[key].get("public_headers") == str(PUBLIC_HEADERS), slot)
        entry = entries[key] = package[key]
        directory = package_directory(Path(), key)
        receipt = directory / RECEIPT
        archive = directory / RESOURCE_ARCHIVE
        raw_receipt = regular(sdk / receipt).read_bytes()
        compressed = regular(sdk / archive).read_bytes()
        release.put(receipt, raw_receipt, entry["sysroots_sha256"])
        release.put(archive, compressed, entry["archive_sha256"])
        data = json.loads(raw_receipt)
        target, = data["targets"]
        require(target_profile(target) == profile and data["status"] == "built-awaiting-qualification"
                and data["schema"] == "uwvm-memtag-sysroot-build-v1" and data["qualified"] is False
                and target["qualified"] is False and data["producer"] == "herbceptions" and data["herbceptions_runtime"] is True
                and data["sources"] == sources["upstreams"] and data["sources_sha256"] == sources["source"]
                and data["tool_sha256"] == tools and data["compiler_sha256"] == tools["clang"]
                and data["recipes_sha256"] == recipes and data["mte"] is profile.mte
                and target["runtime_isa_flags"] == list(RUNTIME_ISA_FLAGS) and target["feature_flags"] == profile.llvm_feature_flags()
                and target["private_memtag_stack"] is (profile.mte and not profile.threads), f"guest identities differ: {key}")
        build = dict(tools=tools, profile=profile.to_dict(), sources_sha256=sources["source"], recipes=recipes)
        require(sha(json.dumps(build, sort_keys=True).encode()) == data["build_identity"], f"build identity differs: {key}")
        guest_lib = Path("lib") / profile.triple
        archives, headers = library_entries(target), header_entries(target)
        names = {path.name: target["files"][name] for name, path in archives.items()
                 if path.parent == Path(profile.flavor)}
        required = {"crt1.o", "crt1-command.o", "crt1-reactor.o", "libc.a", "libc-printscan-long-double.a",
                    "libc++.a", "libc++abi.a", "libclang_rt.builtins.a", "libherbceptions.a"}
        require(required <= names.keys() and ("libunwind.a" in names) == (profile.exceptions == "eh")
                and ("libsetjmp.a" in names) == (profile.exceptions == "eh")
                and names["libclang_rt.builtins.a"] == target["builtins_sha256"]
                and names["libherbceptions.a"] == target["herbceptions"]["archive_sha256"], f"missing target libraries: {key}")
        alternates = {path.name for path in archives.values() if path.parent == Path(profile.flavor) / "sjlj"}
        require(alternates == (set(names) if profile.mte and profile.exceptions == "eh" else set()),
                f"incomplete managed SjLj multilib: {key}")
        public = {name: guest_lib / path for name, path in archives.items()}
        public.update(headers)
        for name, path in public.items():
            release.file(path, sdk / path, target["files"][name])
        verify_resource(compressed, target, public)
        marker = runtime.receipt_path(Path(), profile)
        objc = regular(slot / "objc.json").read_bytes()
        closure = sha(json.dumps(target, sort_keys=True, separators=(",", ":")).encode())
        producer = dict(compiler_sha256=tools["clang"], closure_sha256=closure,
                        has_sjlj=target.get("wasm_sjlj") == "native-eh-v1")
        runtime_record = runtime.receipt(sdk, profile, producer)
        require(json.loads(objc) == runtime_record and (sdk / marker).read_bytes() == objc, f"GNUstep receipt differs: {key}")
        release.put(marker, objc)
        objc_roots.add(str(marker))
        for path, want in runtime_record["files"].items():
            release.file(path, sdk / path, want)
            if path.startswith("lib/"):
                objc_roots.add(path)
        for name, want in snapshots.items():
            path = OBJC / "sources" / (name + ".json")
            require(runtime_record[name + "_source_sha256"] == want, f"GNUstep {name} source differs: {key}")
            release.file(path, sdk / path, want)
        records[key] = dict(profile=profile.to_dict(), build_identity=data["build_identity"], sysroots_sha256=entry["sysroots_sha256"],
                            objc_runtime_sha256=sha(objc), public_libraries=len(archives),
                            public_headers=len(headers), resource_sha256=entry["archive_sha256"])
    return entries, records, sorted(objc_roots), sources, tools


def retire_previous(release):
    paths = set()
    for key, entry in libraries(release.original(CATALOG)).items():
        directory = package_directory(Path(), key)
        receipt = directory / RECEIPT
        target, = release.original(receipt)["targets"]
        profile = target_profile(target)
        paths.update((receipt, directory / entry["archive"]))
        paths.update(Path("lib") / profile.triple / name for name in library_entries(target).values())
        paths.update(header_entries(target).values())
        marker = runtime.receipt_path(Path(), profile)
        paths.add(marker)
        paths.update(Path(name) for name in release.original(marker)["files"])
    # The previous catalog may already have dropped these paths while an old
    # language still kept them alive. Keep headers and archives used by the new catalog.
    paths.update(p for p in release.base_blobs if PACKED_GUEST.fullmatch(p) or NATIVE_CC_ARCHIVE.fullmatch(p))
    release.retire(paths)


def update_selections(catalog_path, manifest, objc_roots):
    package_inputs = [str(PUBLIC_HEADERS / "c"), str(PUBLIC_HEADERS / "c++"), str(SYSROOTS)]
    for language, command in COMMANDS.items():
        entry = manifest["selections"][language]
        tools = {name: [str(DIRECTORY / "bin" / name)] for name in PROGRAMS}
        tools["clang"].insert(0, "bin/" + command)
        if language != "c":
            tools["clang"].append(str(DIRECTORY / "bin/clang++"))
        require(entry["artifacts"] == tools and entry["support_map"].get(str(catalog_path)) == str(DIRECTORY / "distribution.json"),
                f"unexpected {language} frontend or catalog for {manifest['host']}")
        original_binary = set(entry["binary_support_roots"])
        require(original_binary <= set(entry["support_roots"]), f"invalid {language} support roots")
        new = list(package_inputs)
        if language in ("objc", "objcpp"):
            new += [str(PUBLIC_HEADERS / "objc"), *objc_roots]
        # cc_release_inputs obtains exactly the CRT and C/C++ archives in each receipt.
        entry["support_roots"] = [path for path in entry["support_roots"] if path not in original_binary] + new
        entry["binary_support_roots"] = new


def release_selections(release, manifest):
    removed = [manifest["selections"].pop(lang) for lang in INSTALLER["DEFERRED"] if lang in manifest["selections"]]
    def keys(entries):
        return {key for entry in entries for field in ("artifacts", "host_tools") for key in entry.get(field, {})}
    for key in keys(removed) - keys(manifest["selections"].values()):
        package = manifest["packages"].pop(key, None)
        if package:
            release.retire([package["path"]])
    # A suspended CPython runtime owned these exact release roots. Its sources,
    # build configuration and platform bindings live outside the package tree.
    for entry in removed:
        for prefix in entry.get("binary_support_roots", []):
            if (prefix == "share/uwros/cpython/wasm32-wasip1/producer.json"
                    or prefix in ("lib/wasm32-wasip1/cpython3.14", "bin/packages/wasm32-wasip1/wrpy/core3.0-eh-mte")):
                release.retire(p for p in release.base_blobs if p == prefix or p.startswith(prefix + "/"))
    manifest.pop("packed_abi_dependency", None)


def native_file_rules(original, new_rules, retired, *, ignore=False):
    lines = []
    for line in original.splitlines():
        path = line.removeprefix("!/") if ignore else line.split(" ", 1)[0].removeprefix("/")
        if not NATIVE_CC_ARCHIVE.fullmatch(path) and path not in retired:
            lines.append(line)
    additions = sorted("!" + rule.split(" ", 1)[0] if ignore else rule for rule in new_rules)
    return ("\n".join(lines).rstrip() + "\n" + "\n".join(additions) + "\n").encode()


def assemble(args, temporary):
    release = Release(args.repo, args.base_commit, temporary)
    for revision in (args.base_commit, args.compiler_commit, args.guest_commit):
        require(re.fullmatch(r"[0-9a-f]{40}", revision) and release.git("rev-parse", "--verify", revision + "^{commit}").decode().strip() == revision,
                f"expected a full immutable SDK commit: {revision}")
    require(release.oid(release.base, "install/install.py") == git_blob((SDK / "install/install.py").read_bytes()),
            "the staged release must use the same installer as its base commit")
    provenance = frozen_sources(release, args)
    hosts, rules = native_packages(release, args)
    entries, profiles, objc_roots, sources, tools = guest_packages(release, args, hosts)
    retire_previous(release)
    for host, host_record in hosts.items():
        prefix = Path("bin/packages") / host
        catalog_path = CATALOG if host == "linux-x86_64" else prefix / "wrcc/cc-distribution.json"
        catalog, manifest, package = (release.original(path) for path in (catalog_path, prefix / "manifest.json", prefix / "wrcc/cc.json"))
        require(catalog["host"] == manifest["host"] == package["host"] == host and set(package["packages"]) == PROGRAMS, host)
        require(all(manifest["packages"][key] == item for key, item in package["packages"].items()), f"host catalogs disagree: {host}")
        require(catalog["llvm_revision"] == sources["upstreams"]["llvm"]["commit"]
                and catalog["herbceptions_revision"] == sources["upstreams"]["herbceptions"]["commit"], host)
        catalog["libraries"], package["packages"] = entries, host_record["packages"]
        catalog["programs"] = {name: item["sha256"] for name, item in package["packages"].items()}
        catalog["programs"]["clang++"] = catalog["programs"]["clang"]
        catalog["sysroot_producer_sha256"] = tools["clang"]
        catalog["sdk_producers"] = provenance
        manifest["packages"].update(package["packages"])
        update_selections(catalog_path, manifest, objc_roots)
        release_selections(release, manifest)
        release.put(catalog_path, json_bytes(catalog))
        release.put(prefix / "wrcc/cc.json", json_bytes(package))
        release.put(prefix / "manifest.json", json_bytes(manifest, sort=False))
    for filename in (".gitattributes", ".gitignore"):
        original = release.source(release.base, filename).decode()
        release.put(filename, native_file_rules(original, rules, release.retired, ignore=filename == ".gitignore"))
    record = dict(schema=1, base_commit=release.base, producers=provenance, sources_sha256=sources["source"], tools=tools,
                  hosts=hosts, profiles=profiles,
                  stage_files=release.changed, retire=release.retired)
    (temporary / "release.json").write_bytes(json_bytes(record))
    (temporary / "SHA256SUMS").write_text("".join(item["after"] + "  " + path + "\n" for path, item in sorted(release.changed.items())))
    (temporary / "release.paths0").write_bytes(b"".join(os.fsencode(path) + b"\0" for path in sorted(release.changed.keys() | release.retired.keys())))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=SDK, help="SDK Git repository with the immutable source and base objects")
    parser.add_argument("--base-commit", required=True, help="release parent containing the selected installer and sources")
    parser.add_argument("--compiler-commit", required=True, help="SDK commit used to build the five native toolchains")
    parser.add_argument("--guest-commit", required=True, help="SDK source commit for the WASI and GNUstep producers")
    parser.add_argument("--host-builds", type=Path, required=True, help="parent of host-ARCH/{candidate.json,out}")
    parser.add_argument("--host-packages", type=Path, required=True, help="parent of ARCH/{packages.json,*.tar.xz}")
    parser.add_argument("--guests", type=Path, required=True, help="producer directory with evidence/, producer/bin/ and work/PROFILE/")
    parser.add_argument("--output", type=Path, required=True, help="new directory for stage/, release.json, SHA256SUMS and release.paths0")
    args = parser.parse_args()
    for key in ("repo", "host_builds", "host_packages", "guests"):
        setattr(args, key, getattr(args, key).resolve(strict=True))
    dest = args.output.absolute()
    require(not dest.exists() and not dest.is_symlink(), f"output already exists: {dest}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=".cfamily-", dir=dest.parent) as tmp:
        result = Path(tmp) / "release"
        result.mkdir()
        assemble(args, result)
        result.rename(dest)
    print(dest / "release.json")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, tarfile.TarError, subprocess.CalledProcessError) as error:
        sys.exit("C-family staging failed: " + str(error))
