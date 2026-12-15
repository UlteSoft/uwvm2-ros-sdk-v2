"""Validate local source selections without downloading or executing host packages.

The optional materialization pass installs into a temporary directory under
--work and verifies a second install. This validates the local source tree,
not a vendor toolchain, published archive, or a guest running on hardware.
"""
import argparse
from functools import lru_cache
import hashlib
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile
from types import SimpleNamespace
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "install"))
import install as sdk


class Checkout:
    commit = "local-sources"

    @lru_cache(None)
    def contains(self, name):
        return (ROOT / sdk.safe_path(name)).exists()

    @lru_cache(None)
    def _root(self, name):
        path = ROOT / sdk.safe_path(name)
        paths = [path] if path.is_file() else path.rglob("*")
        entries = {}
        for entry in paths:
            if "__pycache__" in entry.parts or not entry.is_file():
                continue
            if entry.is_symlink():
                raise ValueError(f"unexpected symlink {entry}")
            key = sdk.safe_path(entry.relative_to(ROOT).as_posix())
            entries[key] = (None, 0o755 if os.access(entry, os.X_OK) else 0o644)
        return entries

    def files(self, roots, *, required=True):
        files = {}
        for root in roots:
            found = self._root(root)
            if required and not found:
                raise FileNotFoundError(root)
            files.update(found)
        return files

    def materialize(self, files, destinations, cache):
        for name, (_, mode) in files.items():
            target = destinations[name]
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / name, target)
            target.chmod(mode)


def qualify(tree, host, prefix):
    with patch.object(sdk, "host_info", return_value=dict(abi=host, at_hwcap=0, features=[])):
        for platform in sdk.PLATFORMS:
            for lang in sorted(sdk.BINDING_LANGUAGES):
                args = SimpleNamespace(platform=platform, language=lang, action="install", mode="bindings",
                                       no_mte=False, bootstrap=None, rust_bin=None, prebuilt_only=False,
                                       jobs=None, prefix=prefix)
                if platform == "robot_state" and lang not in sdk.STATE_BINDINGS:
                    try:
                        sdk.selection(args)
                    except ValueError:
                        yield dict(host=host, platform=platform, language=lang, status="unsupported")
                        continue
                    raise AssertionError("missing bindings must be reported")
                selected, mode = sdk.selection(args)
                if (selected, mode) != (lang, "bindings"):
                    raise AssertionError("selection changed the requested language or mode")
                files, *dependencies = sdk.package_plan(tree, platform, lang, mode)
                if not files or any(dependencies):
                    raise AssertionError("unexpected native package or empty selection")
                if platform == "robot_state":
                    for key in ("commission.py", "alarms.py", "projection.h", "projection.c", "projection_profiles.h",
                                "session.c", "session.h", "guest.h", "memory.h"):
                        if "platform/robot_state/" + key not in files:
                            raise AssertionError("incomplete robot_state sources")
                    if set(sdk.STATE_GUEST_FILES) != set(sdk.STATE_BRIDGES):
                        raise AssertionError("incomplete guest bridge inventory")
                    required = {lang} if lang in sdk.STATE_BRIDGES else set()
                    if lang in ("typescript", "kotlin"):
                        required.add({"typescript": "js", "kotlin": "java"}[lang])
                    for directory in required:
                        if not any(p.startswith(f"{sdk.INCLUDE}/platform/robot_state/{directory}/") for p in files):
                            raise AssertionError("missing guest binding " + directory)
                        for name in sdk.STATE_GUEST_FILES[directory]:
                            if f"{sdk.INCLUDE}/platform/robot_state/{directory}/{name}" not in files:
                                raise AssertionError("missing guest component " + directory + "/" + name)
                else:
                    directory = "c++" if lang == "cpp" else lang
                    for base in ["universal"] + ([] if platform == "generic" else ["platform/" + platform]):
                        if not any(p.startswith(f"{sdk.INCLUDE}/{base}/{directory}/") for p in files):
                            raise AssertionError(f"missing {base} {directory}")
                row = dict(host=host, platform=platform, language=lang, status="planned", count=len(files))
                if prefix is not None:
                    result = sdk.install(tree, args)
                    if result != sdk.install(tree, args):
                        raise AssertionError("repeated install changed its result")
                    directory = Path(result["directory"])
                    receipt = json.loads((directory / "selection.json").read_bytes())
                    if receipt["host"] != host or receipt["files"].keys() != files.keys():
                        raise AssertionError("installed files differ from plan")
                    digest = hashlib.sha256(json.dumps(receipt["files"], sort_keys=True).encode()).hexdigest()
                    row.update(status="installed", sha256=digest)
                    # Remove only the local fixture created under the private test directory.
                    directory.relative_to(prefix)
                    shutil.rmtree(directory)
                yield row


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", choices=sdk.HOSTS)
    parser.add_argument("--work", type=Path, help="existing test directory for the materialization pass")
    options = parser.parse_args()
    checkout = Checkout()
    hosts = [options.host] if options.host else sdk.HOSTS
    for abi in hosts:
        if options.work:
            with tempfile.TemporaryDirectory(prefix="binding-test-", dir=options.work) as work:
                for item in qualify(checkout, abi, Path(work)):
                    print(json.dumps(item), flush=True)
        else:
            for item in qualify(checkout, abi, None):
                print(json.dumps(item), flush=True)
