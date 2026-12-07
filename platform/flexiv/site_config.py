"""Resolve a reviewed Flexiv route to the deployment's ROS namespace and QoS."""
import json
import os
import re
from pathlib import Path

def target(key,route):
    config=os.environ.get("FLEXIV_SITE_BINDINGS")
    binding=json.loads(Path(config).read_bytes()).get(key) if config else None
    name=route["endpoint"]
    remapped=binding is not None and "name" in binding
    if binding is not None and binding.get("contract_sha256")!=route["sha256"]:raise PermissionError("Flexiv site contract mismatch")
    if route["site_bound"] and not remapped:raise PermissionError("missing approved Flexiv graph binding")
    if remapped:name=binding["name"]
    elif route.get("namespace_mode") in ("robot","left_robot","right_robot","controller_left_robot","controller_right_robot"):
        mode=route["namespace_mode"];side="left" if "left" in mode else "right" if "right" in mode else ""
        serial=os.environ.get("FLEXIV_ROBOT_SN","").replace("-","_").replace(" ","_")
        segment=os.environ.get("FLEXIV_"+side.upper()+"_ROBOT_SN","") if side else serial
        segment=segment.replace("-","_").replace(" ","_")
        if not segment and side and serial:segment=side+"_"+serial
        if not re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*",segment):
            raise ValueError("provide a valid robot serial namespace or a digest-bound remap")
        parts=name.strip("/").split("/")
        parts[1 if mode.startswith("controller_") else 0]=segment
        prefix=os.environ.get("FLEXIV_ROS_NAMESPACE","/") if mode.startswith("controller_") else "/"
        name=prefix.rstrip("/")+"/"+"/".join(parts)
    elif not route["absolute"]:
        namespace=os.environ.get("FLEXIV_ROS_NAMESPACE","/")
        name=namespace.rstrip("/")+"/"+name.lstrip("/")
    if not isinstance(name,str) or not re.fullmatch(r"/[A-Za-z_]\w*(?:/[A-Za-z_]\w*)*",name,re.ASCII):
        raise ValueError("invalid Flexiv ROS graph name")
    domain=os.environ.get("FLEXIV_DOMAIN_OVERRIDE",route["domain"])
    if domain is not None:
        domain=int(domain)
        if not 0<=domain<=232:raise ValueError("invalid ROS domain")
    return name,domain

def ros_qos(label):
    from rclpy.qos import QoSProfile,ReliabilityPolicy,DurabilityPolicy,qos_profile_system_default
    if label=="system-default":return qos_profile_system_default
    if label in ("action-status","static-tf","transient-1"):
        return QoSProfile(depth=1,reliability=ReliabilityPolicy.RELIABLE,durability=DurabilityPolicy.TRANSIENT_LOCAL)
    if label=="default":label="depth-10"
    m=re.fullmatch(r"(depth|best-effort)-([1-9][0-9]*)",label)
    if not m:raise ValueError("unknown Flexiv QoS")
    return QoSProfile(depth=int(m[2]),reliability=ReliabilityPolicy.RELIABLE if m[1]=="depth" else ReliabilityPolicy.BEST_EFFORT,durability=DurabilityPolicy.VOLATILE)
