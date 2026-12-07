"""Regenerate the sealed VM tables, attachment contracts and SDK identifiers from the pinned inventory."""
from pathlib import Path
import argparse,hashlib,json,struct,re
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SDK=HERE.parents[1]
RUNTIME=ROOT/("runtime" if (ROOT/"runtime/src/uwvm2").is_dir() else "uwvm2-ros")
DEPLOYER=ROOT/("deployer" if (ROOT/"deployer/src").is_dir() else "wros-deployer")
SCENE=RUNTIME/"src/uwvm2/imported/ros/scene"
DEFAULT="ros2-jazzy@0.2.6"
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
        zero={}
        def empty_ros1(name):
            if name not in zero:
                zero[name]=False
                zero[name]=all(t in rel["records"] and count>=0 and empty_ros1(t) for _,t,count,_ in rel["records"][name]["fields"])
            return zero[name]
        for name in names:
            rec=rel["records"].get(name)
            if rec is None:rows.append((0,0));continue
            layout=tuple((index["int8" if t=="byte" and rel["ros"]==1 else t],count,bound or 0) for _,t,count,bound in rec["fields"])
            if rel["ros"]==1 and empty_ros1(name):rows.append((65535,1));continue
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
            route["sha256"]=digest(encoded(["u2rosv2.kinova.v1",revision,route]));routes[key]=route
    def pairs(rows):return ",".join("{"+",".join(map(str,row))+"}" for row in rows)
    (SCENE/"platform_kinova_tables.inc").write_text("inline constexpr unsigned ids[]={"+",".join(hex(fnv(n))+"u" for n in names)+"};\ninline constexpr agibot::field members[]={"+pairs(fields)+"};\ninline constexpr agibot::plan schemas[]["+str(len(names))+"]={"+",\n".join("{"+pairs(row)+"}" for row in plans)+"};\n")
    (SCENE/"platform_kinova_profile_index.inc").write_text(",".join(map(str,sorted(range(len(profiles)),key=lambda i:fnv(profiles[i]))))+"\n")
    assert len(profiles)<65536 and len(routes)<65536 and len(fields)<65535
    (SCENE/"platform_kinova_profiles.inc").write_text("".join('{"%s",0x%xu,0x%xu,%du},\n'%(p,fnv(p),sum(int(v)<<s for v,s in zip(releases[p]["version"].split("."),(16,8,0))),releases[p]["ros"]) for p in profiles))
    cpp=[];rust=[];keys=[]
    for k,r in sorted(routes.items()):
        d=bytes.fromhex(r["sha256"]);keys.append(struct.unpack("<4Q",d));op=r["role"]
        vals=(fnv(r["version"]),{"read":0,"publish":1,"call":2}[op],fnv(r["request"]) if r["request"] else 0,fnv(r["response"]) if r["response"] else 0)
        cpp.append("{{"+",".join(hex(n)+"ULL" for n in struct.unpack("<4Q",d))+"},"+",".join(hex(v)+"u" for v in vals)+","+str(r["motion"]).lower()+",platform_extensions::platform_id::kinova,-1},")
        rust.append('Route { key: "%s", operation: "kinova.%s", digest: [%s] },'%(k,op,",".join(map(str,d))))
    by_digest=sorted(range(len(cpp)),key=lambda i:keys[i])
    (SCENE/"platform_kinova_digest_index.inc").write_text(",".join(map(str,by_digest))+"\n")
    (SCENE/"platform_kinova_routes.inc").write_text("\n".join(cpp)+"\n")
    (RUNTIME/"tools/ros_scene/kinova_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (DEPLOYER/"src/kinova_routes.rs").write_text("pub const KINOVA_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\npub const KINOVA_ROUTES: &[Route] = &[\n"+"\n".join(rust)+"\n];\n")
    write_json(HERE/"catalog.json",dict(default=DEFAULT,releases=releases));write_json(HERE/"routes.json",routes)
    p=SDK/"include/u2rosv2/platform/kinova/c/uwrosv2/kinova/types.h"
    p.write_text("#pragma once\n"+"".join("#define U2ROS_KINOVA_"+re.sub(r"[^\w]","_",k)+" "+hex(fnv(k))+"u\n" for k in profiles+names))
    cfg=json.loads((HERE/"platform.json").read_bytes());cfg["extension"]=dict(module="uwvm_ros_v2.platform_extension.kinova.v1",default=DEFAULT,profiles=profiles,imports="version profile wire.encode wire.decode feedback.submit feedback.take command.submit command.result".split());(HERE/"platform.json").write_text(json.dumps(cfg,indent=2)+"\n")
def emit_protobuf(data):
    defs=[];fields=[];handles=[];layouts={}
    for ver,row in sorted(data.items()):
        ordered=sorted(row['messages']);index={n:i+len(defs) for i,n in enumerate(ordered)};profile=fnv('kortex@'+ver)
        for name in ordered:
            ff=tuple((f[1],index[f[4]] if f[2]==11 else 0,f[2],f[3]==3) for f in sorted(row['messages'][name],key=lambda x:x[1]))
            if ff not in layouts:layouts[ff]=len(fields);fields.extend(ff)
            defs.append((layouts[ff],len(ff)));handles.append((profile,fnv("kortex/proto/"+name),index[name]))
    assert len(defs)<65536
    def table(t,n,rows):
        return 'inline constexpr '+t+' '+n+'[]={\n'+''.join('{'+','.join(('1' if x else '0') if isinstance(x,bool) else str(x)+'u' for x in row)+'},\n' for row in rows)+'};\n'
    (SCENE/'platform_kinova_proto.inc').write_text(table('field','members',fields)+table('definition','definitions',defs)+table('entry','messages',sorted(handles)))
if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runtime",type=Path,default=RUNTIME)
    parser.add_argument("--deployer",type=Path,default=DEPLOYER)
    options=parser.parse_args()
    RUNTIME=options.runtime;DEPLOYER=options.deployer
    SCENE=RUNTIME/"src/uwvm2/imported/ros/scene"
    emit_protobuf(json.loads((HERE/"native_api.json").read_bytes()))
    rows=json.loads((HERE/"contracts.json").read_bytes())
    emit({k:release(v) for k,v in rows.items()})
