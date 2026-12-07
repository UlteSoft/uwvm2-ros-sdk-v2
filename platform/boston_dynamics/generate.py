"""Build release-bound Spot routes and VM type tables from pinned gRPC and ROS definitions."""
import argparse
import ast
import hashlib
import json
import re
import struct
import xml.etree.ElementTree as ET
from pathlib import Path
from google.protobuf.descriptor_pb2 import FileDescriptorSet

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SCENE = ROOT/"runtime/src/uwvm2/imported/ros/scene"
UP = ROOT/"upstream"
DEFAULT = "spot-sdk@5.0.1"
PRIM = "bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
def fnv(s):
    value=2166136261
    for octet in s.encode("ascii"):value=((value^octet)*16777619)&0xffffffff
    return value
def digest(data):return hashlib.sha256(data).hexdigest()
def encoded(data):return json.dumps(data,sort_keys=True,separators=(",",":")).encode()
def write_json(path,data):path.write_bytes(encoded(data)+b"\n")
def lit(n):return n.value if isinstance(n,ast.Constant) and isinstance(n.value,str) else None
def native(lock):
    files=FileDescriptorSet.FromString((HERE/"spot.pb").read_bytes())
    records={};services={};routes=[]
    def collect(prefix,msg):
        name=prefix+"."+msg.name
        records[name]={"fields":[[f.name,f.number,f.type,f.label,f.type_name.lstrip(".")] for f in msg.field],
                       "source_sha256":digest(msg.SerializeToString())}
        for nested in msg.nested_type:collect(name,nested)
    for f in files.file:
        for m in f.message_type:collect(f.package,m)
        for svc in f.service:
            for method in svc.method:
                name="/"+f.package+"."+svc.name+"/"+method.name
                sides=[method.input_type[1:],method.output_type[1:]]
                services[name]=sides
                routes.append({"name":name,"type":name,"role":"call","stream":int(method.client_streaming)|int(method.server_streaming)<<1})
    return {"repo":lock["repo"],"revision":lock["commit"],"ros":0,"version":(UP/"native/VERSION").read_text().strip(),
            "records":records,"services":services,"endpoints":routes,"descriptor_sha256":digest((HERE/"spot.pb").read_bytes())}

def ros(g,lock,share):
    folder=UP/("ros"+str(g))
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
    for parent in ([UP/"bosdyn_msgs/share",folder] if g==2 else [folder]):
        for xml in sorted(parent.glob("*/package.xml")) if parent==folder else sorted(parent.iterdir()):
            p=xml.parent if xml.is_file() else xml
            pkg=ET.parse(xml).findtext("name") if xml.is_file() else p.name
            for sub,ext in [("msg","msg"),("srv","srv"),("action","action")]:
                for f in sorted((p/sub).glob("*."+ext)):
                    key=pkg+"/"+sub+"/"+f.stem;b=f.read_bytes();path=str(f.relative_to(UP))
                    if sub=="msg":save(key,b,path)
                    elif sub=="srv":service(key,*split(b),path)
                    else:action(pkg,f.stem,split(b),path)
    def ensure_service(t):
        if t in services:return
        p=share/(t+".srv")
        service(t,*split(p.read_bytes()),t+".srv")
    def bind(name,role,t,src):
        if not name or not t:return
        name="/"+name.strip("~/")
        if role=="action":
            for suffix,r,typ in actions[t]:bind(name+"/"+suffix,r,typ,src)
            return
        if role=="call":ensure_service(t)
        key=(role,name)
        if key in endpoints and endpoints[key]["type"]!=t:raise ValueError((key,t,endpoints[key]))
        endpoints[key]=dict(name=name,role=role,type=t,source=src,absolute=(g==1 and name.startswith("/spot/cam/")))
    # Extract actual Python registrations, including typed trigger wrappers and action transports.
    for f in sorted(folder.rglob("*.py")):
        if any(k in f.parts for k in ("test","tests","launch","spot_viz","spot_examples")):continue
        tree=ast.parse(f.read_text());imports={};src=str(f.relative_to(folder))
        symbols=list(ast.walk(tree))
        if any(isinstance(n,ast.ImportFrom) and n.module=="spot_driver.ros_helpers" and any(a.name=="*" for a in n.names) for n in symbols):
            symbols+=list(ast.walk(ast.parse((f.parent/"ros_helpers.py").read_text())))
        for n in symbols:
            if isinstance(n,ast.ImportFrom) and n.module and n.module.endswith((".msg",".srv",".action")):
                for a in n.names:imports[a.asname or a.name]=n.module.replace(".","/")+"/"+a.name
        def typ(expr):
            if isinstance(expr,ast.Name):
                t=imports.get(expr.id)
                if t and t.startswith("bosdyn_msgs/msg/"):
                    matches=[k for k in raw if k.startswith("bosdyn_") and k.endswith("/"+t.split("/")[-1])]
                    if len(matches)!=1:raise ValueError((t,matches))
                    return matches[0]
                return t
            parts=ast.unparse(expr).split(".")
            return "/".join(parts) if len(parts)==3 and parts[1] in ("msg","srv","action") else None
        for n in ast.walk(tree):
            if not isinstance(n,ast.Call):continue
            fun=ast.unparse(n.func).split(".")[-1];args=n.args
            kw={k.arg:k.value for k in n.keywords}
            if fun in ("Publisher","Subscriber","Service","SimpleActionServer") and len(args)>=2:
                name,t=lit(args[0]),typ(args[1])
                if fun=="SimpleActionServer" and t:t=t.replace("/msg/","/action/").removesuffix("Action")
                bind(name,{"Publisher":"read","Subscriber":"publish","Service":"call","SimpleActionServer":"action"}[fun],t,src)
            elif fun in ("create_publisher","create_subscription","create_service","Serviced"):
                a=args[0] if args else kw.get("srv_type")
                b=args[1] if len(args)>1 else kw.get("srv_name")
                if a and b:bind(lit(b),{"create_publisher":"read","create_subscription":"publish","create_service":"call","Serviced":"call"}[fun],typ(a),src)
            elif fun=="TriggerServiceWrapper" and len(args)>1:bind(lit(args[1]),"call","std_srvs/srv/Trigger",src)
            elif fun in ("SingleGoalActionServer","ActionServer") and len(args)>=3:bind(lit(args[2]),"action",typ(args[1]),src)
            elif fun=="SingleGoalMultipleActionServers":
                for item in args[1].elts:bind(lit(item.elts[1]),"action",typ(item.elts[0]),src)
    if g==2:
        f=folder/"spot_driver/src/robot_state/state_middleware_handle.cpp";s=f.read_text()
        table=dict(re.findall(r'constexpr auto (\w+)\{"([^"]+)"\}',s))
        for t,k in re.findall(r'create_publisher<([\w:]+)>\(\s*(k\w+)',s):bind(table[k],"read",t.replace("::","/"),str(f.relative_to(folder)))
        f=folder/"spot_driver/src/api/spot_image_sources.cpp";cam=re.findall(r'\{SpotCamera::\w+,\s*"(\w+)"\}',f.read_text());assert cam
        for camera in cam:
            for source in ("camera","depth","depth_registered"):
                for stream,msg in [("image","Image"),("camera_info","CameraInfo")]+([("compressed","CompressedImage")] if source=="camera" else []):
                    bind(f"{source}/{camera}/{stream}","read","sensor_msgs/msg/"+msg,str(f.relative_to(folder)))
        for name,t in [("get_inverse_kinematic_solutions","spot_msgs/srv/GetInverseKinematicSolutions"),("acquire_lease","spot_msgs/srv/AcquireLease"),("return_lease","spot_msgs/srv/ReturnLease")]:bind(name,"call",t,"spot_driver/src")
        for route,role,typ,source in [
            ("foot_state_broadcaster/feet","read","spot_msgs/msg/FootStateArray","spot_controllers/src/foot_state_broadcaster.cpp"),
            ("imu_sensor_broadcaster/imu","read","sensor_msgs/msg/Imu","spot_controllers/src/spot_imu_broadcaster.cpp"),
            ("spot_pose_broadcaster/vision_t_body","read","geometry_msgs/msg/PoseStamped","spot_controllers/src/spot_pose_broadcaster.cpp"),
            ("spot_pose_broadcaster/odom_t_body","read","geometry_msgs/msg/PoseStamped","spot_controllers/src/spot_pose_broadcaster.cpp"),
            ("spot_joint_controller/joint_commands","publish","spot_msgs/msg/JointCommand","spot_controllers/src/spot_joint_controller.cpp"),
            ("virtual_camera/image","read","sensor_msgs/msg/Image","spot_driver/src/image_stitcher/image_stitcher.cpp"),
            ("virtual_camera/camera_info","read","sensor_msgs/msg/CameraInfo","spot_driver/src/image_stitcher/image_stitcher.cpp"),
            ("depth_registered/hand_custom_cal/image","read","sensor_msgs/msg/Image","spot_driver/spot_driver/calibrated_reregistered_hand_camera_depth_publisher.py")]:
            bind(route,role,typ,source)
        for frame in ("tf","tf_static"):bind(frame,"read","tf2_msgs/msg/TFMessage","spot_driver/src/robot_state")
    def record(name):
        if name in records:return
        pkg,_,typ=name.split("/")
        if name not in raw:
            if g==1 and pkg=="builtin_interfaces" and typ in ("Time","Duration"):
                s="uint32" if typ=="Time" else "int32";save(name,(s+" secs\n"+s+" nsecs").encode(),"ROS time")
            else:save(name,(share/(name+".msg")).read_bytes(),name+".msg")
        fields=[];constants={}
        for line in raw[name].decode().splitlines():
            line=line.partition("#")[0].strip()
            if not line:continue
            token,rest=line.split(None,1)
            if "=" in rest:
                field,_,val=rest.partition("=");constants[field.strip()]=[token,val.strip()];continue
            m=re.fullmatch(r"([\w/]+)(?:\[(\d*)\])?",token)
            if not m:raise ValueError((name,token))
            kind,n=m.groups();count=0 if n is None else int(n) if n else -1
            if kind in ("time","duration"):kind="builtin_interfaces/msg/"+kind.title()
            elif kind=="Header":kind="std_msgs/msg/Header"
            elif kind not in PRIM:
                if "/" not in kind:kind=pkg+"/msg/"+kind
                elif kind.count("/")==1:kind=kind.replace("/","/msg/")
            fields.append([rest.split()[0],kind,count,None])
        records[name]=dict(fields=fields,constants=constants,source=sources[name],source_sha256=digest(raw[name]))
        for _,k,_,_ in fields:
            if k not in PRIM:record(k)
    for n in list(raw):record(n)
    for e in endpoints.values():
        for n in services.get(e["type"],[e["type"]]):record(n)
    version=ET.parse(folder/"spot_msgs/package.xml").findtext("version")
    return dict(repo=lock["repo"],revision=lock["commit"],version=version,ros=g,records=records,services=services,actions=actions,endpoints=sorted(endpoints.values(),key=lambda e:(e["name"],e["role"])))

def permission(e):
    name=e["name"];leaf=name.split("/")[-1];sdk="." in name.split("/")[1]
    if sdk:
        sensitive=("AuthService","PayloadRegistrationService","DirectoryRegistrationService","EstopService","RemoteMissionService")
        if name.split("/")[1].endswith(sensitive) and not leaf.startswith(("GetEstop","GetStatus","List")):return "operator"
        if leaf in {"LoadMission","LoadMissionAsChunks","LoadMissionAsChunks2","PlayMission","RestartMission","UploadChoreography","ExecuteChoreography","RobotCommandStreaming","ModifyPolicy","TakeLease"}:return "operator"
        if leaf.startswith(("Get","List","Read","Query","Download","Retrieve","Watch","Subscribe")) or leaf.endswith(("Feedback","FeedbackAsync")):return "observe"
    else:
        if e["role"]=="read":return "observe"
        if any(x in name for x in ("estop/release","estop/disengage","allow_motion","take_lease","upload_graph","download_graph","upload_sequence","upload_animation","execute_dance")):return "operator"
        if leaf.startswith(("get_","list_")) or leaf=="get_result":return "observe"
    return "interlocked"
def emit(releases):
    profiles=sorted(releases);routes={}
    pairs=lambda rows:",".join("{"+",".join(str(i) for i in row)+"}" for row in rows)
    ros_names=sorted({k for r in releases.values() if r["ros"] for k in r["records"]},key=fnv)
    idx={n:i for i,n in enumerate(PRIM+ros_names)}
    spans={};members=[];plans=[]
    for profile in profiles:
        r=releases[profile];rows=[]
        for name in ros_names:
            rec=r["records"].get(name) if r["ros"] else None
            if rec is None:rows.append((0,0));continue
            shape=tuple((idx[t if r["ros"]!=1 or t!="byte" else "int8"],n) for _,t,n,_ in rec["fields"])
            if not shape and r["ros"]==1:rows.append((65535,1));continue
            shape=shape or ((idx["uint8"],0),)
            if shape not in spans:spans[shape]=len(members);members.extend(shape)
            rows.append((spans[shape],len(shape)))
        plans.append(rows)
        release_hash=digest(encoded(r["records"]))
        for e in r["endpoints"]:
            name=e["name"];role=e["role"];t=e["type"];sides=r["services"].get(t,[t]);p=permission(e)
            key=profile+":"+role+":"+name
            route=dict(version=profile,role=role,type=t,endpoint=name,request=sides[0] if role!="read" else None,response=sides[-1] if role!="publish" else None,
                       absolute=e.get("absolute",False),motion=p=="interlocked",requires_interlock=p!="observe",policy=p,stream=e.get("stream",0),transport=("grpc","ros1","ros2")[r["ros"]])
            route["sha256"]=digest(encoded(["u2rosv2.spot.v1",r["revision"],release_hash,route]))
            if key in routes:raise ValueError(key)
            routes[key]=route
    native_records=releases[DEFAULT]["records"];pn=sorted(native_records,key=fnv);pi={k:i for i,k in enumerate(pn)}
    assert len({fnv(x) for x in pn+ros_names})==len(pn)+len(ros_names)
    fields=[];msgs=[]
    for k in pn:
        items=sorted(native_records[k]["fields"],key=lambda f:f[1])
        msgs.append((len(fields),len(items)))
        fields.extend((n,pi.get(nested,65535),t,int(label==3)) for _,n,t,label,nested in items)
    assert max(len(fields),len(members),len(pn),len(ros_names))<65535
    def ids(names):return ",".join(hex(fnv(n))+"u" for n in names)
    (SCENE/"platform_boston_dynamics_tables.inc").write_text("inline constexpr proto_field proto_fields[]={"+pairs(fields)+"};\ninline constexpr agibot::plan proto_schemas[]={"+pairs(msgs)+"};\ninline constexpr unsigned proto_ids[]={"+ids(pn)+"};\ninline constexpr unsigned ros_ids[]={"+ids(ros_names)+"};\ninline constexpr agibot::field ros_fields[]={"+pairs(members)+"};\ninline constexpr agibot::plan ros_schemas[]["+str(len(ros_names))+"]={"+",\n".join("{"+pairs(row)+"}" for row in plans)+"};\n")
    (SCENE/"platform_boston_dynamics_profiles.inc").write_text("".join('{"%s",0x%xu,0x%xu,%du},\n'%(p,fnv(p),sum(int(v)<<s for v,s in zip(releases[p]["version"].split("."),(16,8,0))),releases[p]["ros"]) for p in profiles))
    cpp=[];rs=[]
    for k,r in sorted(routes.items()):
        d=bytes.fromhex(r["sha256"]);op=r["role"]
        cpp.append("{{"+",".join(hex(n)+"ULL" for n in struct.unpack("<4Q",d))+"},"+",".join(hex(n)+"u" for n in (fnv(r["version"]),{"read":0,"publish":1,"call":2}[op],fnv(r["request"]) if r["request"] else 0,fnv(r["response"]) if r["response"] else 0))+","+str(r["motion"]).lower()+",platform_extensions::platform_id::boston_dynamics,"+str(r["stream"])+"},")
        rs.append('Route { key: "%s", operation: "boston_dynamics.%s", digest: [%s] },'%(k,op,",".join(map(str,d))))
    (SCENE/"platform_boston_dynamics_routes.inc").write_text("\n".join(cpp)+"\n")
    (ROOT/"runtime/tools/ros_scene/boston_dynamics_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (ROOT/"deployer/src/boston_dynamics_routes.rs").write_text("pub const BOSTON_DYNAMICS_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\npub const BOSTON_DYNAMICS_ROUTES: &[Route] = &[\n"+"\n".join(rs)+"\n];\n")
    write_json(HERE/"catalog.json",dict(default=DEFAULT,releases=releases));write_json(HERE/"routes.json",routes)
    types=ROOT/"sdk/include/u2rosv2/platform/boston_dynamics/c/uwrosv2/boston_dynamics/types.h"
    types.write_text("#pragma once\n"+"".join("#define U2ROS_SPOT_"+re.sub(r"[^\w]","_",k)+" "+hex(fnv(k))+"u\n" for k in profiles+ros_names+pn))
    cfg=json.loads((HERE/"platform.json").read_bytes());cfg["extension"]={"module":"uwvm_ros_v2.platform_extension.boston_dynamics.v1","default":DEFAULT,"profiles":profiles,"imports":"version profile wire.encode wire.decode feedback.submit feedback.take command.submit command.result".split()}
    (HERE/"platform.json").write_text(json.dumps(cfg,indent=2)+"\n")
    for p,r in releases.items():print(p,len(r["records"]),"types",len(r["services"]),"service contracts",len(r["endpoints"]),"endpoints")
if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ros1-share",type=Path,default=Path("/opt/ros/noetic/share"))
    parser.add_argument("--ros2-share",type=Path,default=Path("/opt/ros/humble/share"))
    args=parser.parse_args()
    lock=json.loads((UP/"revisions.json").read_text());profiles={DEFAULT:native(lock["native"])}
    for i,share in ((1,args.ros1_share),(2,args.ros2_share)):
        r=ros(i,lock["ros"+str(i)],share);profiles["spot-ros"+str(i)+"@"+r["version"]]=r
    emit(profiles)
