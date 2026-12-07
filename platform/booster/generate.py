"""Generate the versioned Booster wire contracts from pinned ROS and Fast DDS sources."""
import argparse
import hashlib
import json
import re
import struct
from pathlib import Path
from xml.etree import ElementTree

PRIM = "bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
DEFAULT = "ros2@0.0.0"
def fnv(name):
    result=2166136261
    for octet in name.encode("ascii"): result=((result^octet)*16777619)&0xffffffff
    return result
def digest(data):return hashlib.sha256(data).hexdigest()
def dump(path,value):path.write_text(json.dumps(value,sort_keys=True,separators=(",",":"))+"\n")
def fields(raw,package):
    result=[]; constants={}
    for line in raw.decode().splitlines():
        line=line.partition("#")[0].partition("//")[0].strip().rstrip(";").strip()
        if not line:continue
        token,rest=line.split(None,1)
        if "=" in rest:
            name,value=rest.split("=",1);constants[name.strip()]=[token,value.strip()];continue
        match=re.fullmatch(r"([\w/]+)(?:\[(\d*)\])?",token)
        if not match:raise ValueError((token,package))
        kind,n=match.groups();n=0 if n is None else int(n) if n else -1
        if kind not in PRIM and "/" not in kind:kind=package+"/msg/"+kind
        elif kind.count("/")==1:kind=kind.replace("/","/msg/")
        name=rest.split()[0]
        if not name.isidentifier():raise ValueError(name)
        result.append([name,kind,n,None])
    return result,constants
def ros_records(pkg):
    records={};services={}
    for f in sorted(pkg.glob("msg/*.msg")):
        data=f.read_bytes();fs,cs=fields(data,"booster_interface");records["booster_interface/msg/"+f.stem]=dict(fields=fs,constants=cs,source_sha256=digest(data),source=f.name)
    for f in sorted(pkg.glob("srv/*.srv")):
        name="booster_interface/srv/"+f.stem;sides=[]
        for suffix,data in zip(("Request","Response"),re.split(rb"(?m)^---[ \t]*\r?$",f.read_bytes()),strict=True):
            part=name+"_"+suffix;fs,cs=fields(data,"booster_interface");records[part]=dict(fields=fs,constants=cs,source_sha256=digest(data),source=f.name);sides.append(part)
        services[name]=sides
    return records,services
def native_records(base):
    records={};enums={};aliases={};sources=[]
    for p in sorted(base.rglob("*.h")):
        src=p.read_text();source=digest(p.read_bytes())
        s=re.sub(r"/\*.*?\*/|//[^\n]*","",src,flags=re.S)
        scopes=re.findall(r"^namespace (\w+)\s*\{",s,re.M)
        if len(scopes)<2:continue
        ns="/".join(scopes[-2:])+"/"
        for m in re.finditer(r"\benum(?: class)? (\w+) : (\w+)\s*\{([^}]*)\}",s,re.S):
            name,width,body=m.groups();values={};index=-1
            for piece in body.split(","):
                if not piece.strip():continue
                key,sep,val=piece.partition("=");index=int(val.strip(),0) if sep else index+1;values[key.strip()]=index
            enums[ns+name]={"wire":width.removesuffix("_t"),"values":values}
        for typ,n,alias in re.findall(r"typedef\s+std::array<([\w:]+),\s*(\d+)>\s+(\w+)\s*;",s):
            aliases[ns+alias]=(typ,int(n))
        for m in re.finditer(r"class\s+(\w+)\s*:\s*public\s+booster_eprosima::fastdds::dds::TopicDataType\s*\{(.*?)(?=\n\};)",s,re.S):
            name,body=m.groups()
            m=re.search(r"\bprivate:\s*(.*?)\bpublic:",body,re.S)
            if not m:raise ValueError(("missing Fast DDS data members",name))
            members=[]
            for declaration in m[1].split(";"):
                if not declaration.strip():continue
                clean=" ".join(declaration.strip().split())
                field=re.fullmatch(r"(.+?)\s+m_(\w+)(?:\s*[={].*)?",clean)
                if not field:raise ValueError((name,clean))
                members.append(field.groups())
            sources.append((ns+name,members,source,str(p.relative_to(base))))
    def typ(t):
        t=t.replace("::","/")
        if t in aliases:
            t,n=aliases[t];return typ(t)[0],n
        a=re.fullmatch(r"std/array<(.+?),\s*(\d+)>",t)
        if a:return typ(a[1])[0],int(a[2])
        a=re.fullmatch(r"std/vector<(.+)>",t)
        if a:return typ(a[1])[0],-1
        if t in enums:return enums[t]["wire"],0
        return {"float":"float32","double":"float64","std/string":"string","char":"char"}.get(t,t.removesuffix("_t")),0
    for name,raw,h,source in sources:
        fs=[];references={}
        for t,member in raw:
            k,n=typ(t);fs.append([member,k,n,None])
            if t.replace("::","/") in enums:references[member]=t.replace("::","/")
        if name in records and records[name]["fields"]!=fs:raise ValueError(("different DDS declarations",name))
        records[name]=dict(fields=fs,constants={},source_sha256=h,source=source,enum_fields=references)
    return records,enums
TOPICS={
    "/low_state":"LowState","/fall_down":"FallDownState","/odometer_state":"Odometer",
    "/booster_hand_data":"HandReplyData","/booster_hand_touch_data":"HandTouchData",
    "/robot_states":"RobotStatesMsg","/prone_body_control_status":"ProneBodyControlStatus",
    "/robot_replay_traj_id":"RobotReplayTrajID","/trained_traj_status":"TrainedTrajStatus",
    "/robocup_behavior_status":"RobocupBehaviorStatus","/button_event":"ButtonEventMsg",
    "/remote_controller_state":"RemoteControllerState","/ai_subtitle":"Subtitle","/lui_asr_chunk":"AsrChunk",
    "/tf":"tf2_msgs/msg/TFMessage","/odom":"nav_msgs/msg/Odometry","/imu/data":"sensor_msgs/msg/Imu",
    "/joint_states":"sensor_msgs/msg/JointState","/battery_state":"BatteryState","/joint_ctrl":"LowCmd"}
# Each ROS RPC endpoint is bound to a vendor method ID before reaching any native service.
LOCO_QUERY={"GetFrameTransform","GetMode","GetStatus","GetRobotInfo","GetSensors","GetHands","GetRobotModel","GetTrainedTrajStatus"}
LOCO_CONTROL={"Move","RotateHead","WaveHand","RotateHeadWithDirection","ControlGripper","Handshake","StopSound","StopHandEndEffector","GetUp","GetUpWithMode","RotateHeadWithTime","HandOnChestGreeting","SwitchGait","Dance"}
LOCO_CONTROL.update({"ChangeMode","LieDown","ResetOdometry","ControlDexterousHand",
    "MoveHandEndEffector","MoveDualHandEndEffector","SwitchHandEndEffectorControlMode",
    "RecordTrajectory","PlaySound","ExitWBCGait","UnloadCustomTrainedTraj","WholeBodyDance"})
RTC={"StartAiChat","StopAiChat","Speak","StartFaceTracking","StopFaceTracking"}
# Vendor DDS RPC services append the robot-name suffix to the channel.
RPC_CHANNELS = {
    "LocoApiId": "/LocoApiTopic", "AiApiId": "/AiApiTopic", "LuiApiId": "/LuiApiTopic",
    "CameraApiId": "/CameraApiTopic", "LightApiId": "/LightControlApiTopic",
    "VisionApiId": "/VisionApiTopic", "HandEyeCalibApiId": "/HandEyeCalibApiTopic",
    "X5CameraApiId": "/X5CameraControl",
}
SENSORS = {"/lidar_points":"sensor_msgs/msg/PointCloud2", "/lidar_imu":"sensor_msgs/msg/Imu",
           "/hand_left/joint_states":"sensor_msgs/msg/JointState", "/hand_right/joint_states":"sensor_msgs/msg/JointState"}
for camera in ("head","waist","lefthand","righthand"):
    for stream in (("rgb","depth") if camera in ("head","waist") else ("rgb",)):
        prefix = f"/boostercamera/{camera}/{stream}"
        SENSORS[prefix] = "sensor_msgs/msg/Image"
        SENSORS[prefix + "/camera_info"] = "sensor_msgs/msg/CameraInfo"
AUDIO_EVENTS = {"events":"AudioEventTopic","progress":"AudioProgressTopic",
                "errors":"AudioErrorTopic","bluetooth_events":"BluetoothEventTopic"}
def audio_methods(up):
    header=(up/"sdk/include/booster/robot/audio/audio_manager.h").read_text()
    enum=re.search(r"enum class ServiceMethod : int32_t\s*\{([^}]+)\}",header).group(1)
    names=re.findall(r"\bk(\w+)",enum)
    if len(names)!=35 or names[-1]!="ForgetBluetoothDevice":raise ValueError("unknown AudioManager::ServiceMethod ABI")
    for method,name in enumerate(names):
        base=re.sub(r"(?<!^)(?=[A-Z])","_",name).lower()
        if name=="SetPlayerVolume":base="set_volume"
        yield name, method, "/booster/audio/"+base
def api_ids(up):
    out={}
    for p in sorted((up/"sdk/include/booster/robot").rglob("*")):
        if not p.is_file() or p.suffix not in {".hpp",".h"}:continue
        data=re.sub(r"/\*.*?\*/|//[^\n]*","",p.read_text(),flags=re.S)
        for enum,body in re.findall(r"enum class (\w*ApiId)\s*(?::\s*\w+)?\s*\{([^}]*)\}",data,re.S):
            out[enum]=dict((k,int(v)) for k,v in re.findall(r"\bk(\w+)\s*=\s*(\d+)",body))
    return out
def emit(root,releases):
    dest=root/"sdk/platform/booster";scene=root/"runtime/src/uwvm2/imported/ros/scene";names=sorted({k for r in releases.values() for k in r["records"]},key=fnv)
    assert len(set(map(fnv,names)))==len(names)
    profiles=sorted(releases); table=[];spans={};members=[];routes={}
    idx={n:i for i,n in enumerate(PRIM+names)}
    for profile in profiles:
        rel=releases[profile];row=[]
        for name in names:
            rec=rel["records"].get(name)
            if rec is None:row.append((0,0));continue
            shape=tuple((idx[t],n) for _,t,n,_ in rec["fields"]) or ((idx["uint8"],0),)
            if shape not in spans:spans[shape]=len(members);members.extend(shape)
            row.append((spans[shape],len(shape)))
        table.append(row)
        def schema(n):
            r=rel["records"][n]
            return [n,r["source_sha256"],[schema(t) for _,t,_,_ in r["fields"] if t not in PRIM]]
        for e in rel["endpoints"]:
            name,role,t=e["name"],e["role"],e["type"];sides=rel["services"].get(t,[t])
            key=profile+":"+role+":"+name+(":"+e["operation"] if "operation" in e else "")
            metadata=[profile,rel["revision"],key,t,e.get("method"),[schema(side) for side in sides]]
            if "channel" in e:metadata.extend([e["transport"],e["channel"]])
            routes[key]=dict(version=profile,role=role,endpoint=name,type=t,request=sides[0] if role!="read" else None,response=sides[-1] if role!="publish" else None,
                    sha256=digest(json.dumps(metadata,separators=(",",":")).encode()),motion=e.get("motion",False),requires_interlock=e.get("motion",False),
                    method=e.get("method"),operation=e.get("operation"),transport=e["transport"])
            if "channel" in e:
                routes[key]["channel"]=e["channel"]
                routes[key]["native_method"]=0 if e["channel"].startswith("/booster/audio/") else e["method"]
    dump(dest/"catalog.json",dict(default=DEFAULT,releases=releases));dump(dest/"routes.json",routes)
    dds = releases["dds@0.1.0"]
    topics = [e for e in dds["endpoints"] if e["transport"]=="dds"]
    headers = sorted({"booster/idl/"+dds["records"][e["type"]]["source"] for e in topics})
    with (dest/"vendor_topics.inc").open("w") as f:
        f.write("#ifdef BOOSTER_INCLUDES\n")
        for h in headers:f.write(f"#include <{h}>\n")
        f.write("#elif defined(BOOSTER_TOPIC)\n")
        for e in topics:
            typ=e["type"].replace("/","::")
            f.write('BOOSTER_TOPIC("%s", %s, %s)\n'%(e["name"],typ,str(e["role"]=="publish").lower()))
        f.write("#elif defined(BOOSTER_RPC)\n")
        for e in dds["endpoints"]:
            if e["transport"]=="vendor_rpc":
                f.write('BOOSTER_RPC("%s", %d, "%s")\n'%(e["name"],e["method"],e["channel"]))
        f.write("#endif\n")
    pairs=lambda r:",".join("{%d,%d}"%p for p in r)
    (scene/"platform_booster_tables.inc").write_text("inline constexpr agibot::field members[]={"+pairs(members)+"};\ninline constexpr unsigned ids[]={"+",".join(hex(fnv(k))+"u" for k in names)+"};\ninline constexpr agibot::plan schemas[]["+str(len(names))+"]={\n"+",\n".join("{"+pairs(r)+"}" for r in table)+"\n};\n")
    (scene/"platform_booster_profiles.inc").write_text("".join('{"%s",0x%xu,0x%xu,2u},\n'%(p,fnv(p),sum(int(v)<<shift for v,shift in zip(releases[p]["version"].split("."),(16,8,0)))) for p in profiles))
    cpp=[];rust=[]
    for k,r in sorted(routes.items()):
        d=bytes.fromhex(r["sha256"])
        cpp.append("{{"+",".join(hex(v)+"ULL" for v in struct.unpack("<4Q",d))+"},"+",".join(hex(v)+"u" for v in [fnv(r["version"]),{"read":0,"publish":1,"call":2}[r["role"]],fnv(r["request"]) if r["request"] else 0,fnv(r["response"]) if r["response"] else 0])+","+str(r["motion"]).lower()+",platform_extensions::platform_id::booster,"+str(r["method"] if r["method"] is not None else -1)+"},")
        rust.append('    Route { key: "%s", operation: "booster.%s", digest: [%s] },'%(k,r["role"],",".join(map(str,d))))
    (scene/"platform_booster_routes.inc").write_text("\n".join(cpp)+"\n")
    (root/"runtime/tools/ros_scene/booster_endpoint_names.inc").write_text("".join(json.dumps(k)+",\n" for k in sorted(routes)))
    (root/"deployer/src/booster_routes.rs").write_text("pub const BOOSTER_VERSIONS: &[&str] = &["+ ",".join(map(json.dumps,profiles))+"];\npub const BOOSTER_ROUTES: &[Route] = &[\n"+"\n".join(rust)+"\n];\n")
    h=root/"sdk/include/u2rosv2/platform/booster/c/uwrosv2/booster/types.h"
    h.write_text("#pragma once\n"+"".join("#define U2ROS_BOOSTER_"+re.sub("[^a-zA-Z0-9_]","_",k)+" "+hex(fnv(k))+"u\n" for k in profiles+names))
    platform=json.loads((dest/"platform.json").read_bytes()); platform["extension"]={"module":"uwvm_ros_v2.platform_extension.booster.v1","default":DEFAULT,"profiles":profiles,"imports":["version","profile","wire.encode","wire.decode","feedback.submit","feedback.take","command.submit","command.result"]};(dest/"platform.json").write_text(json.dumps(platform,indent=2)+"\n")
    print(len(profiles),"profiles",len(names),"unique types",len(routes),"routes")
def main():
    p=argparse.ArgumentParser();p.add_argument("--root",type=Path,required=True);p.add_argument("--ros-share",type=Path,required=True);args=p.parse_args()
    root=args.root.resolve();dest=root/"sdk/platform/booster";up=root/"upstream";lock=json.loads((up/"revisions.json").read_bytes());enums=api_ids(up);releases={}
    native,dds_enums=native_records(up/"sdk/include/booster/idl")
    for alias in ("ros2","robocup","sdk"):
        pkg=up/("ros2/booster_ros2_interface" if alias in ("ros2","sdk") else "robocup/src/interface/booster_ros2_interface")
        rec,srv=ros_records(pkg)
        if alias=="sdk":
            # The ROS bridge carries RPC separately from wire-level vendor DDS records.
            rec={k:v for k,v in rec.items() if k.startswith(("booster_interface/srv/","booster_interface/msg/BoosterApi"))}
            rec.update(native)
        def load_standard(name):
            if name in rec:return
            f=args.ros_share/(name+".msg")
            if not f.is_file():raise ValueError(("unresolved dependency",alias,name))
            b=f.read_bytes();fs,cs=fields(b,name.split("/")[0]);rec[name]=dict(fields=fs,constants=cs,source_sha256=digest(b),source=name+".msg")
            for _,t,_,_ in fs:
                if t not in PRIM:load_standard(t)
        topics=dict(TOPICS)
        if alias in ("ros2","sdk"):topics.update(SENSORS)
        for t in [v for v in topics.values() if "/" in v]:load_standard(t)
        for item in list(rec.values()):
            for _,t,_,_ in item["fields"]:
                if t not in PRIM:load_standard(t)
        routes=[]
        for topic,t in topics.items():
            t=t if "/" in t else "booster_interface/msg/"+t
            if t in rec:
                routes.append(dict(name=topic,type=t,role="publish" if topic=="/joint_ctrl" else "read",motion=topic=="/joint_ctrl",transport="dds" if alias=="sdk" and not t.startswith(("tf2_msgs/","nav_msgs/","sensor_msgs/")) else "ros2"))
        def rpc(name, method, endpoint, channel=None, motion=False):
            e=dict(name=endpoint,type="booster_interface/srv/RpcService",role="call",
                   motion=motion,method=method,operation=name,transport="vendor_rpc" if channel else "ros2")
            if channel:e["channel"]=channel
            routes.append(e)
        for group,allowed,topic in [("LocoApiId",LOCO_QUERY|LOCO_CONTROL,"/booster_rpc_service"),("AiApiId",RTC,"/booster_rtc_service")]:
            for name,method in enums[group].items():
                if name in allowed:
                    rpc(name,method,topic,RPC_CHANNELS[group] if alias=="sdk" else None,
                        name in LOCO_CONTROL and name not in {"StopSound","StopHandEndEffector","PlaySound","RecordTrajectory","UnloadCustomTrainedTraj"})
        if alias=="sdk":
            for group,channel in RPC_CHANNELS.items():
                if group in ("LocoApiId","AiApiId"):continue
                for name,method in enums[group].items():
                    rpc(name,method,channel,channel,group=="HandEyeCalibApiId" and name in {"StartCalibration","ApplyResult"})
            for name,method,channel in audio_methods(up):rpc(name,method,channel,channel)
            for topic,name in AUDIO_EVENTS.items():
                routes.append(dict(name="/booster/audio/"+topic,type="booster_msgs/audio/"+name,role="read",transport="dds"))
        version="0.1.0" if alias=="sdk" else ElementTree.parse(pkg/"package.xml").findtext("version")
        key=("dds" if alias=="sdk" else alias)+"@"+version
        releases[key]=dict(repo=lock[alias][0],revision=lock[alias][1],version=version,ros=2,records=rec,services=srv,endpoints=routes)
        if alias=="sdk":
            exported={group:{name:op for name,op in ids.items() if group!="LocoApiId" or name in LOCO_QUERY|LOCO_CONTROL}
                      for group,ids in enums.items()}
            releases[key].update(enums=dds_enums,rpc_ids=exported)
    emit(root,releases)
if __name__=="__main__":main()
