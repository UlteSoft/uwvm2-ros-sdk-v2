"""Package the complete Tcl WASIp1 release from frozen, verified producer receipts."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import re
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "compilers/cc/policy")]
import bundle
from build_runtime import recipe_sources, sha256, thread_libc_sources, verify_sources
from guest_profile import CFAMILY_TARGETS, Profile
from imports import inspect


def collect(receipts):
    release = verify_sources()
    inputs = recipe_sources()
    libc_inputs = thread_libc_sources()
    wanted = {p.identity for target, mte in (("wasm32", False), ("wasm64", False),
                                             ("wasm64_adm16", False), ("wasm64_adm16", True))
              for threads in (False, True) for eh in ("eh", "noeh")
              for p in [Profile.for_target(target, threads=threads, mte=mte, exceptions=eh)]}
    archives = {target: {} for target in CFAMILY_TARGETS}
    interpreter_compiler = unwind_tool = None
    library_digests = {}
    for receipt_path in receipts:
        receipt = json.loads(receipt_path.read_bytes())
        profile = Profile.from_receipt(receipt["profile"])
        if (profile.identity not in wanted or receipt.get("upstream") != release["commit"]
                or receipt.get("recipe_sources") != inputs):
            raise ValueError(f"duplicate, unknown or stale Tcl build in {receipt_path}")
        wanted.remove(profile.identity)
        compiler = receipt["compiler_sha256"]
        if not all(re.fullmatch("[a-f0-9]{64}", receipt[key]) for key in (
                "compiler_sha256", "closure_sha256", "stdlib_sha256", "sha256")):
            raise ValueError(f"incomplete Tcl producer identity in {receipt_path}")
        if interpreter_compiler and compiler != interpreter_compiler:
            raise ValueError("release mixes different Tcl compiler builds")
        interpreter_compiler = compiler
        tool = receipt["thread_lowering_sha256"]
        if profile.threads and profile.exceptions == "noeh":
            if receipt.get("thread_libc_sources") != libc_inputs:
                raise ValueError(f"Tcl private wasi-libc source differs from the release checkout: {receipt_path}")
            if (not isinstance(tool, str) or not re.fullmatch("[a-f0-9]{64}", tool) or (unwind_tool and tool != unwind_tool)
                    or not re.fullmatch("[a-f0-9]{64}", receipt["thread_libc_sha256"] or "")):
                raise ValueError("inconsistent Tcl thread-exit lowering tool")
            unwind_tool = tool
        elif tool is not None or receipt["thread_libc_sha256"] is not None or receipt.get("thread_libc_sources") is not None:
            raise ValueError("unexpected Tcl thread-exit lowering")
        image = receipt_path.parent / "tclsh.wasm"
        data = image.read_bytes()
        if sha256(image) != receipt["sha256"] or len(data) != receipt["bytes"]:
            raise ValueError(f"Tcl interpreter differs from its producer receipt: {image}")
        layouts, exports = [], {}
        imports = inspect(data, memory_layouts=layouts, defined_function_exports=exports)
        if (layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or "_start" not in exports
                or receipt["imports"] != imports
                or any(item["module"] == "wasi" and item["name"] == "thread-spawn" for item in imports) != profile.threads):
            raise ValueError(f"inconsistent Tcl guest features or imports: {image}")
        if bundle.embed(data, receipt["template_bytes"], bundle.file_table({})) != data:
            raise ValueError(f"unexpected populated Tcl project in {image}")
        for start, _, _, body in bundle.sections(data):
            if data[start] == 11:
                payload = body.data[-receipt["template_bytes"]:]
                _, _, size, _ = bundle.HEADER.unpack_from(payload)
                library = hashlib.sha256(payload[bundle.HEADER.size:bundle.HEADER.size + size]).hexdigest()
                if library != receipt["stdlib_sha256"] or library_digests.setdefault(profile.threads, library) != library:
                    raise ValueError(f"inconsistent bundled Tcl library in {image}")
        name = f"shared/{profile.triple}/{profile.flavor}/tclsh.wasm"
        record = {key: receipt[key] for key in ("sha256", "bytes", "compiler_sha256", "closure_sha256",
                                                  "profile", "template_bytes", "stdlib_sha256", "thread_lowering_sha256",
                                                  "thread_libc_sha256")}
        archives[profile.target][name] = image, record
    if wanted:
        raise ValueError("missing Tcl release profiles: " + ", ".join(sorted(wanted)))
    return release["version"], archives, libc_inputs


def package(output, version, archives, libc_inputs):
    for target, members in archives.items():
        width, adm_bits = CFAMILY_TARGETS[target]
        directory = output / f"{target}-wasip1/wrtcl"
        directory.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=directory, prefix=".wrtcl-") as scratch:
            pending = Path(scratch) / "images.tar.xz"
            with tarfile.open(pending, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as archive:
                for name, (source, record) in sorted(members.items()):
                    data = source.read_bytes()
                    if hashlib.sha256(data).hexdigest() != record["sha256"]:
                        raise ValueError(f"Tcl interpreter changed during packaging: {source}")
                    item = tarfile.TarInfo(name)
                    item.size, item.mode, item.mtime = len(data), 0o644, 0
                    archive.addfile(item, io.BytesIO(data))
            digest = sha256(pending)
            filename = f"wrtcl-{version}-{digest[:20]}.tar.xz"
            manifest = dict(schema=2, adm_bits=adm_bits, language="tcl", version=version, width=width, archive=filename,
                            bytes=pending.stat().st_size, sha256=digest, source_index_sha256=sha256(HERE / "upstream.sha256"),
                            thread_source_index_sha256=sha256(HERE / "thread.sha256"),
                            thread_libc_sources=libc_inputs,
                            members={name: record for name, (_, record) in members.items()})
            index = Path(scratch) / "release.json"
            index.write_text(json.dumps(manifest, sort_keys=True, indent=2) + "\n")
            os.replace(pending, directory / filename)
            os.replace(index, directory / "release.json")
            print(f"{target}: {len(members)} Tcl interpreters in {filename}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="destination bin/packages directory")
    parser.add_argument("receipts", type=Path, nargs="+", help="receipts beside the tclsh.wasm images")
    args = parser.parse_args()
    package(args.output, *collect(args.receipts))
