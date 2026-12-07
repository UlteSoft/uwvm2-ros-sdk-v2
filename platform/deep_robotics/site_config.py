"""Resolve only the robot graph selected by the reviewed deployment attachment."""
import json
import os
import re
from pathlib import Path

def target(key,route):
    name=route["endpoint"]
    if route["site_bound"]:
        site=os.environ.get("DEEP_ROBOTICS_SITE_BINDINGS")
        binding=json.loads(Path(site).read_bytes()).get(key) if site else None
        if not binding or binding.get("contract_sha256")!=route["sha256"]:
            raise PermissionError("missing reviewed graph name")
        name=binding["name"]
    if not re.fullmatch(r"/[A-Za-z_]\w*(?:/[A-Za-z_]\w*)*",name,re.ASCII):
        raise ValueError("invalid ROS graph name")
    domain=os.environ.get("DEEP_ROBOTICS_DOMAIN_OVERRIDE",route["domain"])
    if domain is not None:
        domain=int(domain)
        if not 0<=domain<=232:raise ValueError("invalid ROS domain")
    return name,domain

def ros_qos(label):
    from rclpy.qos import QoSProfile,ReliabilityPolicy,DurabilityPolicy
    depth,reliability={"best-effort-1":(1,False),"sensor data":(5,False),"default":(10,True),"depth-1":(1,True)}[label]
    return QoSProfile(depth=depth,reliability=ReliabilityPolicy.RELIABLE if reliability else ReliabilityPolicy.BEST_EFFORT,
                      durability=DurabilityPolicy.VOLATILE)

