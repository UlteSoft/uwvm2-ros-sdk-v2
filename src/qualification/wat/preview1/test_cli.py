"""Check the restricted Preview 1 ABI and mixed memory CLI of an installed WAT SDK."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
P1 = "wasi_snapshot_preview1"


def check(sdk, work):
    assembler = sdk / "bin/wrwat"
    count = 0

    def assemble(wat, *flags, error=None):
        nonlocal count
        count += 1
        source = work / f"guest{count}.wat"
        output = source.with_suffix(".wasm")
        receipt = output.with_suffix(".wasm.wros-wat.json")
        source.write_text(wat)
        if error:
            output.write_bytes(b"previous wasm")
            receipt.write_bytes(b"previous receipt")
        command = [assembler, source, *flags, "--build-receipt", "-o", output]
        result = subprocess.run(command, capture_output=True, text=True, timeout=30)
        if error:
            if result.returncode == 0 or error not in result.stderr:
                raise AssertionError((command, error, result.returncode, result.stderr))
            assert (output.read_bytes(), receipt.read_bytes()) == (b"previous wasm", b"previous receipt")
            return
        if result.returncode:
            raise AssertionError((command, result.stderr))
        return output, json.loads(receipt.read_bytes())

    # An import ABI and validator features do not synthesize memories, tags or opcodes.
    plain = "(module (func (export \"run\")))"
    default, receipt = assemble(plain)
    gated, _ = assemble(plain, "--no-eh", "--no-mte")
    assert default.read_bytes() == gated.read_bytes()
    assert receipt["target"] == "wasm64_adm16" and receipt["address_bits"] == 64
    assert receipt["mte_requested"] and "-threads" in receipt["validation_features"].split(",")
    assert receipt["linear_memory_free"] and not receipt["memories"] and receipt["authored_tag_writes"] == 0
    authored = "(module (tag $failure) (func (export \"fail\") throw $failure))"
    direct, _ = assemble(authored)
    permitted, _ = assemble(authored, "--eh")
    assert direct.read_bytes() == permitted.read_bytes()
    assemble(authored, "--no-eh", error="exceptions proposal not enabled")

    spawn = '(import "wasi" "thread-spawn" (func (param i32) (result i32)))'
    for bits in (32, 64):
        target = ["--target", f"wasm{bits}"]
        suffix = "_wasm64" if bits == 64 else ""
        other_bits = 64 if bits == 32 else 32
        abi = (HERE / "abi.wat.in").read_text().replace("@S@", suffix).replace("@P@", f"i{bits}")
        fields = re.findall(r'\(import "wasi_snapshot_preview1" "([a-z0-9_]+)"', abi)
        selections = [item for field in fields for item in ("--wasip1-import", field)]
        _, receipt = assemble(abi, *target, "--threads", *selections)
        assert len(fields) == 17 and receipt["wasip1_imports"] == sorted(fields)
        assert receipt["address_bits"] == receipt["memories"][0]["memory"]["width"] == bits
        assert receipt["memory64"] == (bits == 64)
        assemble(abi, *target, *selections, error="requires --threads")
        assemble(abi, *target, "--threads", *selections[2:], error=f"{P1}.args_get{suffix}")
        wrong = f'(module (import "{P1}" "args_get{suffix}" (func (param i{other_bits} i{other_bits}) (result i32))))'
        assemble(wrong, *target, "--wasip1-import", "args_get" + suffix, error=f"{P1}.args_get{suffix}")

        owner = f'(import "env" "memory" (memory i{bits} 1 2 shared))'
        entry = '(func (export "wasi_thread_start") (param i32 i32))'
        guest = f"(module {spawn} {owner} {entry})"
        options = [*target, "--threads", "--shared-memory", "env", "memory"]
        _, receipt = assemble(guest, "--memory64", *options)
        assert receipt["thread_spawn"] and receipt["shared_memory"] == ["env", "memory"]
        assert receipt["address_bits"] == bits and receipt["memory64"]
        assemble(f"(module {spawn})", *target, "--threads", error="shared memory owner")
        assemble(guest.replace("param i32)", "param i64)"), *options, error="wasi.thread-spawn")
        assemble(guest.replace("thread-spawn", "thread-spawn_wasm64"), *options, error="wasi.thread-spawn_wasm64")
        assemble(guest.replace(" 1 2 shared", " 1 2"), *options, error="bounded shared memory")
        assemble(guest.replace(f"i{bits} 1 2", f"i{other_bits} 1 2"), *options, "--memory64", error="address width")

    mixed = (HERE / "mixed32.wat").read_text()
    target = ["--target", "wasm32"]
    selected = ["--wasip1-import", "args_sizes_get"]
    mixed_wasm, receipt = assemble(mixed, *target, "--memory64", *selected)
    assert receipt["target"] == "wasm32" and receipt["address_bits"] == 32 and receipt["memory64"]
    assert [m["memory"]["width"] for m in receipt["memories"]] == [32, 64]
    assert receipt["wasip1_imports"] == ["args_sizes_get"]
    reversed_wasm, _ = assemble(mixed, "--memory64", *target, "--wasip1-import=args_sizes_get")
    assert reversed_wasm.read_bytes() == mixed_wasm.read_bytes()
    assemble(mixed, *target, *selected, error="memory64 must be enabled")
    assemble(mixed, "--no-memory64", "--target", "wasm64", error="memory64 must be enabled")
    assemble(mixed, *target, "--memory64", *selected, *selected, error="duplicate WASIp1 selection")
    assemble(mixed, *target, "--memory64", "--wasip1-import", "args_sizes_get_wasm64", error="import ABI")
    assemble((HERE / "wrong-fd-seek64.wat").read_text(), "--target", "wasm64", "--wasip1-import", "fd_seek_wasm64",
             error=f"{P1}.fd_seek_wasm64")
    _, receipt = assemble("(module (memory 1))", "--target", "wasm64", "--no-memory64")
    assert receipt["address_bits"] == 64 and not receipt["memory64"] and receipt["memories"][0]["memory"]["width"] == 32
    _, receipt = assemble("(module)", "--target", "wasm64")
    assert receipt["linear_memory_free"] and receipt["wasip1_imports"] == []
    assemble("(module)", "--core", "mvp", "--memory64", error="MVP requires wasm32")
    assemble("(module)", "--target", "wasm64", "--wasip1-import", "proc_exit", error="import ABI")
    assemble("(module)", *target, *selected, error="is absent")
    for field in ("sock_send", "path_open", "random_get", "*"):
        assemble("(module)", *target, "--wasip1-import", field, error="unsupported WASIp1 field")
    for module in ("wasi_snapshot_preview2", "wasip3", "wasi:cli/environment@0.2.0"):
        assemble(f'(module (import "{module}" "args_sizes_get" (func)))', *target, *selected, error="prohibited")
    assemble("(component)", *target, error="component")
    field = f'(import "{P1}" "args_sizes_get" (func (param i32 i32) (result i32)))'
    assemble(f"(module {field} {field})", *target, *selected, error=f"{P1}.args_sizes_get")
    assemble(f'(module (import "{P1}" "args_sizes_get" (memory 1 2 shared)))', *target, *selected,
             "--threads", "--shared-memory", P1, "args_sizes_get", error=f"{P1}.args_sizes_get")

    peer, _ = assemble('(module (memory (export "primary") 1 2 shared) (func (export "next") (result i32) i32.const 1))',
                       *target, "--threads")
    guest = f'''(module {field}
        (import "uwvm_ros_v2" "abi" (func (result i32)))
        (import "app.pool" "next" (func (result i32)))
        (import "app.pool" "primary" (memory 1 2 shared)))'''
    flags = [*target, *selected, "--ros-operation", "abi", "--threads", "--shared-memory", "app.pool", "primary",
             "--guest-import", "app.pool", peer, "next", "--memory-import", "0", "app.pool", "primary", peer]
    _, receipt = assemble(guest, *flags)
    assert receipt["ros_operations"] == ["abi"] and receipt["wasip1_imports"] == ["args_sizes_get"]
    assert receipt["memory_imports"][0]["sha256"] == receipt["guest_imports"]["app.pool"]["sha256"]
    assemble(f'(module {spawn} (import "app.pool" "primary" (memory 1 2 shared)))', *target, "--threads",
             "--memory-import", "0", "app.pool", "primary", peer, error="shared memory owner")
    assemble(guest.replace("1 2 shared", "1 3 shared"), *flags, error="differs from the selected provider")
    assemble(guest.replace('"next" (func (result i32))', '"next" (func (result i64))'), *flags,
             error="differs from its provider")

    platform = json.loads((sdk / "selection.json").read_bytes())["platform"]
    if platform != "generic":
        example = sdk / "examples" / platform / "wat/main.wat"
        _, receipt = assemble(example.read_text(), "--mte")
        owner, = receipt["memories"]
        memory = owner["memory"]
        assert receipt["target"] == "wasm64_adm16" and receipt["authored_tag_writes"] > 0
        assert (memory["width"], memory["adm_bits"], memory["tagged"]) == (32, 4, True)
    check_xmake_abis(sdk, work)
    print(f"{count} assembler cases and the Xmake build adapter passed")


def check_xmake_abis(sdk, work):
    """Compare the installed Xmake entry point with wrwat, including their defaults."""
    platform = json.loads((sdk / "selection.json").read_bytes())["platform"]
    xmake = sdk / "bin/xmake"
    for arch, override in ((None, None), ("wasm32", None), ("wasm64", None), ("wasm64_adm16", None),
                           ("wasm32_adm31", None), ("wasm64_adm63", None), ("wasm64_adm0", "wasm32_adm0")):
        abi = override or arch or "wasm64_adm16"
        bits = 64 if abi.startswith("wasm64") else 32
        field = "args_sizes_get_wasm64" if bits == 64 else "args_sizes_get"
        project = work / (arch or "default")
        project.mkdir()
        env = dict(os.environ, UWVM_ROS_SDK_ROOT=str(sdk), XMAKE_CONFIGDIR=str(project / ".xmake"))
        src = project / "guest.wat"
        src.write_text(f'(module (import "{P1}" "{field}" (func (param i{bits} i{bits}) (result i32))) (memory 1))')
        profile_abi = f'abi = "{override}", ' if override else ""
        profile = (f'set_wros_profile({{{profile_abi}memory64 = true, mte = false, eh = false}})'
                   if arch else "")
        (project / "xmake.lua").write_text(f'''includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))
target("guest")
    set_kind("binary")
    set_language("wat")
    {profile}
    add_wros_wasip1_imports("{field}")
    add_files("guest.wat")
target_end()
''')
        if arch:
            subprocess.run([xmake, "f", "-a", arch], cwd=project, env=env, check=True, timeout=60)
        build = subprocess.run([xmake, "build", "-j1", "-v"], cwd=project, env=env,
                               check=True, capture_output=True, text=True, timeout=60)
        assert f"--abi {abi} " in build.stdout, build.stdout
        original = project / "direct.wasm"
        target = ["--target", abi] if arch else []
        features = ["--memory64", "--no-mte", "--no-eh"] if arch else []
        subprocess.run([sdk / "bin/wrwat", src, *target, *features,
                        "--wasip1-import", field, "--build-receipt", "-o", original], check=True, timeout=30)
        receipt = json.loads(original.with_suffix(".wasm.wros-wat.json").read_bytes())
        assert (receipt["target"], receipt["address_bits"], receipt["memories"][0]["memory"]["width"]) == (abi, bits, 32)
        output, = (project / "build").rglob("guest.wasm")
        assert output.read_bytes() == original.read_bytes()
    adapter = [sys.executable, "-I", "-B", sdk / "tools/xmake/build_guest.py", "--sdk", sdk, "--language", "wat",
               "--platform", platform, "--core", "3.0", "--memory64", "--no-mte", "--no-eh", "--no-threads"]
    for abi in ("wasm32_adm01", "wasm32_adm32", "wasm64_adm64"):
        configured = subprocess.run([xmake, "f", "-a", abi], cwd=project, env=env, stdout=subprocess.PIPE,
                                    stderr=subprocess.STDOUT, text=True, timeout=60)
        assert configured.returncode and abi in configured.stdout and "not a valid" in configured.stdout
        result = subprocess.run([*adapter, "--abi", abi, "-o", work / "invalid.wasm", HERE / "mixed32.wat"],
                                capture_output=True, text=True, timeout=30)
        assert result.returncode and "expected _admN" in result.stderr


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sdk", type=Path, help="installed SDK with bin/wrwat")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as directory:
        check(args.sdk.resolve(), Path(directory))
