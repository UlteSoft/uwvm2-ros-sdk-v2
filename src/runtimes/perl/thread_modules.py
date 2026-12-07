"""Generate headers and collect the modules used by Perl’s static ithread extensions."""

from pathlib import Path
import subprocess


# XS file, distribution directory, and module declaring its bootstrap version.
EXTENSIONS = (
    ("threads", "dist/threads", "lib/threads.pm"),
    ("shared", "dist/threads-shared", "lib/threads/shared.pm"),
    ("ListUtil", "cpan/Scalar-List-Utils", "lib/List/Util.pm"),
    ("attributes", "ext/attributes", "attributes.pm"),
)


def generate(upstream, target, work, env):
    """Return the module files and include directories for this thread-enabled build."""
    config = (target / "config.sh").read_text()
    if "useithreads='define'" not in config or "usemultiplicity='define'" not in config:
        raise ValueError("Perl target configuration did not enable interpreter threads")
    root = work / "thread-support"
    port = root / "Devel-PPPort"
    port.mkdir(parents=True, exist_ok=True)
    for item in (upstream / "dist/Devel-PPPort").iterdir():
        dest = port / item.name
        if not dest.exists():
            dest.symlink_to(item)
    for name in ("PPPort_pm.PL", "ppport_h.PL"):
        subprocess.run(["perl", "-I.", name], cwd=port, env=env, check=True)
    if not (port / "ppport.h").is_file():
        raise ValueError("Devel::PPPort did not generate its C header")
    modules = [(upstream / "dist/threads/lib", ("threads.pm",)),
               (upstream / "dist/threads-shared/lib", ("threads/shared.pm",)),
               (upstream / "cpan/Scalar-List-Utils/lib", ("Scalar/Util.pm", "List/Util.pm", "Sub/Util.pm")),
               (upstream / "ext/attributes", ("attributes.pm",))]
    return modules, [port, upstream / "dist/threads"]
