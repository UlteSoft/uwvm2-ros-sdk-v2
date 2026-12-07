"""Rebuild the X2 AimDK catalog from original SDK archives and an installed ROS share tree."""
import argparse
import hashlib
import html
import json
import re
from pathlib import Path, PurePosixPath
from zipfile import ZipFile


PRIMITIVES = set("bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split())
SENSOR = {"CameraInfo", "CompressedImage", "Image", "Imu", "NavSatFix", "PointCloud2", "LaserScan", "JointState"}
STANDARD = {"Odometry": "nav_msgs", "String": "std_msgs", "Pose": "geometry_msgs",
            "PoseStamped": "geometry_msgs", "Twist": "geometry_msgs"}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def fields(source, package):
    parts = [{"fields": [], "constants": {}}]
    for line in source.splitlines():
        line = line.partition("#")[0].strip()
        if not line:
            continue
        if line == "---":
            parts.append({"fields": [], "constants": {}})
            continue
        match = re.fullmatch(r"(\w+(?:/\w+)*(?:\[(?:\d*)\])?)\s+(\w+)(.*)", line)
        if not match:
            raise ValueError(line)
        typename, name, rest = match.groups()
        rest = rest.strip()
        if rest.startswith("="):
            parts[-1]["constants"][name] = [typename, rest[1:].strip()]
            continue
        base, _, count = typename.partition("[")
        if base not in PRIMITIVES:
            if "/" not in base:
                base = package + "/" + base
            pkg, local = base.split("/")
            base = f"{pkg}/msg/{local}"
        shape = (int(count[:-1]) if count != "]" else -1) if count else 0
        parts[-1]["fields"].append([name, base, shape, rest])
    return parts


def document_endpoints(archive):
    def cell(value):
        return " ".join(html.unescape(re.sub(r"<[^>]+>", "", value)).split())

    def endpoint(kind,headers,cols,document):
        values=dict(zip(headers,cols))
        qos=values.get("QoS","")
        if not qos:
            qos="+".join(re.findall(r"\b(?:BEST_EFFORT|RELIABLE|VOLATILE|TRANSIENT_LOCAL)\b",values.get("描述","")))
        row=dict(kind=kind,name=cols[0],type=cols[1],qos=qos,rate=values.get("频率",""),document=document)
        if "方向" in values:row["direction"]=values["方向"]
        return row

    rows = {}
    # The oldest SDK ships the manuals as Markdown only.
    if not any("/zh-cn/dev/Interface/" in p and p.endswith(".html") for p in archive.namelist()):
        for path in archive.namelist():
            if "/docs/cn/Interface/" not in path or not path.endswith(".md"):
                continue
            kind=None
            for line in archive.read(path).decode("utf-8-sig").splitlines():
                if not line.strip().startswith("|"):
                    kind=None
                    continue
                cols=[re.sub(r"\[([^]]+)\]\([^)]+\)",r"\1",c.strip().replace("`",""))
                      for c in line.strip().strip("|").split("|")]
                if cols[:2] in (["话题名称","数据类型"],["服务名称","数据类型"]):
                    kind="service" if cols[0]=="服务名称" else "topic"
                    headers=cols
                elif kind and len(cols)>=3 and cols[0].startswith("/"):
                    rows[(kind,cols[0],cols[1])]=endpoint(kind,headers,cols,path.split("/docs/cn/Interface/")[1])
    for path in archive.namelist():
        if "/dev/Interface/" not in path or not path.endswith(".html") or "/zh-cn/" not in path:
            continue
        for table in re.findall(r"<table\b[^>]*>(.*?)</table>", archive.read(path).decode(), re.S):
            headers = [cell(s) for s in re.findall(r"<th\b[^>]*>(.*?)</th>", table, re.S)]
            if headers[:2] not in (["话题名称", "数据类型"], ["服务名称", "数据类型"]):
                continue
            kind = "service" if headers[0] == "服务名称" else "topic"
            for row in re.findall(r"<tr\b[^>]*>(.*?)</tr>", table, re.S):
                cols = [cell(s) for s in re.findall(r"<td\b[^>]*>(.*?)</td>", row, re.S)]
                if len(cols) < 3 or not cols[0].startswith("/"):
                    continue
                key = (kind, cols[0], cols[1])
                rows[key] = endpoint(kind,headers,cols,path.split("/dev/Interface/")[1])
    return list(rows.values())


def examples(archive):
    result = set()
    for path in archive.namelist():
        if "/src/examples/" not in path or not path.endswith((".cpp", ".h", ".hpp")):
            continue
        source = archive.read(path).decode(errors="strict")
        source = re.sub(r"//[^\n]*|/\*.*?\*/", "", source, flags=re.S)
        aliases = dict(re.findall(r"using\s+(\w+)\s*=\s*([\w:]+)\s*;", source))
        for full in re.findall(r"using\s+(\w+::(?:msg|srv)::\w+)\s*;", source):
            aliases[full.split("::")[-1]] = full
        constants = dict(re.findall(r'\b(?:constexpr|const)\s+(?:char|std::string)\s+(\w+)\s*(?:\[\])?\s*=\s*"(/[^"]+)"', source))
        constants.update(re.findall(r'(\w+)\s*=\s*(?:this->)?declare_parameter<std::string>\s*\(\s*"[^"]+"\s*,\s*"(/[^"]+)"', source))
        for op, cls, arg in re.findall(r'create_(publisher|subscription|client|service)\s*<\s*([\w:]+)\s*>\s*\(\s*("[^"]+"|\w+)', source):
            cls = aliases.get(cls, cls).replace("::","/")
            name = arg.strip('"') if arg.startswith('"') else constants.get(arg)
            if name and name.startswith("/") and re.fullmatch(r"\w+/(?:msg|srv)/\w+", cls):
                result.add((name, cls, op))
    return sorted(result)


def manual_examples(archive, services):
    for path in archive.namelist():
        if "/docs/cn/" in path and path.endswith((".md", ".html")):
            text=archive.read(path).decode("utf-8-sig")
            if path.endswith(".html"):
                text=html.unescape(re.sub(r"<[^>]+>", "", text))
            for op,name,kind in re.findall(r"ros2\s+(service\s+call|topic\s+(?:pub|echo))\s+(/[\w/]+)\s+(\w+/(?:msg/|srv/)?\w+)",text):
                operation={"call":"client","pub":"publisher","echo":"subscription"}[op.split()[-1]]
                if kind.count("/")==1:
                    package,local=kind.split("/")
                    kind=package+("/srv/" if operation=="client" else "/msg/")+local
                if operation!="client" or kind in services:
                    yield name,kind,operation
        elif "/extra/" in path and path.endswith(".py"):
            text=archive.read(path).decode("utf-8-sig")
            # The vendor's RC proxy supplies this service with a relative name in
            # the default namespace. Match the explicit source literal to its IDL.
            for local in re.findall(r"""["']/?aimdk_5Fmsgs/srv/(\w+)["']""",text):
                kind=f"aimdk_msgs/srv/{local}"
                if kind in services:
                    yield "/aimdk_5Fmsgs/srv/"+local,kind,"service"


def import_release(archive, share, upstream):
    records, services, origins = {}, {}, {}
    vendor_files = set()
    for path in archive.namelist():
        if "/src/aimdk_msgs/interface/" not in path or not path.endswith((".msg", ".srv", ".action")):
            continue
        file = PurePosixPath(path)
        if file.name in vendor_files:
            raise ValueError(f"duplicate exported file {file.name}")
        vendor_files.add(file.name)
        kind = file.suffix[1:]
        ident = f"aimdk_msgs/{kind}/{file.stem}"
        raw = archive.read(path)
        parts = fields(raw.decode("utf-8-sig"), "aimdk_msgs")
        origins[ident] = {"path": path.split("/src/",1)[1], "sha256": digest(raw)}
        if kind == "msg" and len(parts) == 1:
            records[ident] = parts[0]
        elif kind == "srv" and len(parts) == 2:
            ids = [ident + suffix for suffix in ("_Request", "_Response")]
            services[ident] = ids
            records.update(zip(ids, parts))
        else:
            raise ValueError(f"unsupported definition {path}")
    indices = [p for p in archive.namelist() if "/prebuilt_aarch64/" in p and p.endswith("/rosidl_interfaces/aimdk_msgs")]
    if indices:
        exported = {PurePosixPath(i).name for i in archive.read(indices[0]).decode().splitlines() if i.endswith((".msg",".srv",".action"))}
        generated = {PurePosixPath(part).name + ".msg" for pair in services.values() for part in pair}
        if (exported - generated) != vendor_files or not generated <= exported:
            raise ValueError(f"source/ament mismatch: {exported ^ (vendor_files | generated)}")

    endpoints = document_endpoints(archive)
    for endpoint in endpoints:
        name = endpoint["type"]
        kind = "srv" if endpoint["kind"] == "service" else "msg"
        if name.count("/") == 1:
            pkg, local = name.split("/")
            name = f"{pkg}/{kind}/{local}"
        elif "/" not in name:
            pkg = "aimdk_msgs"
            if f"{pkg}/{kind}/{name}" not in origins:
                pkg = "sensor_msgs" if name in SENSOR else STANDARD.get(name, pkg)
            name = f"{pkg}/{kind}/{name}"
        endpoint["type"] = name
    for name, cls, op in sorted(set(examples(archive)) | set(manual_examples(archive,services))):
        endpoint = next((e for e in endpoints if e["name"] == name and e["type"] == cls), None)
        if endpoint is None:
            endpoint = dict(name=name,type=cls,kind="service" if "/srv/" in cls else "topic")
            endpoints.append(endpoint)
        endpoint.setdefault("example_operations", []).append(op)
    missing=set(services)-{e["type"] for e in endpoints if e["kind"]=="service"}
    if missing:
        raise ValueError(f"exported services without a verified ROS endpoint: {sorted(missing)}")
    pending = set(records) | {e["type"] for e in endpoints if e["kind"] == "topic"}
    seen = set()
    while pending:
        key = pending.pop()
        if key in seen:
            continue
        seen.add(key)
        if key not in records:
            pkg, kind, local = key.split("/")
            dep = share/pkg/kind/(local+".msg")
            if pkg == "grid_map_msgs":
                dep = upstream/pkg/kind/(local+".msg")
            if pkg == "aimdk_msgs" or not dep.is_file():
                raise ValueError(f"missing documented type {key}")
            raw = dep.read_bytes()
            records[key], = fields(raw.decode(), pkg)
            origins[key] = {"path": f"{pkg}/{kind}/{local}.msg", "sha256": digest(raw)}
            if pkg == "grid_map_msgs":
                origins[key]["revision"] = json.loads((upstream/"grid-map-revision.json").read_text())["sha"]
        pending.update(f[1] for f in records[key]["fields"] if f[1] not in PRIMITIVES)
    for key, record in records.items():
        for _, dep, _, _ in record["fields"]:
            if dep not in records and dep not in PRIMITIVES:
                raise ValueError(f"{key}: missing dependency {dep}")
    for endpoint in endpoints:
        endpoint["schema_available"] = endpoint["type"] in records or endpoint["type"] in services
        if not endpoint["schema_available"]:
            raise ValueError(f"unresolved endpoint {endpoint}")
    # These four concrete values are specified in the HAL joint interface table.
    expanded = []
    for endpoint in endpoints:
        if endpoint["name"] in ("/aima/hal/joint/*/command", "/aima/hal/joint/*/state"):
            for unit in ("head","arm","waist","leg"):
                copy = dict(endpoint, name=endpoint["name"].replace("*",unit))
                if copy["name"].endswith("/state") and "1.1.0" in archive.filename:
                    copy["rate"] = "333Hz" if unit=="head" else "500Hz"
                expanded.append(copy)
        else:
            expanded.append(endpoint)
    endpoints = expanded
    return dict(records=records,services=services,sources=origins,endpoints=sorted(endpoints,key=lambda e:(e["name"],e["type"])))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("upstream", type=Path)
    p.add_argument("ros_share", type=Path)
    p.add_argument("output", type=Path)
    args = p.parse_args()
    releases = {}
    for entry in json.loads((args.upstream/"sdk-downloads.json").read_text()):
        if entry["group"] != "sdk":
            continue
        version = entry["label"].split(" v")[1]
        path = args.upstream/("aimdk-"+version+".zip")
        if path.stat().st_size != entry["size"]:
            raise ValueError(f"incomplete release {version}")
        with ZipFile(path) as archive:
            item = import_release(archive, args.ros_share, args.upstream)
        with path.open("rb") as stream:
            hash_ = hashlib.sha256()
            for block in iter(lambda: stream.read(1 << 20), b""):
                hash_.update(block)
        item["archive"] = dict(url="https://x2-aimdk.agibot.com"+entry["src"],sha256=hash_.hexdigest(),bytes=entry["size"])
        releases[version] = item
    args.output.write_text(json.dumps(dict(platform="agibot",product="X2 AimDK",default="1.0.0",releases=releases),
                                      ensure_ascii=False,sort_keys=True,separators=(",",":"))+"\n")


if __name__ == "__main__":
    main()
