"""Orchestrate high-level universal u2rosv2 SDK generation across all 33 languages."""
from __future__ import annotations

from pathlib import Path
from universal_hl_cbridges import render_cbridges
from universal_hl_common import extract_contract_summary
from universal_hl_managed import render_managed
from universal_hl_scripts import render_scripts
from universal_hl_systems import render_systems


def render_all(contract: dict, base_files: dict[Path, str]) -> dict[Path, str]:
    """Produce all 33-language high-level universal u2rosv2 SDK modules, codecs, and facades."""
    summary = extract_contract_summary(contract)
    out: dict[Path, str] = {}
    out.update(render_systems(summary))
    out.update(render_cbridges(summary, base_files))
    out.update(render_managed(summary, base_files))
    out.update(render_scripts(summary, base_files))
    return out
