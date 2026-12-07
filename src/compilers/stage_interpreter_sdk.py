"""Stage user interpreter sources alongside SDK universal and platform modules without mutating locked runtime bundlers."""
import os
from pathlib import Path
import shutil


def stage_project_with_sdk(sdk: Path, language: str, platform: str, sources, entry, project_root, temp_root: Path):
    paths = [Path(os.path.abspath(p)).resolve(strict=True) for p in sources]
    main = entry.resolve(strict=True) if entry else paths[0]
    root = project_root.resolve(strict=True) if project_root else Path(os.path.commonpath([p.parent for p in paths]))
    stage = temp_root / "staged_project"
    stage.mkdir(parents=True, exist_ok=True)
    staged_sources = []
    for p in paths:
        rel = p.relative_to(root)
        dst = stage / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(p, dst)
        staged_sources.append(dst)
    staged_entry = stage / main.relative_to(root)

    univ_dir = sdk / "include/u2rosv2/universal" / language
    if univ_dir.is_dir():
        for f in sorted(univ_dir.rglob("*")):
            if f.is_file():
                rel = Path("uwrosv2") / f.relative_to(univ_dir)
                dst = stage / rel
                if dst not in staged_sources:
                    dst.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(f, dst)
                    staged_sources.append(dst)

    if platform and platform != "generic":
        plat_dir = sdk / "include/u2rosv2/platform" / platform / language
        if plat_dir.is_dir():
            for f in sorted(plat_dir.rglob("*")):
                if f.is_file():
                    rel = Path("uwrosv2/platform") / platform / f.relative_to(plat_dir)
                    dst = stage / rel
                    if dst not in staged_sources:
                        dst.parent.mkdir(parents=True, exist_ok=True)
                        shutil.copy2(f, dst)
                        staged_sources.append(dst)

    return staged_sources, staged_entry, stage
