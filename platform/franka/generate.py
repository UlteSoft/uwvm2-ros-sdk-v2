"""Regenerate the sealed VM tables, attachment contracts and SDK identifiers from the pinned inventory."""
from pathlib import Path
import hashlib,json,struct,re
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SCENE=ROOT/"runtime/src/uwvm2/imported/ros/scene"
DEFAULT="ros2@3.6.1"
PRIM="bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
def fnv(text):
    value=2166136261
    for byte in text.encode("ascii"):value=((value^byte)*16777619)&0xffffffff
    return value
def digest(value):return hashlib.sha256(value).hexdigest()
def encoded(value):return json.dumps(value,sort_keys=True,separators=(",",":")).encode()
def write_json(path,obj):path.write_bytes(encoded(obj)+b"\n")
def release(row):
    records={}
    for name,(body,source,checksum) in row["raw"].items():
        pkg=name.split("/")[0];fields=[];constants={}
        for line in body.splitlines():
            line=line.partition("#")[0].strip()
            if not line:continue
            token,rest=line.split(None,1)
            if re.match(r"^\w+\s*=",rest):
                field,_,val=rest.partition("=");constants[field.strip()]=[token,val.strip()];continue
            bound=None
            if token.startswith("string<="):
                match=re.fullmatch(r"string<=(\d+)(.*)",token)
                bound=int(match[1]);token="string"+match[2]
            m=re.fullmatch(r"([\w/]+)(?:\[((?:<=)?\d*)\])?",token)
            if not m:raise ValueError((name,token))
            kind,n=m.groups();count=0 if n is None else -1-int(n[2:]) if n.startswith("<=") else int(n) if n else -1
            if kind in ("time","duration"):kind="builtin_interfaces/msg/"+kind.title()
            elif kind=="Header":kind="std_msgs/msg/Header"
            elif kind not in PRIM:
                if "/" not in kind:kind=pkg+"/msg/"+kind
                elif kind.count("/")==1:kind=kind.replace("/","/msg/")
            fields.append([rest.split()[0],kind,count,bound])
        records[name]=dict(fields=fields,constants=constants,source=source,source_sha256=checksum)
    return {**{k:v for k,v in row.items() if k!="raw"},"records":records,"actions":row.get("actions",{})}

def emit(releases):
    profiles=sorted(releases);names=sorted({t for r in releases.values() for t in r["records"]},key=fnv)
    assert len({fnv(n) for n in names})==len(names)
    index={name:i for i,name in enumerate(PRIM+names)}
    fields=[];offsets={};plans=[];routes={}
    for profile in profiles:
        rel=releases[profile];rows=[];revision=digest(encoded(rel))
        for name in names:
            rec=rel["records"].get(name)
            if rec is None:rows.append((0,0));continue
            layout=tuple((index["int8" if t=="byte" and rel["ros"]==1 else t],count,bound or 0) for _,t,count,bound in rec["fields"])
            if not layout and rel["ros"]==1:rows.append((65535,1));continue
            layout=layout or ((index["uint8"],0,0),)
            if layout not in offsets:offsets[layout]=len(fields);fields.extend(layout)
            rows.append((offsets[layout],len(layout)))
        plans.append(rows)
        collisions={}
        for e in rel["endpoints"]:
            key=(e["name"],e["role"]);collisions[key]=collisions.get(key,0)+1
        for e in rel["endpoints"]:
            name=e["name"];role=e["role"];t=e["type"]
            key=profile+":"+role+":"+name
            if collisions[name,role]>1:key+="@"+t.replace("/",".")
            if key in routes:raise ValueError(key)
            sides=rel["services"].get(t,[t])
            policy=e.get("access","observe" if role=="read" else "interlocked")
            if e.get("site_bound") or e.get("site_message"):policy="operator"
            route=dict(version=profile,role=role,type=t,endpoint=name,request=sides[0] if role!="read" else None,
                response=sides[-1] if role!="publish" else None,absolute=e["absolute"],qos=e["qos"],domain=e["domain"],policy=policy,
                requires_interlock=role!="read" and policy!="observe",motion=role!="read" and policy!="observe",site_only=e.get("site_only",False),site_bound=e.get("site_bound",False),native_type=e.get("native_type",t),transport="ros"+str(rel["ros"]))
            for field in ("namespace_mode","review_request"):
                if field in e:route[field]=e[field]
            if "native" in e:route.update(native=e["native"],transport=e["native"]["protocol"])
            if "site_message" in e:route["site_message"]=e["site_message"]
            route["sha256"]=digest(encoded(["u2rosv2.franka.v1",revision,route]));routes[key]=route
    def pairs(rows):return ",".join("{"+",".join(map(str,row))+"}" for row in rows)
    (SCENE/"platform_franka_tables.inc").write_text("inline constexpr unsigned ids[]={"+",".join(hex(fnv(n))+"u" for n in names)+"};\ninline constexpr agibot::field members[]={"+pairs(fields)+"};\ninline constexpr agibot::plan schemas[]["+str(len(names))+"]={"+",\n".join("{"+pairs(row)+"}" for row in plans)+"};\n")
    (SCENE/"platform_franka_profiles.inc").write_text("".join('{"%s",0x%xu,0x%xu,%du},\n'%(p,fnv(p),sum(int(v)<<s for v,s in zip(releases[p]["version"].split("."),(16,8,0))),releases[p]["ros"]) for p in profiles))
    guards={}
    for profile,rel in releases.items():
        def guard(key,shape):
            guards.setdefault(key,{}).setdefault(shape,set()).add(profile)
        def geometry(fields):
            if not fields or fields[0][0] not in ("O_T_EE","O_dP_EE"):return 0
            return (1 if fields[0][0]=="O_T_EE" else 0) | (2 if any(f[0]=="elbow" for f in fields) else 0)
        for t,rec in rel["records"].items():
            if t.split("/",1)[0] in ("franka_fci","franka_python") and t.rsplit("/",1)[-1] in ("CartesianPose","CartesianVelocities"):guard(t,geometry(rec["fields"]))
        for e in rel["endpoints"]:
            m=e.get("native",{});name=m.get("method")
            if not m.get("parameters") or not e["type"] in rel["services"]:continue
            req=rel["services"][e["type"]][0];fields=rel["records"][req]["fields"]
            if name in ("writeOnce","write_once") and fields and fields[0][1] in rel["records"]:guard(req,geometry(rel["records"][fields[0][1]]["fields"]))
            if name in ("setEE","setK","set_ee","set_k") and fields and fields[0][1:3]==["float64",16]:guard(req,1)
    direct=[]
    for key,variants in sorted(guards.items()):
        valid={shape:profiles for shape,profiles in variants.items() if shape}
        if not valid:continue
        direct.append("case 0x%xu: switch(profile) {"%fnv(key))
        for shape,profs in sorted(valid.items()):direct.append("".join("case 0x%xu:"%fnv(p) for p in sorted(profs))+"return %du;"%shape)
        direct.append("default: return 0; }")
    (SCENE/"platform_franka_geometry.inc").write_text("\n".join(direct)+"\n")
    (SCENE/"platform_franka_profile_index.inc").write_text(",".join(map(str,sorted(range(len(profiles)),key=lambda i:fnv(profiles[i]))))+"\n")
    real_time={}
    for profile,rel in releases.items():
        if rel["repo"]!="libfranka":continue
        for e in rel["endpoints"]:
            m=e.get("native",{});name=m.get("method")
            if m.get("owner")!="franka" or name not in ("lowpassFilter","MotionFinished","isValidElbow","isHomogeneousTransformation","limitRate"):continue
            req=rel["services"][e["type"]][0]
            if name=="MotionFinished":
                record_type=rel["records"][req]["fields"][0][1];fields=rel["records"][record_type]["fields"]
                if not fields or fields[-1][:2]!=["motion_finished","bool"] or any(k!="float64" or n<=0 for _,k,n,_ in fields[:-1]):continue
                length=sum(f[2]*8 for f in fields[:-1])+1;op=(4,length,length)
            elif name=="limitRate":
                if len(m["parameters"])!=3 or not all("array<double, 7>" in p["type"] for p in m["parameters"]):continue
                op=(5,168,56)
            else:op={"lowpassFilter":(1,32,8),"isValidElbow":(2,16,1),"isHomogeneousTransformation":(3,128,1)}[name]
            real_time.setdefault(req,{}).setdefault(op,[]).append(profile)
    direct=[]
    for t,variants in sorted(real_time.items()):
        direct.append("case 0x%xu: switch(profile) {"%fnv(t))
        for op,selected in variants.items():
            direct.append("".join("case 0x%xu:"%fnv(p) for p in selected)+" return {%du,%du,%du};"%op)
        direct.append("default: return {}; }")
    (SCENE/"platform_franka_rt.inc").write_text("\n".join(direct)+"\n")
    cpp=[];rust=[];keys=[]
    for k,r in sorted(routes.items()):
        d=bytes.fromhex(r["sha256"]);keys.append(struct.unpack("<4Q",d));op=r["role"]
        vals=(fnv(r["version"]),{"read":0,"publish":1,"call":2}[op],fnv(r["request"]) if r["request"] else 0,fnv(r["response"]) if r["response"] else 0)
        cpp.append("{{"+",".join(hex(n)+"ULL" for n in struct.unpack("<4Q",d))+"},"+",".join(hex(v)+"u" for v in vals)+","+str(r["motion"]).lower()+",platform_extensions::platform_id::franka,-1},")
        rust.append('Route { key: "%s", operation: "franka.%s", digest: [%s] },'%(k,op,",".join(map(str,d))))
    by_digest=sorted(range(len(cpp)),key=lambda i:keys[i])
    (SCENE/"platform_franka_digest_index.inc").write_text(",".join(map(str,by_digest))+"\n")
    (SCENE/"platform_franka_routes.inc").write_text("\n".join(cpp)+"\n")
    (ROOT/"runtime/tools/ros_scene/franka_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (ROOT/"deployer/src/franka_routes.rs").write_text("pub const FRANKA_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\npub const FRANKA_ROUTES: &[Route] = &[\n"+"\n".join(rust)+"\n];\n")
    write_json(HERE/"catalog.json",dict(default=DEFAULT,releases=releases));write_json(HERE/"routes.json",routes)
    p=ROOT/"sdk/include/u2rosv2/platform/franka/c/uwrosv2/franka/types.h"
    p.write_text("#pragma once\n"+"".join("#define U2ROS_FRANKA_"+re.sub(r"[^\w]","_",k)+" "+hex(fnv(k))+"u\n" for k in profiles+names))
    cfg=json.loads((HERE/"platform.json").read_bytes());cfg["extension"]=dict(module="uwvm_ros_v2.platform_extension.franka.v1",default=DEFAULT,profiles=profiles,imports="version profile wire.encode wire.decode rt.compute rt.validate feedback.submit feedback.take command.submit command.result".split());(HERE/"platform.json").write_text(json.dumps(cfg,indent=2)+"\n")
if __name__=="__main__":
    rows=json.loads((HERE/"contracts.json").read_bytes())
    emit(rows)
