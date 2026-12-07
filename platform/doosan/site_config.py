"""Resolve a reviewed Doosan route to the deployment's ROS namespace and QoS."""
import json
import os
import re
from pathlib import Path

def target(key,route):
    config=os.environ.get("DOOSAN_SITE_BINDINGS")
    binding=json.loads(Path(config).read_bytes()).get(key) if config else None
    name=route["endpoint"]
    remapped=binding is not None and "name" in binding
    if binding is not None and binding.get("contract_sha256")!=route["sha256"]:raise PermissionError("Doosan site contract mismatch")
    if route["site_bound"] and not remapped:raise PermissionError("missing approved Doosan graph binding")
    if remapped:name=binding["name"]
    elif not route["absolute"]:
        ros1=route["transport"]=="ros1"
        robot=os.environ.get("DOOSAN_ROBOT_NAME","dsr01");model=os.environ.get("DOOSAN_ROBOT_MODEL","m1013")
        default="/"+(robot+model if ros1 else robot)
        mode=route.get("namespace_mode")
        namespace=os.environ.get("DOOSAN_ROS_NAMESPACE",default)
        if mode=="model":namespace="/"+os.environ.get("DOOSAN_ROBOT_MODEL","m1013")
        if mode=="robot" and "DOOSAN_ROS_NAMESPACE" not in os.environ:namespace="/"+os.environ.get("DOOSAN_ROBOT_NAME","dsr01")
        name=namespace.rstrip("/")+"/"+name.lstrip("/")
    if not isinstance(name,str) or not re.fullmatch(r"/[A-Za-z_]\w*(?:/[A-Za-z_]\w*)*",name,re.ASCII):
        raise ValueError("invalid Doosan ROS graph name")
    domain=os.environ.get("DOOSAN_DOMAIN_OVERRIDE",route["domain"])
    if domain is not None:
        domain=int(domain)
        if not 0<=domain<=232:raise ValueError("invalid ROS domain")
    return name,domain

def ros_qos(label):
    from rclpy.qos import QoSProfile,ReliabilityPolicy,DurabilityPolicy,qos_profile_system_default
    if label=="system-default":return qos_profile_system_default
    if label=="action-status":
        return QoSProfile(depth=1,reliability=ReliabilityPolicy.RELIABLE,durability=DurabilityPolicy.TRANSIENT_LOCAL)
    if label=="default":label="depth-10"
    m=re.fullmatch(r"(depth|best-effort)-([1-9][0-9]*)",label)
    if not m:raise ValueError("unknown Doosan QoS")
    return QoSProfile(depth=int(m[2]),reliability=ReliabilityPolicy.RELIABLE if m[1]=="depth" else ReliabilityPolicy.BEST_EFFORT,durability=DurabilityPolicy.VOLATILE)
