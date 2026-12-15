"""Pack or restore previously reviewed SDK compiler and deployment selections.

The index digest must come from an independent review. No executable from
the pack is run. The native compiler stays on its build host.
"""
import argparse
import csv
import json
from pathlib import Path
import re
import shutil
import tempfile

from install import HOSTS, current_host, digest, elf_host, safe_path


def require(condition, message):
    if not condition:
        raise ValueError(message)


def blob(directory, key):
    require(isinstance(key, str) and re.fullmatch("[0-9a-f]{64}", key), "invalid SHA-256")
    return directory / "objects" / key[:2] / key


def regular(path, key):
    require(path.is_file() and not path.is_symlink() and digest(path) == key, f"invalid object {key}")
    return path


def store(directory, source, key):
    dst = blob(directory, key)
    if not dst.exists():
        require(source.is_file() and not source.is_symlink(), f"missing regular file {source}")
        dst.parent.mkdir(exist_ok=True, parents=True)
        shutil.copyfile(source, dst)
        regular(dst, key).chmod(0o444)
    return dst


def identity(component, record):
    host, language, platform, key = component
    require(host in HOSTS and record.get("schema") == 1 and record.get("host") == host and
            record.get("language") == language and record.get("mode") == "binary" and
            record.get("platform") == platform and record.get("files"), f"selection mismatch {key}")
    if language == "vm":
        runtime = record["runtime_sha256"]
        require(record["files"]["bin/uwvm2-ros"]["sha256"] == runtime, "VM selection mismatch")
        return Path("deployment", host + "-" + runtime)
    return Path(platform, language, "binary")


def components(item):
    platform, lang, build, target = (item[k] for k in ("platform", "language", "build_host", "deployment_host"))
    require(build in HOSTS and target in HOSTS and lang != "vm" and
            all(re.fullmatch("[a-z0-9_-]+", x) for x in (platform, lang)), "invalid selection name")
    if item.get("c"):
        yield (build, "c", platform, item["c"])
    yield (build, lang, platform, item["compiler"])
    yield (target, "vm", None, item["vm"])


def assemble(args, stage):
    items, sources = [], {}
    with args.matrix.open(newline="") as f:
        for row in csv.DictReader(f):
            host = row["deployment_host"]
            runtime = row["vm_sha256"]
            blob(stage, runtime)
            require(host in HOSTS and row["build_host"] == current_host(), "incorrect build or target host")
            vm = args.root / "deployment" / (host + "-" + runtime)
            item = dict(platform=row["platform"], language=row["language"], build_host=row["build_host"],
                        deployment_host=host, compiler=row["compiler_selection_sha256"],
                        c=row["c_compiler_selection_sha256"], vm=digest(vm / "selection.json"))
            for component in components(item):
                _, language, platform, key = component
                origin = vm if platform is None else args.root / platform / language / "binary"
                require(sources.setdefault(component, origin) == origin, "inconsistent selection location")
            items.append(item)
    seen = set()
    commits = set()
    for component, origin in sources.items():
        key = component[-1]
        receipt = store(stage, origin / "selection.json", key)
        record = json.loads(receipt.read_bytes())
        require(identity(component, record) == origin.relative_to(args.root), "inconsistent layout")
        commits.add(record["commit"])
        for path, entry in record["files"].items():
            checksum = entry["sha256"]
            if checksum not in seen:
                store(stage, origin / safe_path(path), checksum)
                seen.add(checksum)
    require(len(commits) == 1, "mixed SDK versions")
    index = dict(schema=1, commit=commits.pop(), selections=items)
    validate_index(index)
    filename = stage / "index.json"
    filename.write_text(json.dumps(index, indent=2) + "\n")
    return dict(index_sha256=digest(filename), pairs=len(items), selections=len(sources), objects=len(seen))


def validate_index(index):
    keys = set()
    require(index.get("schema") == 1 and index.get("selections"), "unknown or empty prebuilt index")
    for item in index["selections"]:
        key = tuple(item[k] for k in ("platform", "language", "build_host", "deployment_host"))
        require(key not in keys, f"duplicate selection {key}")
        keys.add(key)
        for component in components(item):
            blob(Path("."), component[-1])


def restore(args, stage):
    index = json.loads(regular(args.pack / "index.json", args.sha256).read_bytes())
    validate_index(index)
    items = index["selections"]
    if stage is not None:
        items = [i for i in items if i["platform"] == args.platform and i["language"] == args.language
                 and i["deployment_host"] == args.deployment_host]
        require(len(items) == 1, "no unique matching prebuilt selection")
        require(args.runtime_only or current_host() == items[0]["build_host"],
                "install the compiler on its native build host or use --runtime-only")
    checked = {}
    selected = {}
    for item in items:
        for component in components(item):
            if component in selected or (stage is not None and args.runtime_only and component[1] != "vm"):
                continue
            key = component[-1]
            receipt = regular(blob(args.pack, key), key)
            record = json.loads(receipt.read_bytes())
            require(record["commit"] == index["commit"], "SDK revision mismatch")
            relative = identity(component, record)
            require(relative not in selected.values(), "conflicting prebuilt selections")
            selected[component] = relative
            for name, meta in record["files"].items():
                checksum = meta["sha256"]
                require(meta["mode"] in (0o644, 0o664, 0o755, 0o775) and name != "selection.json",
                        f"unsupported file mode or name {name}")
                if checksum not in checked:
                    source = regular(blob(args.pack, checksum), checksum)
                    checked[checksum] = source.stat().st_size
                require(checked[checksum] == meta["bytes"], f"wrong size for {name}")
                if stage is not None:
                    dest = stage / relative / safe_path(name)
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(blob(args.pack, checksum), dest)
                    regular(dest, checksum).chmod(meta["mode"])
            if component[1] == "vm":
                vm = blob(args.pack, record["runtime_sha256"]) if stage is None else stage / relative / "bin/uwvm2-ros"
                require(elf_host(vm) == component[0], "deployment VM ABI mismatch")
            if stage is not None:
                copied = stage / relative / "selection.json"
                shutil.copyfile(receipt, copied)
                regular(copied, key)
    report = dict(commit=index["commit"], pairs=len(items), selections=len(selected), objects=len(checked))
    if stage is not None:
        report.update(build_host=items[0]["build_host"], deployment_host=args.deployment_host,
                      directories=[str(args.output / rel) for rel in selected.values()])
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    create = commands.add_parser("pack", help="collect reviewed dual-host installer selections")
    create.add_argument("root", type=Path, help="directory containing platform and deployment selections")
    create.add_argument("--matrix", type=Path, required=True)
    install = commands.add_parser("install", help="restore a compiler and a separate deployment VM")
    install.add_argument("--platform", required=True)
    install.add_argument("--language", required=True)
    install.add_argument("--deployment-host", required=True, choices=HOSTS)
    install.add_argument("--runtime-only", action="store_true", help="extract only the target VM kit")
    for sub in (create, install):
        sub.add_argument("--output", required=True, type=Path, help="new directory on disk")
    for sub in (commands.add_parser("verify"), install):
        sub.add_argument("pack", type=Path)
        sub.add_argument("--sha256", required=True, help="trusted SHA-256 of index.json")
    args = parser.parse_args()
    if args.action == "verify":
        result = restore(args, None)
    else:
        require(not args.output.exists() and not args.output.is_symlink(), "choose a new output directory")
        with tempfile.TemporaryDirectory(dir=args.output.parent) as work:
            stage = Path(work) / "staged"
            stage.mkdir(mode=0o700)
            result = assemble(args, stage) if args.action == "pack" else restore(args, stage)
            stage.rename(args.output)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
