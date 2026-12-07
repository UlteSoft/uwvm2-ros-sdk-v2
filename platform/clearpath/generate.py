"""Generate pinned Clearpath ROS layouts, driver contracts and language type identifiers."""
import argparse
import hashlib
import json
import re
import struct
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
UP=ROOT/"upstream"
SCENE=ROOT/"runtime/src/uwvm2/imported/ros/scene"
DEFAULT="jazzy@2.7.0"
PRIM="bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
MSG_REPO="clearpathrobotics/clearpath_msgs"
PROFILES={
    "noetic@0.10.0":(1,"noetic",["noetic","legacy-docking"],MSG_REPO,"c17b52e7ba7061310493b43d5b1cd4ffd33cc9b6"),
    "outdoornav-noetic@0.14.0":(1,"noetic",["noetic14","legacy-docking"],MSG_REPO,"7037684681fcb6bfe4ef77f53a0e5ec5eced1831"),
    "humble@1.0.1":(2,"humble",["humble"],MSG_REPO,"37d701812e9980b4722664d4ada2f484bd36af93"),
    DEFAULT:(2,"jazzy",["jazzy"],MSG_REPO,"6d974a3e59b793269b1c512d1ade8776c9383902"),
    "outdoornav@2.3.0":(2,"outdoornav",["outdoornav/clearpath_outdoornav_msgs","jazzy","onav/clearpath_outdoornav_msgs"],"cpr-application/clearpath_outdoornav","29fa5f0b72fa409b96eb873f009d4e8ecb354df7"),
    "clearpath-api@1.3.8":(2,"indoor",["indoor/bundle"],"Clearpath stable/ubuntu, focal","d2644eaf4615b3f4ad4766957273ba72b18a8e3134a564abb1946089b8b21967")}
def fnv(text):
    value=2166136261
    for byte in text.encode("ascii"):value=((value^byte)*16777619)&0xffffffff
    return value
def digest(value):return hashlib.sha256(value).hexdigest()
def encoded(value):return json.dumps(value,sort_keys=True,separators=(",",":")).encode()
def write_json(path,obj):path.write_bytes(encoded(obj)+b"\n")
def release(profile,share,registry,missing):
    g,area,folders,repo,revision=PROFILES[profile]
    raw={};services={};actions={};records={};endpoints={};sources={}

    def save(name,b,path):
        raw[name]=b;sources[name]=path
    def service(name,request,response,path):
        keys=[name+"_Request",name+"_Response"]
        services[name]=keys
        for k,b in zip(keys,(request,response)):save(k,b,path)
    def action(pkg,typ,bodies,path):
        A=pkg+"/action/"+typ;M=pkg+"/msg/"+typ
        goal,result,feedback=bodies
        if g==1:
            for suffix,b in zip(("Goal","Result","Feedback"),bodies):save(M+suffix,b,path)
            for kind,header in [("Goal","actionlib_msgs/GoalID goal_id"),("Feedback","actionlib_msgs/GoalStatus status"),("Result","actionlib_msgs/GoalStatus status")]:
                save(M+"Action"+kind,("Header header\n"+header+"\n"+typ+kind+" "+kind.lower()).encode(),path)
            save(M+"Action",("\n".join(typ+"Action"+k+" action_"+k.lower() for k in ("Goal","Result","Feedback"))).encode(),path)
            actions[A]=[(x,role,t) for x,role,t in [("goal","publish",M+"ActionGoal"),("cancel","publish","actionlib_msgs/msg/GoalID"),("status","read","actionlib_msgs/msg/GoalStatusArray"),("feedback","read",M+"ActionFeedback"),("result","read",M+"ActionResult")]]
        else:
            for suffix,b in zip(("_Goal","_Result","_Feedback"),bodies):save(A+suffix,b,path)
            def msg(text):return text.replace("$",A).encode()
            service(A+"_SendGoal",msg("unique_identifier_msgs/UUID goal_id\n$_Goal goal"),msg("bool accepted\nbuiltin_interfaces/Time stamp"),path)
            service(A+"_GetResult",msg("unique_identifier_msgs/UUID goal_id"),msg("int8 status\n$_Result result"),path)
            save(A+"_FeedbackMessage",msg("unique_identifier_msgs/UUID goal_id\n$_Feedback feedback"),path)
            actions[A]=[("_action/send_goal","call",A+"_SendGoal"),("_action/get_result","call",A+"_GetResult"),("_action/cancel_goal","call","action_msgs/srv/CancelGoal"),("_action/feedback","read",A+"_FeedbackMessage"),("_action/status","read","action_msgs/msg/GoalStatusArray")]
    def split(b):return re.split(rb"(?m)^---+[ \t]*\r?$",b)
    deps=[UP/("wireless1" if g==1 else "wireless2")]
    if g==2:deps.append(UP/("control-humble" if area=="humble" else "control-jazzy"))
    builtin={}
    for parent in deps:
        for xml in parent.rglob("package.xml"):
            for ext in ("msg","srv","action"):
                for f in (xml.parent/ext).glob("*."+ext):builtin[xml.parent.name+"/"+ext+"/"+f.stem]=f
    if g==2:builtin["nav2_msgs/msg/SpeedLimit"]=UP/"nav2/nav2_msgs/msg/SpeedLimit.msg"
    def dependency(t,ext):
        if t in builtin:return builtin[t]
        f=share/(t+ext)
        if not f.is_file():raise FileNotFoundError(f)
        return f
    for subdir in folders:
        parent=UP/subdir
        for xml in sorted(parent.rglob("package.xml")):
            pkg=xml.parent.name
            # The IndoorNav Debian also contains rendered copies of examples and standard headers.
            if area=="indoor" and (xml.parent.parent!=parent or pkg in ("clearpath_api_docs","clearpath_api_examples")):continue
            for sub in ("msg","srv","action"):
                for f in sorted((xml.parent/sub).glob("*."+sub)):
                    t=pkg+"/"+sub+"/"+f.stem
                    if t in raw or t in services or t in actions:continue
                    b=f.read_bytes();path=f.relative_to(UP).as_posix()
                    if sub=="msg":save(t,b,path)
                    elif sub=="srv":service(t,*split(b),path)
                    else:action(pkg,f.stem,split(b),path)
    def ensure_service(t):
        if t not in services:
            p=dependency(t,".srv");service(t,*split(p.read_bytes()),t+".srv")
    # These three services are named in the manuals without a corresponding released .srv file.
    # The site must pin an installed concrete service and both wire identities to use one.
    if area in ("indoor","outdoornav"):
        save("clearpath_contract/msg/NativeRecord",b"uint8[32] schema_sha256\nuint8[] data","U2ROSv2 site-native service envelope")
        service("clearpath_contract/srv/SiteNative",b"clearpath_contract/NativeRecord record",b"clearpath_contract/NativeRecord record","U2ROSv2 site-native service envelope")
    def bind(e):
        t=e["type"];role=e["role"];name=e["name"]
        kind={"read":"msg","publish":"msg","call":"srv","action":"action"}[role]
        if t=="Type" and name.endswith("/pointcloud"):t="sensor_msgs/msg/PointCloud2"
        t=t.replace("platform_sensor_msg/","platform_sensor_msgs/")
        if area=="noetic":
            t=t.replace("mission_scheduler/","clearpath_mission_scheduler_msgs/").replace("mission_manager/","clearpath_mission_manager_msgs/")
        t=t.replace("cpr_mission_scheduler_msgs/","clearpath_mission_scheduler_msgs/")
        if area=="noetic" and t.startswith("clearpath_logger_msgs/msg/") and t.replace("/msg/","/srv/") in services:
            t=t.replace("/msg/","/srv/");role="call";kind="srv";e=dict(e,role=role)
        if area=="noetic" and t.endswith("/InspectPOIAction"):t=t.removesuffix("Action")
        if area=="noetic" and t.endswith("/SetDockLocationByID"):t=t[:-2]+"Id"
        if area=="noetic" and name=="/undock" and role=="action":t="clearpath_dock_msgs/action/Undock"
        if (area,t) in EXTERNAL:
            e=dict(e,site_only=True,native_type=t.replace("/msg/","/srv/"));t="clearpath_contract/srv/SiteNative"
        t=CORRECTIONS.get((area,t),t)
        known=actions if kind=="action" else services if kind=="srv" else raw
        if t not in known and not (share/(t+"."+kind)).is_file() and t not in builtin:
            leaf=t.rsplit("/",1)[-1]
            names=[key for key in known if key.endswith("/"+leaf)]
            if len(names)==1:t=names[0]
            else:
                missing.append((profile,name,t));return
        if role=="action":
            for suffix,r,field in actions[t]:
                bind(dict(e,name=name+"/"+suffix,type=field,role=r,
                          qos="action-status" if suffix=="_action/status" else "default"))
            return
        if role=="call":ensure_service(t)
        key=(name,role,t,e["domain"])
        item=dict(e,type=t)
        if key in endpoints:
            existing=endpoints[key]
            if existing["qos"]=="default" and item["qos"]!="default":existing["qos"]=item["qos"]
        else:endpoints[key]=item
    for e in registry[area]:bind(e)
    # Manuals sometimes list an action's goal, result and feedback topics individually.
    # Complete its transport using only uniquely typed channels of a published action definition.
    if g==1:
        instances={}
        for action_type,channels in actions.items():
            for suffix,role,t in channels:
                if suffix not in ("goal","feedback","result"):continue
                for e in tuple(endpoints.values()):
                    if e["role"]==role and e["type"]==t and e["name"].endswith("/"+suffix):
                        prefix=e["name"][:-len(suffix)-1]
                        instances.setdefault((prefix,action_type,e["domain"]),e)
        for (prefix,t,domain),e in instances.items():
            for suffix,role,channel in actions[t]:
                key=(prefix+"/"+suffix,role,channel,domain)
                if key not in endpoints:
                    bind(dict(e,name=key[0],type=channel,role=role,
                              source="ROS 1 actionlib layout for "+t+" at "+prefix))
    # Public message packages publish additional typed services and actions without assigning graph names.
    # These contracts can bind only to an explicitly configured, locally approved endpoint.
    used={e["type"] for e in endpoints.values()}
    for t in list(services)+list(actions):
        if t.startswith(("action_msgs/","clearpath_contract/")) or t.endswith(("_GetResult","_SendGoal")):continue
        if t in used or t in actions and any(c[2] in used for c in actions[t] if c[0] in ("goal","_action/send_goal")):continue
        kind="action" if t in actions else "call"
        bind(dict(name="/site_bind/"+t,role=kind,type=t,source="installed vendor interface with a site-assigned graph name",
                  qos="default",domain=None,absolute=False,site_bound=True))

    def record(name):
        if name in records:return
        pkg,_,typ=name.split("/")
        if name not in raw:
            if g==1 and pkg=="builtin_interfaces" and typ in ("Time","Duration"):
                s="uint32" if typ=="Time" else "int32";save(name,(s+" secs\n"+s+" nsecs").encode(),"ROS time")
            else:
                path=dependency(name,".msg")
                save(name,path.read_bytes(),name+".msg")
        fields=[];constants={}
        for line in raw[name].decode().splitlines():
            line=line.partition("#")[0].strip()
            if not line:continue
            token,rest=line.split(None,1)
            if re.match(r"^\w+\s*=",rest):
                field,_,val=rest.partition("=");constants[field.strip()]=[token,val.strip()];continue
            bound=None
            if token.startswith("string<="):
                match=re.fullmatch(r"string<=(\d+)(.*)",token)
                bound=int(match[1]);token="string"+match[2]
            m=re.fullmatch(r"([\w/]+)(?:\[(\d*)\])?",token)
            if not m:raise ValueError((name,token))
            kind,n=m.groups();count=0 if n is None else int(n) if n else -1
            if kind in ("time","duration"):kind="builtin_interfaces/msg/"+kind.title()
            elif kind=="Header":kind="std_msgs/msg/Header"
            elif kind not in PRIM:
                if "/" not in kind:kind=pkg+"/msg/"+kind
                elif kind.count("/")==1:kind=kind.replace("/","/msg/")
            fields.append([rest.split()[0],kind,count,bound])
        records[name]=dict(fields=fields,constants=constants,source=sources[name],source_sha256=digest(raw[name]))
        for _,k,_,_ in fields:
            if k not in PRIM:record(k)
    for n in list(raw):record(n)
    for e in endpoints.values():
        for n in services.get(e["type"],[e["type"]]):record(n)
    return dict(repo=repo,revision=revision,version=profile.split("@")[1],ros=g,records=records,services=services,actions=actions,
                endpoints=sorted(endpoints.values(),key=lambda e:(e["name"],e["role"],e["type"],str(e["domain"]))))
EXTERNAL={("indoor","diagnostic_extra_msgs/msg/SnapshotStatus"),("indoor","diagnostic_extra_msgs/msg/SnapshotUploadStatus"),("outdoornav","clearpath_dock_msgs/srv/SurveyDock")}
CORRECTIONS={}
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
            policy="observe" if role=="read" or role=="call" and name.rsplit("/",1)[-1].startswith(("get_","list_","query_")) else "interlocked"
            if role!="read" and any(x in name for x in ("watchdog","estop","safety","mcu/configure","motors/update","motors/calibrate","restore","override","clear_data","collision_avoidance","delete_all","firmware","/protection","configuration/set","/remote_shell","/reboot")):policy="operator"
            if e.get("site_only") or e.get("site_bound") and role!="read":policy="operator"
            route=dict(version=profile,role=role,type=t,endpoint=name,request=sides[0] if role!="read" else None,
                response=sides[-1] if role!="publish" else None,absolute=e["absolute"],qos=e["qos"],domain=e["domain"],policy=policy,
                requires_interlock=policy!="observe",motion=policy=="interlocked",site_only=e.get("site_only",False),site_bound=e.get("site_bound",False),native_type=e.get("native_type",t),transport="ros"+str(rel["ros"]))
            route["sha256"]=digest(encoded(["u2rosv2.clearpath.v1",revision,route]));routes[key]=route
    def pairs(rows):return ",".join("{"+",".join(map(str,row))+"}" for row in rows)
    (SCENE/"platform_clearpath_tables.inc").write_text("inline constexpr unsigned ids[]={"+",".join(hex(fnv(n))+"u" for n in names)+"};\ninline constexpr agibot::field members[]={"+pairs(fields)+"};\ninline constexpr agibot::plan schemas[]["+str(len(names))+"]={"+",\n".join("{"+pairs(row)+"}" for row in plans)+"};\n")
    (SCENE/"platform_clearpath_profiles.inc").write_text("".join('{"%s",0x%xu,0x%xu,%du},\n'%(p,fnv(p),sum(int(v)<<s for v,s in zip(releases[p]["version"].split("."),(16,8,0))),releases[p]["ros"]) for p in profiles))
    cpp=[];rust=[]
    for k,r in sorted(routes.items()):
        d=bytes.fromhex(r["sha256"]);op=r["role"]
        vals=(fnv(r["version"]),{"read":0,"publish":1,"call":2}[op],fnv(r["request"]) if r["request"] else 0,fnv(r["response"]) if r["response"] else 0)
        cpp.append("{{"+",".join(hex(n)+"ULL" for n in struct.unpack("<4Q",d))+"},"+",".join(hex(v)+"u" for v in vals)+","+str(r["motion"]).lower()+",platform_extensions::platform_id::clearpath,-1},")
        rust.append('Route { key: "%s", operation: "clearpath.%s", digest: [%s] },'%(k,op,",".join(map(str,d))))
    (SCENE/"platform_clearpath_routes.inc").write_text("\n".join(cpp)+"\n")
    (ROOT/"runtime/tools/ros_scene/clearpath_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (ROOT/"deployer/src/clearpath_routes.rs").write_text("pub const CLEARPATH_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\npub const CLEARPATH_ROUTES: &[Route] = &[\n"+"\n".join(rust)+"\n];\n")
    write_json(HERE/"catalog.json",dict(default=DEFAULT,releases=releases));write_json(HERE/"routes.json",routes)
    p=ROOT/"sdk/include/u2rosv2/platform/clearpath/c/uwrosv2/clearpath/types.h"
    p.write_text("#pragma once\n"+"".join("#define U2ROS_CLEARPATH_"+re.sub(r"[^\w]","_",k)+" "+hex(fnv(k))+"u\n" for k in profiles+names))
    cfg=json.loads((HERE/"platform.json").read_bytes());cfg["extension"]=dict(module="uwvm_ros_v2.platform_extension.clearpath.v1",default=DEFAULT,profiles=profiles,imports="version profile wire.encode wire.decode feedback.submit feedback.take command.submit command.result".split());(HERE/"platform.json").write_text(json.dumps(cfg,indent=2)+"\n")
if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    for key in ("noetic","humble","jazzy"):parser.add_argument("--"+key+"-share",type=Path,default=Path("/opt/ros")/key/"share")
    args=parser.parse_args();missing=[];releases={};contracts=json.loads((UP/"endpoints.json").read_bytes())
    for p,(g,area,*_) in PROFILES.items():
        share=args.noetic_share if g==1 else args.humble_share if area=="humble" else args.jazzy_share
        rel=release(p,share,contracts,missing);releases[p]=rel
        print(p,len(rel["records"]),len(rel["endpoints"]),flush=True)
    if missing:
        for row in sorted(set(missing)):print("UNRESOLVED",*row)
        raise SystemExit("unresolved public endpoint types")
    emit(releases)

