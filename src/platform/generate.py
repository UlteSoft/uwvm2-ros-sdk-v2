"""Regenerate the 36 platforms and 33 build targets, build projects, and bilingual docs."""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(HERE), str(ROOT / "src/xmake")]

from all_languages_platform import (
    UNITREE_BMS_SPEC,
    generate_extra_languages,
    generate_unitree_extra_languages,
)
from bindings import c_example, c_header, rust_example, rust_header
from contracts_loader import load_contracts
from model import Record
from platform_examples_emitter import render_platform_examples
from platform_robot_emitters_c_sys import render_c_sys_platform
from platform_robot_emitters_managed_wasm import render_managed_wasm_platform
from platform_robot_emitters_scripts import render_scripts_robot_platform
from script_bindings import as_example, as_module, es_example, es_module
from wat import private_memory, wat_module

LANGUAGES = {
    "c": "c",
    "cpp": "cpp",
    "rust": "rs",
    "wat": "wat",
    "as": "ts",
    "js": "mjs",
    "typescript": "ts",
}
FORMAT_LABEL = {
    "ros1": (
        "a compact ROS 1 message body, starting at its first field",
        "从第一个字段开始的 ROS 1 紧凑序列化消息正文",
    ),
    "cdr": (
        "an encapsulated ROS 2 CDR1 message, with big- or little-endian representation",
        "含封装头的 ROS 2 CDR1 消息，支持大端和小端",
    ),
    "quaternion": (
        "a 32-byte ROS 1 quaternion or a CDR1-encapsulated ROS 2 quaternion",
        "32 字节的 ROS 1 四元数或含 CDR1 封装头的 ROS 2 四元数",
    ),
    "packed": (
        "the field or record described above, in little-endian byte order",
        "上述字段或记录的小端字节序列",
    ),
    "lcm": (
        "the big-endian LCM message body, starting at the eight-byte type fingerprint",
        "从 8 字节类型指纹开始的大端 LCM 消息正文",
    ),
}


def xmake(platform, language, ext):
    lines = [
        f'set_project("{platform}-observation")',
        'includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))',
        "",
        f'target("{platform}-observation")',
        '    set_kind("binary")',
        f'    set_language("{language}")',
        f'    set_ros_platform("{platform}")',
    ]
    if language == "as":
        lines.append('    set_wros_profile({as_driver = true, abi = "wasm32"})')
    elif language == "rust":
        lines.append("    set_wros_profile({reactor = true})")
    elif language in ("js", "typescript"):
        lines.append('    set_wros_test_queries("realtime-clock", "js-runtime")')
    lines += [f'    add_files("main.{ext}")', '    add_wros_tests("int", "aot")', "target_end()", ""]
    return "\n".join(lines)


def wire_guides(record, zh):
    """Wire modules may ship separate guides alongside the generated observation page."""
    suffix = ".zh.md" if zh else ".md"
    return [
        module + suffix
        for module in record.spec.get("wire_modules", record.spec.get("wire_guide_labels", {}))
        if (ROOT / "platform" / record.platform / (module + suffix)).is_file()
    ]


def manifest(record, contract: dict | None = None):
    spec = record.spec
    entries = []
    for r in record.readings:
        entry = {
            "name": "read_" + r.name,
            "field": r.field.name,
            "type": r.field.type,
            "indexed": r.indexed,
        }
        if r.step != 1:
            entry.update(element_stride=r.step, component=r.base)
        entries.append(entry)
    data = {
        "id": record.platform,
        "module": contract["extension_module"] if contract else "uwvm_ros_v2",
        "abi_major": 2,
        "capabilities": [],
        "observation": {
            "type": spec["type"],
            "format": spec["format"],
            "fields": entries,
            "sources": spec["sources"],
        },
    }
    if contract:
        from official_parity import parity_context

        pm = parity_context(contract)
        data["extension"] = {
            "module": contract["extension_module"],
            "default_version": contract["default_version"],
            "default_profile_id": contract["default_profile_id"],
            "has_profile": contract["has_profile"],
            "has_rt": contract["has_rt"],
            "encode_fn": contract["encode_fn"],
            "decode_fn": contract["decode_fn"],
            "profile_count": pm["profile_count"],
            "wire_type_count": pm["wire_type_count"],
            "official_record_count": pm["official_record_count"],
            "official_constant_count": pm["official_constant_count"],
            "route_count": pm["route_count"],
            "route_sample_count": pm["route_sample_count"],
            "feedback_route_count": pm["feedback_route_count"],
            "command_route_count": pm["command_route_count"],
            "rt_op_count": pm["rt_op_count"],
            "native_method_count": pm["native_method_count"],
            "native_methods": pm["native_methods"],
            "native_groups": pm["native_groups"],
            "official_api": pm["summary"],
            "agp_paging": {"magic": "AGP\\1", "header_bytes": 24},
            "mujoco_sim": pm["mujoco_sim"],
            "domain_sdk": {
                "vendor_sdk": pm["domain_vendor_sdk"],
                "protocol": pm["domain_protocol"],
                "dof": pm["domain_dof"],
                "control_hz": pm["domain_control_hz"],
                "enums": [e["name"] for e in pm["domain_enums"]],
                "records": [r["name"] for r in pm["domain_records"]],
                "subsystems": [
                    {
                        "class": s["class_name"],
                        "method": s["method_snake"],
                        "record": s["record_name"],
                        "route_kind": s["route_kind"],
                        "upstream_api": s["upstream_api"],
                    }
                    for s in pm["domain_subsystems"]
                ],
            },
        }
    guides = wire_guides(record, False) + wire_guides(record, True)
    if guides:
        data["guides"] = guides
    return json.dumps(data, ensure_ascii=False, indent=2) + "\n"


def docs(record, contract: dict, zh: bool) -> str:
    from official_parity import parity_context

    spec, p = record.spec, record.platform
    en_fmt, zh_fmt = FORMAT_LABEL[spec["format"]]
    names = ("、" if zh else ", ").join("`read_" + r.name + "`" for r in record.readings)
    sources = [f"- [{s['path']}]({s['url']})" for s in spec["sources"]]
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    pm = parity_context(contract)
    wtype_cnt = pm["wire_type_count"]
    prof_cnt = pm["profile_count"]
    rec_cnt = pm["official_record_count"]
    const_cnt = pm["official_constant_count"]
    route_cnt = pm["route_count"]
    fb_cnt = pm["feedback_route_count"]
    cmd_cnt = pm["command_route_count"]
    rt_cnt = pm["rt_op_count"]
    native_cnt = pm["native_method_count"]
    d_recs = pm["domain_records"]
    d_subs = pm["domain_subsystems"]
    mj = pm["mujoco_sim"]
    rec_list = ", ".join(f"`{r['name']}`" for r in d_recs)
    sub_list = ", ".join(f"`{s['class_name']}.{s['method_snake']}`" for s in d_subs)
    nm_preview = ", ".join(f"`{m}`" for m in pm["native_methods"][:4])

    # Counts for projections and profile-specific subsets don't imply API parity.
    inventory_zh = "接口清单"
    inventory_en = "Interface inventory"
    bindings_zh = "领域子系统封装"
    bindings_en = "subsystem wrappers"
    if zh:
        lines = [
            f"# {p} 平台接口与全语言封装",
            "",
            f"`{spec['type']}`。{spec['description_zh']}",
            "",
            f"输入为{zh_fmt}。只读字段访问器为 {names}；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\\1` 48 字节双页批处理、`RobotClient` 以及{bindings_zh}。",
            "",
            f"- 宿主扩展模块：`{ext_mod}`（默认版本 `v{def_ver}`，默认 Profile `{def_prof}`）",
            f"- 厂商领域 SDK 规格：`{pm['domain_vendor_sdk']}` / 协议 `{pm['domain_protocol']}`（{pm['domain_dof']} DOF @ {pm['domain_control_hz']} Hz）",
            f"- MuJoCo 3.9.0 闭环仿真模型：`{mj.get('model', p)}`（关节 `{mj.get('joint', '')}`，执行器 `{mj.get('actuator', '')}`，驱动 `{mj.get('actuation', '')}`，`nq={mj.get('nq', 1)} nv={mj.get('nv', 1)} nu={mj.get('nu', 1)}`，{mj.get('submit_bytes', 288)}B Submit / {mj.get('result_bytes', 40)}B Result / 超限拒收码 `{mj.get('range_reject_status', 13)}`）",
            f"- 4 个 24B 类型化领域记录：{rec_list}",
            f"- 4 个子系统客户端门面：{sub_list}",
            "",
            "清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。",
            "",
            f"- {inventory_zh}：`{wtype_cnt}` 个 WireType、`{prof_cnt}` 个 Profile、`{rec_cnt}` 个官方记录、`{const_cnt}` 个官方常量、`{route_cnt}` 条路由（反馈 `{fb_cnt}` / 命令 `{cmd_cnt}`）、`{rt_cnt}` 个 RT 算子、`{native_cnt}` 个原生方法（示例：{nm_preview}）",
            f"- 线缆编码 / 解码原语：`{enc_fn}` / `{dec_fn}`（支持 `AGP\\1` 24 字节附件分页）" + ("，并支持 `rt.compute` / `rt.validate`" if contract["has_rt"] else ""),
            f"- C 头文件：`<uwrosv2/{record.ident}/observation.h>` 与 `<uwrosv2/{record.ident}/robot.h>`（前缀 `uwrosv2_{record.ident}_`）",
            f"- C++98–C++26：`<uwrosv2/{record.ident}/observation.hpp>` 与 `<uwrosv2/{record.ident}/robot.hpp>`（命名空间 `uwrosv2::{record.ident}`）",
            "- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。",
            f"- JS / TypeScript：`uwrosv2/platform/{p}/observation` 与 `uwrosv2/platform/{p}/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。",
            "- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。",
            "- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。",
            "",
            "## 使用 Xmake 与 Python 构建运行",
            "",
            f"安装指定 `--platform {p}` 与目标语言后，将 `examples/{p}/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：",
            "",
            "- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）",
            "- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）",
            "",
            "## 上游定义",
            "",
            *sources,
            "",
            "platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。",
        ]
    else:
        lines = [
            f"# {p} Platform Interfaces and All-Language Wrappers",
            "",
            f"`{spec['type']}`. {spec['description']}",
            "",
            f"Supply {en_fmt}. Field accessors are {names}; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and {bindings_en}.",
            "",
            f"- **Host Extension Module**: `{ext_mod}` (default version `v{def_ver}`, default profile `{def_prof}`)",
            f"- **Vendor Domain SDK Spec**: `{pm['domain_vendor_sdk']}` / `{pm['domain_protocol']}` (`{pm['domain_dof']}` DOF @ `{pm['domain_control_hz']}` Hz)",
            f"- **MuJoCo 3.9.0 Simulation Model**: `{mj.get('model', p)}` (joint `{mj.get('joint', '')}`, actuator `{mj.get('actuator', '')}`, `{mj.get('actuation', '')}`, `nq={mj.get('nq', 1)} nv={mj.get('nv', 1)} nu={mj.get('nu', 1)}`, `{mj.get('submit_bytes', 288)}B` submit / `{mj.get('result_bytes', 40)}B` result / reject status `{mj.get('range_reject_status', 13)}`)",
            f"- **4 Typed 24-Byte LE Domain Records**: {rec_list}",
            f"- **4 Vendor Subsystem Clients**: {sub_list}",
            "",
            "The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.",
            "",
            f"- **{inventory_en}**: `{wtype_cnt}` wire types, `{prof_cnt}` profiles, `{rec_cnt}` official records, `{const_cnt}` official constants, `{route_cnt}` routes (`{fb_cnt}` feedback / `{cmd_cnt}` command), `{rt_cnt}` RT ops, `{native_cnt}` native methods (e.g. {nm_preview})",
            f"- **Wire Codec Operations**: `{enc_fn}` / `{dec_fn}` with 24-byte `AGP\\1` attachment paging" + (" plus `rt.compute` / `rt.validate`" if contract["has_rt"] else ""),
            f"- **C / C++**: `<uwrosv2/{record.ident}/robot.h>` (`uwrosv2_{record.ident}_*`) and `<uwrosv2/{record.ident}/robot.hpp>` (`uwrosv2::{record.ident}`)",
            "- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.",
            f"- **JS / TypeScript**: `uwrosv2/platform/{p}/observation` and `uwrosv2/platform/{p}/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).",
            f"- **AssemblyScript / WAT**: `uwrosv2/platform/{p}/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/{p}/wat/robot.wat` alongside `observation.ts` / `observation.wat`.",
            "- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.",
            "",
            "## Build and Run (Xmake & Python)",
            "",
            f"Install `--platform {p}` and the desired language, copy `examples/{p}/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:",
            "",
            "- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)",
            "- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)",
            "",
            "## Upstream Definitions",
            "",
            *sources,
            "",
            "The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.",
        ]

    guides = wire_guides(record, zh)
    if guides:
        summary = spec["wire_summary_zh" if zh else "wire_summary"]
        links = []
        for guide in guides:
            module = guide.split(".")[0]
            label = f"{module.upper()} 消息与服务记录" if zh else f"{module.upper()} message and service records"
            if module in spec.get("wire_guide_labels", {}):
                label = spec["wire_guide_labels"][module]["zh" if zh else "en"]
            links.append(f"[{label}]({guide})")
        title = spec.get("display_name", p.upper() if p == "abb" else p.capitalize())
        heading = "平台接口与多语言封装" if zh else "Platform interfaces and language bindings"
        lines[:1] = [f"# {title}", "", summary + " " + " · ".join(links), "", "## " + heading]
    return "\n".join([*lines, ""])


def collect_legacy_platform(record, contract: dict, staged_files: dict[str, str]) -> None:
    def put(rel: str, txt: str) -> None:
        staged_files[rel] = txt

    p = record.platform
    put(f"platform/{p}/platform.json", manifest(record, contract))
    put(f"platform/{p}/README.md", docs(record, contract, False))
    put(f"platform/{p}/README.zh.md", docs(record, contract, True))
    for lang, extension in LANGUAGES.items():
        project = f"src/examples/{p}/{lang}"
        directory = "c++" if lang == "cpp" else lang
        public = f"include/u2rosv2/platform/{p}/{directory}"
        if lang in ("c", "cpp"):
            cpp = lang == "cpp"
            name = f"uwrosv2/{record.ident}/observation." + ("hpp" if cpp else "h")
            header, main = c_header(record, cpp), c_example(record, cpp)
        elif lang == "rust":
            name, header, main = "lib.rs", rust_header(record), rust_example(record)
        elif lang == "as":
            name, header, main = "observation.ts", as_module(record), as_example(record)
        elif lang in ("js", "typescript"):
            typed = lang == "typescript"
            name = "observation.d.ts" if typed else "observation.mjs"
            header, main = es_module(record, declarations=typed), es_example(record, typed=typed)
        else:
            name, header, main = "observation.wat", wat_module(record, example=False), wat_module(record, example=True)
        put(f"{public}/{name}", header)
        put(f"{project}/main.{extension}", main)
        put(f"{project}/xmake.lua", xmake(p, lang, extension))
    generate_extra_languages(record, ROOT, put)


def index(specs, zh: bool) -> str:
    page = "README.zh.md" if zh else "README.md"
    if zh:
        lines = [
            "# 平台接口（36 个扩展，32 种语言，1,188 个示例目标）",
            "",
            "另有独立的 [Robot State 只读扩展](robot_state/README.zh.md)，提供 C、C++ 和 Python 接口。下方单列 36 个扩展的构建目标。参见[商业接入清单与尚待验证的对象](../document/zh/robot-partners.md)。",
            "",
            "C 和 C++ 的普通指针及各语言的本地切片只用于内存 0。访问调用方的其他内存时请用显式偏移接口，参见[内存选择](../document/zh/ros-memory.md)。",
            "",
            "Go 和 TinyGo 分列，所以每个扩展有 33 个示例目标。通用场景和只读状态扩展另计。接口数量无法证明厂商 API 的完整性。",
            "1. 观测字段投影（重新编码可能丢失其余字段）（`ObservationRecord`：`decode` / `encode` / `sample`）",
            "2. 统一的驱动命令与反馈帧封装（`DriverEnvelope`）",
            "3. Wasm32 / Memory64 / WasmMTE 安全的宿主扩展客户端（`RobotClient`）",
            "4. 双构建方式：官方 Xmake（规范 `set_wros_*()`）与 PEP 8 Python（`build.py` + `wros_build.py`），并附带分步注释示例与英文文档。",
            "",
            "单个平台的开发流程和完整上游验收要求见[平台验收](../document/zh/platform-qualification.md)，Python 构建说明见[Python 构建指南](../document/zh/python-build.md)。",
            "",
            f"- 通用场景 ABI（54 个通用/子工程目录）。[generic](generic/{page})",
            f"- Unitree Go2 / BmsState + Go 43 种 ROS 2 类型 + 多语言封装。[unitree](unitree/{page})",
        ]
    else:
        lines = [
            "# Platform Interfaces (36 extensions, 32 languages, 1,188 example targets)",
            "",
            "[Robot State](robot_state/README.md) is an additional, read-only extension with C, C++ and Python bindings. The matrix below counts the general-purpose platform wrappers.",
            "",
            "Use ordinary pointers and native slices only with memory 0. For other caller memories use [explicit offsets](../document/en/ros-memory.md).",
            "",
            "Each extension has 33 example targets because Go and TinyGo have separate builds. The generic ABI and read-only state extension are counted separately. Inventory counts alone cannot establish vendor API coverage.",
            "1. Selected observation fields. Re-encoding may discard other fields (`ObservationRecord`: `decode`, `encode`, `sample`)",
            "2. Unified driver command and feedback envelopes (`DriverEnvelope`)",
            "3. Wasm32 / Memory64 / WasmMTE-safe host extension clients (`RobotClient`)",
            "4. Dual native build systems: official Xmake (`set_wros_*()`) and normative PEP 8 Python (`build.py` + `tools/xmake/wros_build.py`), with commented examples and English `README.md` guides.",
            "",
            "See the [platform qualification guide](../document/en/platform-qualification.md), [Xmake build guide](../document/en/install-xmake.md), and [Python build guide](../document/en/python-build.md).",
            "",
            f"- Common scene ABI (`generic`). [generic](generic/{page})",
            f"- Unitree Go2 / BmsState, 43 ROS 2 Go codecs, and language bindings. [unitree](unitree/{page})",
        ]
    for name, spec in specs.items():
        summary = spec.get("wire_summary_zh" if zh else "wire_summary", spec["type"] + ".")
        lines.append(f"- {summary} [{name}]({name}/{page})")
    return "\n".join([*lines, ""])


def build_all() -> tuple[dict[str, str], set[str]]:
    """Collect every generated file across all 36 platforms x 33 build targets."""
    staged_files: dict[str, str] = {}
    staged_execs: set[str] = set()

    specs = json.loads((ROOT / "src/platform/observations.json").read_bytes())
    contracts = load_contracts()

    # 1. Legacy observation & platform manifests (preserves all observation.* libraries)
    for platform, spec in specs.items():
        rec = Record(platform, spec)
        collect_legacy_platform(rec, contracts[platform], staged_files)

    def put_unitree(rel: str, txt: str) -> None:
        staged_files[rel] = txt

    generate_unitree_extra_languages(ROOT, put_unitree)
    for lang in ("as", "js", "typescript"):
        staged_files[f"src/examples/unitree/{lang}/xmake.lua"] = xmake("unitree", lang, LANGUAGES[lang])
    library = (ROOT / "include/u2rosv2/platform/unitree/wat/go2_low_state.wat").read_text()
    fixture = (ROOT / "src/platform/unitree_example.inc").read_text()
    prefix, functions = library.rstrip().removesuffix(")").split(private_memory("1 1", example=False))
    staged_files["src/examples/unitree/wat/main.wat"] = (
        prefix + private_memory("1 1", example=True) + functions + fixture + ")\n"
    )

    # 2. Complete 36 x 33 RobotClient / ObservationRecord / DriverEnvelope bindings & dual-build examples
    all_records = [(p, Record(p, s)) for p, s in specs.items()]
    all_records.append(("unitree", Record("unitree", UNITREE_BMS_SPEC)))

    for p, rec in all_records:
        contract = contracts[p]
        if p == "unitree":
            from official_parity import parity_context

            # Keep the Go2 attachment codec and ship the common BmsState field readers too.
            staged_files["include/u2rosv2/platform/unitree/wat/observation.wat"] = wat_module(rec, example=False)
            u_pm = parity_context(contract)
            u_manifest = json.loads((ROOT / "platform/unitree/platform.json").read_text())
            u_manifest["extension"] = {
                "module": contract["extension_module"],
                "default_version": contract["default_version"],
                "default_profile_id": contract["default_profile_id"],
                "has_profile": contract["has_profile"],
                "has_rt": contract["has_rt"],
                "encode_fn": contract["encode_fn"],
                "decode_fn": contract["decode_fn"],
                "profile_count": u_pm["profile_count"],
                "wire_type_count": u_pm["wire_type_count"],
                "official_record_count": u_pm["official_record_count"],
                "official_constant_count": u_pm["official_constant_count"],
                "route_count": u_pm["route_count"],
                "route_sample_count": u_pm["route_sample_count"],
                "feedback_route_count": u_pm["feedback_route_count"],
                "command_route_count": u_pm["command_route_count"],
                "rt_op_count": u_pm["rt_op_count"],
                "native_method_count": u_pm["native_method_count"],
                "native_methods": u_pm["native_methods"],
                "native_groups": u_pm["native_groups"],
                "official_api": u_pm["summary"],
                "agp_paging": {"magic": "AGP\\1", "header_bytes": 24},
                "mujoco_sim": u_pm["mujoco_sim"],
                "domain_sdk": {
                    "vendor_sdk": u_pm["domain_vendor_sdk"],
                    "protocol": u_pm["domain_protocol"],
                    "dof": u_pm["domain_dof"],
                    "control_hz": u_pm["domain_control_hz"],
                    "enums": [e["name"] for e in u_pm["domain_enums"]],
                    "records": [r["name"] for r in u_pm["domain_records"]],
                    "subsystems": [
                        {
                            "class": s["class_name"],
                            "method": s["method_snake"],
                            "record": s["record_name"],
                            "route_kind": s["route_kind"],
                            "upstream_api": s["upstream_api"],
                        }
                        for s in u_pm["domain_subsystems"]
                    ],
                },
            }
            staged_files["platform/unitree/platform.json"] = json.dumps(u_manifest, ensure_ascii=False, indent=2) + "\n"
        staged_files.update(render_c_sys_platform(rec, contract, ROOT))
        staged_files.update(render_managed_wasm_platform(rec, contract, ROOT))
        staged_files.update(render_scripts_robot_platform(rec, contract))
        ex_files, ex_execs = render_platform_examples(rec, contract, ROOT)
        staged_files.update(ex_files)
        staged_execs |= ex_execs

    for zh in (False, True):
        staged_files["platform/README.zh.md" if zh else "platform/README.md"] = index(specs, zh)

    return staged_files, staged_execs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="verify generated files match disk without writing")
    args = parser.parse_args()

    staged_files, staged_execs = build_all()

    if args.check:
        mismatches: list[str] = []
        for rel, expected in sorted(staged_files.items()):
            path = ROOT / rel
            if not path.is_file():
                mismatches.append(f"MISSING {rel}")
                continue
            actual = path.read_text(encoding="utf-8")
            if actual != expected:
                mismatches.append(f"DIFF {rel}")
                continue
            if rel in staged_execs and (path.stat().st_mode & 0o111) == 0:
                mismatches.append(f"NOT_EXEC {rel}")
        if mismatches:
            for m in mismatches[:50]:
                print(m, file=sys.stderr)
            print(f"generate.py --check failed: {len(mismatches)} mismatch(es)", file=sys.stderr)
            return 1
        print(f"generate.py --check OK: {len(staged_files)} files, {len(staged_execs)} executables verified.")
        return 0

    written = 0
    for rel, content in sorted(staged_files.items()):
        path = ROOT / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        if not path.exists() or path.read_text(encoding="utf-8") != content:
            path.write_text(content, encoding="utf-8")
            written += 1
        if rel in staged_execs:
            mode = path.stat().st_mode
            if (mode & 0o755) != 0o755:
                path.chmod(0o755)
    print(f"generate.py OK: {len(staged_files)} managed files ({written} updated), {len(staged_execs)} executables.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
