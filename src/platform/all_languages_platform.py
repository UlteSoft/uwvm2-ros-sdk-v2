"""Orchestrate all-33-language generation across all 36 non-generic platforms (including unitree)."""
from bindings import c_header
from model import Record
from all_languages_platform_native import render_native_platform
from all_languages_platform_scripts import render_scripts_platform

UNITREE_BMS_SPEC = {
    "type": "unitree_go/BmsState",
    "format": "cdr",
    "layout": [
        "u8 version_high",
        "u8 version_low",
        "u8 status",
        "u8 soc",
        "i32 current",
        "u16 cycle",
        "i8[2] bq_ntc",
        "i8[2] mcu_ntc",
        "u16[15] cell_vol",
    ],
    "read": {
        "soc": 85,
        "current": -1250,
        "cycle": 42,
        "cell_vol": 3980,
    },
    "description": "Read Unitree Go2 BMS state-of-charge, signed current, charge cycle count and indexed cell voltage.",
    "description_zh": "读取宇树 Go2 电池管理系统的荷电状态、有符号电流、循环次数和分电芯电压。",
}


def generate_extra_languages(record, root, write_fn):
    files = {
        **render_native_platform(record, root),
        **render_scripts_platform(record, root),
    }
    for rel, content in files.items():
        write_fn(rel, content)


def generate_unitree_extra_languages(root, write_fn):
    rec = Record("unitree", UNITREE_BMS_SPEC)
    # Add observation.h / observation.hpp alongside go2_low_state.h / go2_low_state.hpp without touching existing files
    write_fn("include/u2rosv2/platform/unitree/c/uwrosv2/unitree/observation.h", c_header(rec, False))
    write_fn("include/u2rosv2/platform/unitree/c++/uwrosv2/unitree/observation.hpp", c_header(rec, True))
    files = {
        **render_native_platform(rec, root, skip_existing_unitree=True),
        **render_scripts_platform(rec, root, skip_py_example=True),
    }
    for rel, content in files.items():
        write_fn(rel, content)
