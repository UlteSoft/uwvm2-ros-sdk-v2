"""Resolve a reviewed Kinova route to the deployment's ROS namespace and QoS."""
import json
import os
import re
from pathlib import Path

def target(key,route):
    config=os.environ.get("KINOVA_SITE_BINDINGS")
    binding=json.loads(Path(config).read_bytes()).get(key) if config else None
    name=route["endpoint"]
    remapped=binding is not None and "name" in binding
    if binding is not None and binding.get("contract_sha256")!=route["sha256"]:raise PermissionError("Kinova site contract mismatch")
    if route["site_bound"] and not remapped:raise PermissionError("missing approved Kinova graph binding")
    if remapped:name=binding["name"]
    elif name.startswith("/~"):
        # A private ROS 1 name is resolved within the owning node, including its launch remap.
        scope = route.get("namespace_mode", "")
        default_node = scope.split(":", 1)[1] if scope.startswith("private:") else None
        node = os.environ.get("KINOVA_ROS_NODE_NAME", default_node)
        if not node:
            raise ValueError("Kinova private endpoint needs its ROS node name")
        namespace = os.environ.get("KINOVA_ROS_NAMESPACE", "/").rstrip("/")
        prefix = node if node.startswith("/") else namespace + "/" + node
        name = prefix.rstrip("/") + "/" + name[2:].lstrip("/")
    elif not route["absolute"]:
        namespace=os.environ.get("KINOVA_ROS_NAMESPACE","/")
        name=namespace.rstrip("/")+"/"+name.lstrip("/")
    if not isinstance(name,str) or not re.fullmatch(r"/[A-Za-z_]\w*(?:/[A-Za-z_]\w*)*",name,re.ASCII):
        raise ValueError("invalid Kinova ROS graph name")
    domain=os.environ.get("KINOVA_DOMAIN_OVERRIDE",route["domain"])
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
    if not m:raise ValueError("unknown Kinova QoS")
    return QoSProfile(depth=int(m[2]),reliability=ReliabilityPolicy.RELIABLE if m[1]=="depth" else ReliabilityPolicy.BEST_EFFORT,durability=DurabilityPolicy.VOLATILE)
