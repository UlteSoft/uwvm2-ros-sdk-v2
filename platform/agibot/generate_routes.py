"""Generate matching VM, deployer and SDK endpoint contracts. Digests bind the exact vendor archive."""
import hashlib
import json
import re
import struct
import sys
from pathlib import Path
from generate_tables import type_id


def main(catalog, sdk, runtime, deployer, native=None):
    releases = json.loads(catalog.read_text())["releases"]
    entries = {}
    for version, item in sorted(releases.items()):
        for e in item["endpoints"]:
            name, typ = e["name"], e["type"]
            if not re.fullmatch(r"/[A-Za-z0-9_]+(?:/[A-Za-z0-9_]+)*",name):
                raise ValueError(name)
            if e["kind"] == "service":
                actions = {"call": item["services"][typ]}
            else:
                actions = {"read": [None,typ]}
                if ("publisher" in e.get("example_operations",[]) or "用户发送" in e.get("rate","") or e.get("direction")=="发布"
                    or name.endswith("/command") and typ in {"aimdk_msgs/msg/JointCommandArray","aimdk_msgs/msg/HandCommandArray"}):
                    actions["publish"] = [typ,None]
            for role,(request,response) in actions.items():
                key=f"{version}:{role}:{name}"
                descriptor="\n".join(["u2rosv2.agibot.x2.v1",item["archive"]["sha256"],version,role,name,typ,""])
                sha=hashlib.sha256(descriptor.encode("ascii")).hexdigest()
                motion=role=="publish" and typ.rsplit("/",1)[-1] in {"JointCommandArray","HandCommandArray","McLocomotionVelocity","UpperBodyCommandArray"}
                guarded=motion or role=="call" and typ.rsplit("/",1)[-1] in {
                    "ExecuteActionResource","MigrateSystemState","SetMcAction","SetMcInputSource","SetMcPresetMotion",
                    "SetAgentPropertiesRequest"} or role=="publish" and name in {
                    "/aima/te/pnc_task_request","/integrated_command","/relocalization_pose"}
                route=dict(version=version,role=role,endpoint=name,type=typ,request=request,response=response,
                           sha256=sha,motion=motion,requires_interlock=guarded)
                if key in entries and route != entries[key]:
                    raise ValueError(f"conflicting endpoint types {key}")
                entries[key]=route
    rs=[]; cpp=[]
    for key,e in sorted(entries.items()):
        digest=bytes.fromhex(e["sha256"])
        ver=sum(int(x)<<s for x,s in zip(e["version"].split("."),(16,8,0)))
        roles={"read":0,"publish":1,"call":2}
        cpp.append("{{"+",".join(hex(w)+"ULL" for w in struct.unpack("<4Q",digest))+"},"
                   +",".join(hex(x)+"u" for x in (ver,roles[e["role"]],type_id(e["request"]) if e["request"] else 0,
                                                   type_id(e["response"]) if e["response"] else 0))+","+str(e["motion"]).lower()+"},")
        rs.append('Route { key: "'+key+'", operation: "agibot.'+e["role"]+'", digest: ['+
                  ",".join(str(b) for b in digest)+"] },")
    sdk.write_text(json.dumps(entries,sort_keys=True,ensure_ascii=False,separators=(",",":"))+"\n")
    runtime.write_text("// Generated AgiBot endpoint contracts.\n"+"\n".join(cpp)+"\n")
    deployer.write_text("// Generated from the exact AimDK release catalogs.\npub static ROUTES: &[Route] = &[\n"+"\n".join(rs)+"\n];\n")
    if native:
        native.write_text("// Same order as platform_agibot_routes.inc.\n"+"\n".join(json.dumps(k)+"," for k in sorted(entries))+"\n")


if __name__ == "__main__":
    main(*(Path(p) for p in sys.argv[1:]))
