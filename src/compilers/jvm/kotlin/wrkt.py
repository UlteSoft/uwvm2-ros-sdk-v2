#!/usr/bin/env python3
"""Compile Kotlin/JVM sources to a Core WebAssembly command using WROS TeaVM."""

import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile


SDK = Path(__file__).resolve().parents[1]
JVM_NAME = re.compile(r"[A-Za-z_$][A-Za-z0-9_$]*(?:\.[A-Za-z_$][A-Za-z0-9_$]*)*")


def classpath(entries):
    if any(os.pathsep in str(path) for path in entries):
        raise ValueError("a class path entry contains the host path separator")
    return os.pathsep.join(map(str, entries))


def guest_options(args):
    options = ["--target", args.target, "-O" + args.O]
    for name in ("eh", "mte", "memory64", "threads"):
        state = getattr(args, name)
        if state is not None:
            options.append(("--" if state else "--no-") + name)
    if args.debug:
        options.append("-g")
    if args.platform:
        options.extend(("--platform", args.platform))
    return options


def host_vm_options(java, temporary):
    """Select HotSpot ergonomics for the installed JDK, including multilib hosts."""
    options = ["-XX:-UsePerfData", "-Djava.io.tmpdir=" + temporary]
    with java.open("rb") as executable:
        header = executable.read(20)
    # Both Debian armel and armhf JDK launchers are little-endian ELF32 EM_ARM.
    # Match wrjava's host JVM policy for the Kotlin compiler and JDK tools.
    if header.startswith(b"\x7fELF\x01\x01") and header[18:20] == b"\x28\x00":
        options.append("-XX:MaxRAM=1g")
    return options


def compile_guest(args):
    sdk = args.sdk.resolve(strict=True)
    kotlin = args.kotlin.resolve(strict=True) if args.kotlin else sdk / "share/toolchains/kotlin"
    java_sdk = sdk if (sdk / "bin/wrjava").is_file() else sdk.parents[1] / "java/binary"
    if java_sdk != sdk:
        selection = json.loads((sdk / "selection.json").read_bytes())
        java = json.loads((java_sdk / "selection.json").read_bytes())
        if (java["language"] != "java" or java["mode"] != "binary"
                or any(selection[key] != java[key] for key in ("commit", "platform", "host"))):
            raise ValueError("the installed Java SDK does not match the Kotlin selection")
    jdk = java_sdk / "share/toolchains/jdk/bin/java"
    javap = jdk.with_name("javap")
    wrjava = java_sdk / "bin/wrjava"
    compiler = kotlin / "lib/kotlin-compiler.jar"
    stdlib = kotlin / "lib/kotlin-stdlib.jar"
    if not all(path.is_file() for path in (jdk, javap, wrjava, compiler, stdlib)):
        raise ValueError("the selected SDK is missing its Java or Kotlin compiler")

    teavm = java_sdk / "share/toolchains/teavm"
    selected = (teavm / "platform").read_text().strip()
    if args.platform and args.platform != selected:
        raise ValueError("the requested platform differs from the installed platform")
    if not JVM_NAME.fullmatch(args.main_class):
        raise ValueError("--main-class must name the JVM class containing main")
    sources = [path.resolve(strict=True) for path in args.sources]
    if any(path.suffix != ".kt" or not path.is_file() for path in sources):
        raise ValueError("expected Kotlin .kt source files")
    user_libs = [path.resolve(strict=True) for path in args.class_path]
    if any(not path.is_dir() and (not path.is_file() or path.suffix != ".jar") for path in user_libs):
        raise ValueError("expected JAR files or class directories")
    output = args.output.resolve()
    if output.suffix != ".wasm":
        raise ValueError("the output filename must end in .wasm")
    output.parent.mkdir(parents=True, exist_ok=True)

    with tempfile.TemporaryDirectory(prefix=".wrkt-", dir=output.parent) as temporary:
        work = Path(temporary)
        env = dict(os.environ, TMPDIR=temporary)
        vm_options = host_vm_options(jdk, temporary)
        java = [jdk, *vm_options]
        classes = work / "kotlin"
        api = work / "api"
        api.mkdir()
        api_root = java_sdk / "include/u2rosv2"
        bindings = sorted((api_root / "universal/java/src").rglob("*.java"))
        kt_bindings = sorted((sdk / "include/u2rosv2/universal/kotlin/src").rglob("*.kt"))
        if selected != "generic":
            bindings.extend(sorted((api_root / "platform" / selected / "java/src").rglob("*.java")))
            kt_bindings.extend(sorted((sdk / "include/u2rosv2/platform" / selected / "kotlin/src").rglob("*.kt")))
        java_api = [teavm / "jars" / name for name in (teavm / "jars.list").read_text().splitlines()]
        if bindings:
            subprocess.run([*java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-proc:none", "-encoding", "UTF-8", "-cp", classpath(java_api),
                            "-d", api, *bindings], env=env, check=True)
        subprocess.run([*java, "-cp", str(kotlin / "lib/*"), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler",
                        "-kotlin-home", kotlin, "-jvm-target", "1.8", "-no-stdlib", "-no-reflect",
                        "-classpath", classpath([api, stdlib, *java_api, *user_libs]), "-d", classes, *kt_bindings, *sources],
                       env=env, check=True)

        entry = classes.joinpath(*args.main_class.split(".")).with_suffix(".class")
        if not entry.is_file():
            raise ValueError("Kotlin did not generate " + args.main_class)
        # TeaVM's Java driver compiles SDK bindings and owns all guest link options.
        # The private launcher connects that entry to Kotlin's generated JVM main.
        package, separator, _ = args.main_class.rpartition(".")
        bridge = work / "WrosKotlinEntry.java"
        prefix = f"package {package};\n" if separator else ""
        methods = subprocess.run([javap, *("-J" + option for option in vm_options),
                                  "-classpath", classes, args.main_class],
                                 env=env, check=True, capture_output=True, text=True).stdout
        no_argument_main = re.search(r"^  public static (?:final )?void main\(\);$", methods, re.MULTILINE)
        call = f"{args.main_class}.main()" if no_argument_main else f"{args.main_class}.main(args)"
        bridge.write_text(prefix + "public final class WrosKotlinEntry {\n"
                          + "  public static void main(String[] args) {\n"
                          + f"    {call};\n"
                          + "  }\n}\n", encoding="utf-8")
        launch = (package + "." if separator else "") + bridge.stem
        class_options = [item for path in (classes, stdlib, *user_libs) for item in ("--class-path", path)]
        subprocess.run([wrjava, *guest_options(args), *class_options, "--main-class", launch,
                        "-o", output, bridge], env=env, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, default=SDK, help="installed WROS SDK")
    parser.add_argument("--kotlin", type=Path, help="root of the installed Kotlin compiler")
    parser.add_argument("--main-class", required=True)
    parser.add_argument("--class-path", action="append", type=Path, default=[])
    parser.add_argument("--platform")
    parser.add_argument("--target", default="wasm64_adm16")
    for name in ("eh", "mte", "memory64", "threads"):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("-O", choices=tuple("0123sz"), default="2")
    parser.add_argument("-g", action="store_true", dest="debug")
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("sources", type=Path, nargs="+")
    try:
        compile_guest(parser.parse_args())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrkt: {error}\n")


if __name__ == "__main__":
    main()
