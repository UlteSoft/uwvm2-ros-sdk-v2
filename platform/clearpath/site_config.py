"""Resolve deployment-owned ROS names, domains and the documented Clearpath QoS."""
import json
import os
from pathlib import Path
import re

def valid_name(value):
    return bool(re.fullmatch(r"/(?:[A-Za-z_][A-Za-z0-9_]*)(?:/[A-Za-z_][A-Za-z0-9_]*)*",value))

def target(key,route):
    name=route["endpoint"]
    if route["site_bound"]:
        path=os.environ.get("CLEARPATH_SITE_BINDINGS")
        row=json.loads(Path(path).read_bytes()).get(key) if path else None
        if not row or row.get("contract_sha256")!=route["sha256"]:
            raise PermissionError("missing exact Clearpath site binding")
        name=row["name"]
    idx=os.environ.get("CLEARPATH_INSTANCE_INDEX","0")
    if not re.fullmatch(r"0|[1-9][0-9]{0,8}",idx):raise ValueError("invalid Clearpath instance index")
    sensor=os.environ.get("CLEARPATH_SENSOR_TYPE","")
    if "{sensor}" in name and not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*",sensor):raise ValueError("site sensor type required")
    name=name.replace("#",idx).replace("{sensor}",sensor)
    scope=os.environ.get("CLEARPATH_ROS_NAMESPACE","").strip("/")
    if scope and not valid_name("/"+scope):raise ValueError("invalid Clearpath robot namespace")
    if scope and not route["absolute"]:name="/"+scope+"/"+name.lstrip("/")
    if not valid_name(name):raise ValueError("invalid Clearpath ROS endpoint")
    domain=os.environ.get("CLEARPATH_DOMAIN_OVERRIDE")
    domain=int(domain) if domain is not None else route["domain"]
    if domain is not None and not 0<=domain<=232:raise ValueError("invalid Clearpath ROS domain")
    return name,domain

def ros_qos(label):
    from rclpy.qos import QoSProfile,ReliabilityPolicy,DurabilityPolicy
    policy=label.lower().strip().replace("_"," ")
    policies={"state":(20,True,True),"shallow state":(1,True,True),"streaming":(5,False,False),
              "streaming latched":(20,False,True),"sensor data":(5,False,False),"transient local":(1,True,True),
              "latched":(1,True,True),"action-status":(1,True,True),"default":(10,True,False),
              "system default":(10,True,False),"services default":(10,True,False)}
    if policy=="system default":
        from rclpy.qos import qos_profile_system_default
        return qos_profile_system_default
    if policy not in policies:raise ValueError("unsupported Clearpath QoS "+label)
    depth,reliable,sticky=policies[policy]
    return QoSProfile(depth=depth,reliability=ReliabilityPolicy.RELIABLE if reliable else ReliabilityPolicy.BEST_EFFORT,
                      durability=DurabilityPolicy.TRANSIENT_LOCAL if sticky else DurabilityPolicy.VOLATILE)

