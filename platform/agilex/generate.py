"""Build AgileX chassis contracts from pinned vendor checkouts and installed ROS definitions."""
import argparse
import hashlib
import json
import re
import struct
import xml.etree.ElementTree as ET
from pathlib import Path

SCOUT_DEFAULT = "scout_ros@0.3.3"
PRODUCTS = ("scout_ros", "scout_ros2", "scout_mini_omni_ros", "hunter_ros", "hunter_ros2",
            "bunker_ros", "bunker_ros2", "ranger_ros", "ranger_ros2", "tracer_ros",
            "tracer_ros2", "titan_ros", "limo_ros", "limo_ros2")
PRIMITIVES = "bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
BINDING = re.compile(r'\b(advertise|create_publisher|subscribe|create_subscription)\s*<([\w:]+)>\s*\(\s*("[/\w]+"|\w+)')
DEFAULT_TOPIC = {'odom_frame_':'odom', 'odom_topic_name_':'odom'}


def type_id(name):
    h = 2166136261
    for ch in name.encode("ascii"):
        h = ((h ^ ch) * 16777619) & 0xffffffff
    return h


def collect(source, ros, repo, revision):
    package = repo.split("_ros")[0] + "_base"
    folder = next(source.rglob(package + "/package.xml")).parent
    release = ET.parse(folder/"package.xml").findtext("version")
    generation = 2 if repo.endswith("ros2") else 1
    registry = {}
    for xml in sorted(source.rglob("package.xml")):
        for f in sorted((xml.parent/"msg").glob("*.msg")):
            registry[ET.parse(xml).findtext("name")+"/msg/"+f.stem] = f
    records, endpoints, services, service_parts = {}, {}, {}, {}
    for xml in sorted(source.rglob("package.xml")):
        for srv in sorted((xml.parent/"srv").glob("*.srv")):
            name=ET.parse(xml).findtext("name")+"/srv/"+srv.stem
            sides=re.split(rb'(?m)^---[ \t]*\r?$',srv.read_bytes())
            if len(sides)!=2:raise ValueError(srv)
            keys=[name+"_Request",name+"_Response"]
            services[name]=keys
            service_parts.update(zip(keys,sides))
    def record(name):
        if name in records: return
        pkg, _, typ = name.split("/")
        f = registry.get(name, ros/pkg/"msg"/(typ+".msg"))
        if name in service_parts:
            raw=service_parts[name]
        elif generation==1 and pkg=="builtin_interfaces" and typ in ("Time","Duration"):
            raw = ("uint32 secs\nuint32 nsecs\n" if typ=="Time" else "int32 secs\nint32 nsecs\n").encode()
        else:
            raw = f.read_bytes()
        fields, constants = [], {}
        for line in raw.decode().splitlines():
            line = line.partition("#")[0].strip()
            if not line: continue
            token, member = line.split(None,1)
            if "=" in member:
                k, _, v = member.partition("=")
                constants[k.strip()] = [token,v.strip()]
                continue
            member = member.split()[0]
            match = re.fullmatch(r'([\w/]+)(?:\[(\d*)\])?',token)
            if not match: raise ValueError((name,token))
            kind, count = match.groups()
            count = 0 if count is None else int(count) if count else -1
            if kind in ("time","duration"): kind = "builtin_interfaces/msg/"+kind.title()
            elif kind=="Header": kind="std_msgs/msg/Header"
            elif kind not in PRIMITIVES:
                parts=kind.split("/")
                if len(parts)==1: kind=pkg+"/msg/"+kind
                elif len(parts)==2: kind=parts[0]+"/msg/"+parts[1]
            fields.append([member,kind,count,None])
        records[name] = dict(fields=fields,constants=constants,source_sha256=hashlib.sha256(raw).hexdigest())
        for _,kind,_,_ in fields:
            if kind not in PRIMITIVES: record(kind)
    def bind(role, topic, typ, path):
        name = "/" + topic.lstrip("/")
        item = dict(name=name,type=typ,role=role,source=str(path.relative_to(source)))
        existing=endpoints.setdefault((name,role),item)
        if existing["type"]!=typ: raise ValueError((repo,item,existing))
        for side in services.get(typ,[typ]): record(side)
    for f in sorted(folder.rglob("*")):
        if f.suffix not in (".cpp",".hpp",".h",".cc"): continue
        body=re.sub(r'/\*.*?\*/|//[^\n]*', '', f.read_text(errors="strict"), flags=re.S)
        for operation,typ,topic in BINDING.findall(body):
            typ = typ.replace("::msg::","/msg/").replace("::","/msg/")
            topic = topic.strip('"') if topic.startswith('"') else DEFAULT_TOPIC[topic]
            bind("read" if operation in ("advertise","create_publisher") else "publish",topic,typ,f)
        for service in re.finditer(r'advertiseService\s*\(\s*"(/[\w/]+|\w+)"\s*,\s*&[\w:]+::(\w+)',body):
            topic,callback=service.groups()
            declaration=re.search(r'::'+callback+r'\s*\(\s*(\w+)::(\w+)::Request\s*&',body)
            if declaration is None: raise ValueError((repo,callback))
            pkg,typ=declaration.groups()
            bind("call",topic,pkg+"/srv/"+typ,f)
        if "sendTransform(" in body: bind("read","tf","tf2_msgs/msg/TFMessage",f)
        if repo=="scout_mini_omni_ros" and 'subscribe("/cmd_vel_raw"' in body:
            assert "geometry_msgs::TwistStamped msg" in body
            bind("publish","/cmd_vel_raw","geometry_msgs/msg/TwistStamped",f)
    for name in sorted(set(registry)|set(service_parts)): record(name)
    assert endpoints and any(k==("/cmd_vel","publish") for k in endpoints), repo
    return repo+"@"+release,dict(repo=repo,revision=revision,version=release,ros=generation,
            records=records,endpoints=list(endpoints.values()),services=services)


def generate(root, upstream, ros1, ros2):
    dest=root/"sdk/platform/agilex"
    scene=root/"runtime/src/uwvm2/imported/ros/scene"
    revisions=json.loads((upstream/"revisions.json").read_text())
    releases=dict(collect(upstream/p,ros2 if p.endswith("ros2") else ros1,p,revisions[p]["revision"]) for p in PRODUCTS)
    assert releases[SCOUT_DEFAULT]["revision"]=="01e07881cdc566c3a657e288c59a75577992d13e"
    keys=sorted({k for r in releases.values() for k in r["records"]},key=type_id)
    profiles=sorted(releases)
    assert len({type_id(k) for k in keys})==len(keys)
    assert len({type_id(p) for p in profiles})==len(profiles)
    idx={k:i for i,k in enumerate(PRIMITIVES+keys)}
    offsets,rows,routes={}, [], {}
    all_fields=[]
    for profile in profiles:
        item=releases[profile]
        row=[]
        for name in keys:
            if name not in item["records"]:
                row.append((0,0))
                continue
            shape=tuple((idx[kind],n) for _,kind,n,_ in item["records"][name]["fields"])
            if not shape: raise ValueError(("unexpected empty chassis message",name))
            if shape not in offsets:
                offsets[shape]=len(all_fields)
                all_fields.extend(shape)
            row.append((offsets[shape],len(shape)))
        rows.append(row)
        for e in item["endpoints"]:
            typ,role,name=e["type"],e["role"],e["name"]
            key=f"{profile}:{role}:{name}"
            # Bind the nested standard types as well as the vendor's precise revision.
            def definition(t):
                rec=item["records"][t]
                return [t,rec["source_sha256"],[definition(k) for _,k,_,_ in rec["fields"] if k not in PRIMITIVES]]
            sides=item["services"].get(typ,[typ])
            shape=[definition(k) for k in sides] if role=="call" else definition(typ)
            material=json.dumps(["u2rosv2.agilex.v1",item["revision"],key,typ,shape],separators=(",",":"))
            motion=role=="publish" and name in ("/cmd_vel","/cmd_vel_raw") or role=="call" and name=="/parking_service"
            routes[key]=dict(version=profile,role=role,endpoint=name,type=typ,
                request=sides[0] if role!="read" else None,response=sides[-1] if role!="publish" else None,
                sha256=hashlib.sha256(material.encode()).hexdigest(),motion=motion,requires_interlock=motion)
    def write_json(name,obj):
        (dest/name).write_text(json.dumps(obj,sort_keys=True,separators=(",",":"))+"\n")
    write_json("catalog.json",{"default":SCOUT_DEFAULT,"releases":releases})
    write_json("routes.json",routes)
    pairs=lambda x:",".join("{%d,%d}"%p for p in x)
    assert len(all_fields)<65536
    (scene/"platform_agilex_tables.inc").write_text("// Generated by agilex/generate.py.\n"
        +"inline constexpr agibot::field members[]={"+pairs(all_fields)+"};\n"
        +"inline constexpr unsigned ids[]={"+",".join(hex(type_id(k))+"u" for k in keys)+"};\n"
        +f"inline constexpr agibot::plan schemas[][{len(keys)}]={{\n"
        +",\n".join("{"+pairs(r)+"}" for r in rows)+"\n};\n")
    (scene/"platform_agilex_profiles.inc").write_text("".join(
        '{"%s",0x%xu,0x%xu,%du},\n'%(p,type_id(p),sum(int(v)<<s for v,s in zip(releases[p]["version"].split("."),(16,8,0))),releases[p]["ros"]) for p in profiles))
    rust = []; cpp=[]
    for key,r in sorted(routes.items()):
        dig=bytes.fromhex(r["sha256"])
        rust.append('    Route { key: "%s", operation: "agilex.%s", digest: [%s] },'%(key,r["role"],",".join(map(str,dig))))
        cpp.append("{{"+",".join(hex(w)+"ULL" for w in struct.unpack("<4Q",dig))+"},"
                   +",".join(hex(v)+"u" for v in (type_id(r["version"]),{"read":0,"publish":1,"call":2}[r["role"]],type_id(r["request"]) if r["request"] else 0,type_id(r["response"]) if r["response"] else 0))
                   +","+str(r["motion"]).lower()+",platform_extensions::platform_id::agilex},")
    (scene/"platform_agilex_routes.inc").write_text("\n".join(cpp)+"\n")
    (root/"runtime/tools/ros_scene/agilex_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (root/"deployer/src/agilex_routes.rs").write_text("pub const AGILEX_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\n"
        +"pub const AGILEX_ROUTES: &[Route] = &[\n"+"\n".join(rust)+"\n];\n")
    hdr=root/"sdk/include/u2rosv2/platform/agilex/c/uwrosv2/agilex/types.h"
    hdr.parent.mkdir(parents=True,exist_ok=True)
    hdr.write_text("#pragma once\n"+"".join("#define U2ROS_AGILEX_"+re.sub(r"[^\w]","_",k)+" "+hex(type_id(k))+"u\n" for k in keys+profiles))
    print(len(releases),"profiles",len(routes),"routes",len(keys),"type IDs",sum(len(r["records"]) for r in releases.values()),"profile types")


if __name__=="__main__":
    cli=argparse.ArgumentParser()
    for p in ("root","upstream","ros1","ros2"): cli.add_argument(p,type=Path)
    a=cli.parse_args()
    generate(a.root,a.upstream,a.ros1,a.ros2)
