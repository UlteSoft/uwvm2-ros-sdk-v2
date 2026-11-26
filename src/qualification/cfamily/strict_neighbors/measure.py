"""Measure one installed language in its own Python process and policy root."""
import argparse
import json
import os
from pathlib import Path
import sys


def main():
    sdk = Path(sys.argv[1]).resolve(strict=True)
    language = sys.argv[2]
    if not os.statvfs(sdk).f_flag & os.ST_RDONLY:
        raise ValueError("mount the installed SDK read-only: " + str(sdk))
    sys.path.insert(0, str(sdk / "install"))
    import portable_cc
    import qualification
    from guest_profile import Profile
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from sysroot_suite import installed_frontend, verified_vm, vm_elf_host

    if any((sdk / path).exists() for path in (qualification.local_release.SITE, qualification.local_release.CONFIG)):
        raise ValueError("qualification requires the public binary selection")
    frontend = installed_frontend(sdk, language, "wrc" if language == "c" else "wrcc")
    vm = sdk / "bin/uwvm2-ros"
    if frontend["mode"] != "binary" or frontend["host"] != portable_cc.native_host() or vm_elf_host(vm) != frontend["host"]:
        raise ValueError("the VM, frontend and executing userspace must share the selected public host ABI")
    profile = Profile()
    toolchain, receipt = portable_cc.prepare(sdk, language=language, profile=profile)
    opts = argparse.Namespace(toolchain=toolchain, sysroots=[receipt])
    print(json.dumps(dict(frontend=frontend, inputs=qualification.measure_inputs(language, opts, profile, sdk),
                          sysroots_sha256=qualification.digest(receipt),
                          distribution_sha256=qualification.digest(toolchain / "distribution.json"),
                          vm=verified_vm(argparse.Namespace(vm=vm, vm_receipt=sdk / "share/host-tools/origins.json",
                                                           vm_target=Path(sys.argv[3]))))))


if __name__ == "__main__":
    main()
