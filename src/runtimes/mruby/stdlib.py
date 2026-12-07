"""Produce the interpreter's portable core library with upstream mrbc."""
import os
from pathlib import Path
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
GEMS = ("mruby-array-ext", "mruby-hash-ext", "mruby-string-ext", "mruby-numeric-ext",
        "mruby-fiber", "mruby-enumerator", "mruby-enum-ext", "mruby-sprintf")


def library(work, jobs):
    source = work / "mruby"
    shutil.copytree(HERE / "upstream", source)
    # The tagged release ships its generated lexer and parser. Git checkouts
    # do not retain timestamps, so make their build order explicit for rake.
    grammar = source / "mrbgems/mruby-compiler/core"
    for second, name in enumerate(("keywords", "parse.y", "lex.def", "y.tab.c"), start=1):
        os.utime(grammar / name, (second, second))
    env = dict(os.environ, LC_ALL="C", TZ="UTC", SOURCE_DATE_EPOCH="0",
               MRUBY_CONFIG=str(source / "build_config/mrbc.rb"),
               MRUBY_BUILD_DIR=str(work / "build"))
    subprocess.run(["rake", "-j", str(jobs), "build"], cwd=source, env=env, check=True)
    return bytecode(source, work / "build/host/bin/mrbc", work)


def bytecode(source, mrbc, work):
    header = work / "ruby_library.inc"
    groups = [("core", sorted(source.glob("mrblib/*.rb")))]
    for name in GEMS:
        groups.append((name.replace("-", "_"), sorted((source / "mrbgems" / name).glob("mrblib/*.rb"))))
    bootstrap = source / "wros_kernel.rb"
    shutil.copyfile(HERE / "project_loader.rb", bootstrap)
    groups.append(("project", [bootstrap]))
    with header.open("w") as out:
        for group, files in groups:
            if files:
                data = work / (group + ".mrb")
                subprocess.run([mrbc, "-o", data, *(p.relative_to(source) for p in files)], cwd=source, check=True)
                values = data.read_bytes()
                out.write(f"static const uint8_t {group}_irep[] = {{\n")
                for offset in range(0, len(values), 32):
                    out.write(",".join(map(str, values[offset:offset + 32])) + ",\n")
                out.write("};\n")
        out.write("void mrb_init_mrblib(mrb_state *mrb) {\n"
                  "  mrb_load_irep_buf(mrb, core_irep, sizeof(core_irep));\n}\n")
        out.write("void mrb_init_mrbgems(mrb_state *mrb) {\n")
        for name, files in groups[1:]:
            if name != "project" and list((source / "mrbgems" / name.replace("_", "-")).glob("src/*.c")):
                out.write(f"  extern void mrb_{name}_gem_init(mrb_state *);\n"
                          f"  mrb_{name}_gem_init(mrb);\n")
            if files:
                out.write(f"  mrb_load_irep_buf(mrb, {name}_irep, sizeof({name}_irep));\n"
                          "  if (mrb->exc) return;\n")
        out.write("}\n")
    return header
