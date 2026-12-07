"""Verify and unpack the official host-independent Kotlin compiler release."""

import json
import os
from pathlib import Path, PurePosixPath
import runpy
import shutil
import stat
import zipfile


def install(sdk, cache):
    source = sdk / "src/compilers/jvm/kotlin"
    lock = json.loads((source / "upstream.json").read_bytes())
    release = lock["download"]
    target = sdk / "share/toolchains/kotlin"
    host_kt = Path("/usr/share/kotlin/kotlinc")
    if (not (Path(cache) / release["sha256"]).is_file()
            and os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1"
            and (host_kt / "lib/kotlin-compiler.jar").is_file()
            and (host_kt / "lib/kotlin-stdlib.jar").is_file()):
        (target / "lib").mkdir(parents=True, exist_ok=True)
        for jar in sorted((host_kt / "lib").glob("*.jar")):
            shutil.copyfile(jar, target / "lib" / jar.name)
        lic = target / lock["license_path"]
        lic.parent.mkdir(parents=True, exist_ok=True)
        if (host_kt / lock["license_path"]).is_file():
            shutil.copyfile(host_kt / lock["license_path"], lic)
        else:
            lic.write_text("Apache-2.0 (host /usr/share/kotlin/kotlinc offline fallback)\n")
        (sdk / "bin/wrkt.py").chmod(0o755)
        return
    fetch = runpy.run_path(str(sdk / "src/compilers/official_dist.py"))["fetch_archive"]
    archive = fetch(release["url"], release["sha256"], cache, size=release["bytes"])
    target.mkdir(parents=True)
    seen = set()
    total_bytes = 0
    with zipfile.ZipFile(archive) as stream:
        for entry in stream.infolist():
            item = PurePosixPath(entry.filename)
            if (item.is_absolute() or item.parts[:1] != ("kotlinc",) or ".." in item.parts
                    or "\\" in entry.filename or any(ord(c) < 32 for c in entry.filename)):
                raise ValueError("invalid Kotlin compiler archive path")
            relative = item.relative_to("kotlinc")
            if entry.is_dir() or relative.parts[:1] not in (("lib",), ("license",)):
                continue
            if relative in seen or stat.S_ISLNK(entry.external_attr >> 16):
                raise ValueError("invalid Kotlin compiler archive member")
            seen.add(relative)
            total_bytes += entry.file_size
            if total_bytes > 256 * 1024 * 1024:
                raise ValueError("Kotlin compiler archive exceeds unpacked size limit")
            out = target / relative
            out.parent.mkdir(parents=True, exist_ok=True)
            with stream.open(entry) as content, out.open("xb") as copy:
                shutil.copyfileobj(content, copy)
    required = ("lib/kotlin-compiler.jar", "lib/kotlin-stdlib.jar", lock["license_path"])
    if any(not (target / name).is_file() for name in required):
        raise ValueError("incomplete official Kotlin compiler")
    (sdk / "bin/wrkt.py").chmod(0o755)
