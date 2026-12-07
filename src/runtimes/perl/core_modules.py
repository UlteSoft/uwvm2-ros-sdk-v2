"""Generate the read-only Perl library from the selected upstream modules."""
from pathlib import Path
import re
import shutil
import subprocess


MODULE_ROOTS = {
    "lib": ("strict.pm", "warnings.pm", "warnings/register.pm", "feature.pm", "vars.pm", "integer.pm",
            "bytes.pm", "utf8.pm", "overload.pm", "overloading.pm"),
    "dist/Exporter/lib": ("Exporter.pm", "Exporter/Heavy.pm"),
    "dist/Carp/lib": ("Carp.pm", "Carp/Heavy.pm"),
    "dist/constant/lib": ("constant.pm",),
    "dist/base/lib": ("base.pm",),
    "cpan/parent/lib": ("parent.pm",),
    "cpan/Text-Tabs/lib": ("Text/Tabs.pm", "Text/Wrap.pm"),
    "ext/re": ("re.pm",),
    "ext/mro": ("mro.pm",),
}


def target_modules(upstream, target, work, host, env):
    """Generate Config and XSLoader from the guest configuration for static XS loading."""
    root = work / "target-library"
    library = root / "lib"
    library.mkdir(parents=True, exist_ok=True)
    config = (target / "config.sh").read_text()
    # The Config exposed to applications names the installed compiler. Keep
    # producer-only absolute paths out of the target's configuration values.
    ar = re.search(r"^ar='([^']+)'$", config, re.M)
    if ar is None or Path(ar[1]).name != "llvm-ar":
        raise ValueError("unexpected archiver in Perl target configuration")
    config = config.replace(str(work / "target-cc"), "wrc").replace(ar[1], "llvm-ar")
    (root / "config.sh").write_text(config)
    shutil.copyfile(upstream / "myconfig.SH", root / "myconfig.SH")
    shutil.copyfile(work / "git-version/lib/Config_git.pl", library / "Config_git.pl")
    miniperl = [host / "miniperl", "-I.", "-I" + str(upstream / "lib")]
    subprocess.run([*miniperl, upstream / "configpm", "--no-glossary"], cwd=root, env=env, check=True)
    subprocess.run([*miniperl, "-I" + str(library), upstream / "dist/XSLoader/XSLoader_pm.PL"],
                   cwd=root, env=env, check=True)
    shutil.copyfile(root / "XSLoader.pm", library / "XSLoader.pm")
    return [(library, ("Config.pm", "Config_heavy.pl", "Config_git.pl", "XSLoader.pm"))]


def write_header(upstream: Path, destination: Path, additional=()):
    """Keep source bytes unchanged, including POD, non-ASCII characters and line numbers."""
    rows = []
    with destination.open("w", encoding="ascii") as header:
        roots = [(upstream / path, modules) for path, modules in MODULE_ROOTS.items()]
        for directory, modules in [*roots, *additional]:
            for name in modules:
                data = (directory / name).read_bytes()
                symbol = "module_" + str(len(rows))
                header.write(f"static const char {symbol}[] =\n")
                for offset in range(0, len(data), 48):
                    literal = "".join(f"\\{byte:03o}" for byte in data[offset:offset + 48])
                    header.write('"' + literal + '"\n')
                header.write(";\n")
                rows.append(f'    {{"{name}", sizeof("{name}") - 1, {symbol}, sizeof({symbol}) - 1}},\n')
        header.write("static const struct source_file core_sources[] = {\n")
        header.writelines(rows)
        header.write("};\n")
