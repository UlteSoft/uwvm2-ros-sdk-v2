"""Robot-side endpoint for native Booster Fast DDS topics and ROS 2 topics/services."""
import importlib
import json
import os
import re
import time
from pathlib import Path
from booster import Booster, MAX_FRAME
from policy import request_parameters, site_rpc_body

def verify(api, name, cls, resolve, seen=None):
    seen=set() if seen is None else seen
    if name in seen:return
    seen.add(name)
    expected=api.records[name]["fields"]
    slots=list(zip(cls.get_fields_and_field_types(),cls.SLOT_TYPES))
    if len(slots)!=len(expected):raise ValueError("installed field count differs for "+name)
    aliases={"boolean":"bool","double":"float64","float":"float32","octet":"byte"}
    for (field,kind,n,_),(installed,slot) in zip(expected,slots):
        elem=getattr(slot,"value_type",slot)
        count=getattr(slot,"size",-1) if elem is not slot else 0
        if hasattr(elem,"namespaces"):typ="/".join((*elem.namespaces,elem.name))
        else:typ=aliases.get(getattr(elem,"typename",None),getattr(elem,"typename","string" if type(elem).__name__=="UnboundedString" else None))
        if (installed!=field or n!=count or type(slot).__name__=="BoundedSequence"
                or kind!=typ and {kind,typ}!={"uint8","char"}):
            raise ValueError("installed layout differs at "+name+"."+field)
        if "/" in kind:verify(api,kind,resolve(kind),resolve,seen)

def remaining(deadline):
    left=(deadline-time.monotonic_ns())/1e9
    if left<=0:raise TimeoutError("Booster request expired")
    return left

class RosEndpoint:
    def __init__(self,key,interlock=None):
        self.route=json.loads(Path(__file__).with_name("routes.json").read_bytes())[key]
        self.api=Booster(self.route["version"])
        self.interlock=interlock
        if self.route["requires_interlock"] and interlock is None:
            self.interlock=importlib.import_module("uwros_booster_interlock")
        scope=os.environ.get("BOOSTER_ROBOT_NAME","")
        if scope and not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]{0,62}",scope):raise ValueError("invalid Booster robot namespace")
        self.topic=("/"+scope if scope else "")+self.route["endpoint"]
        self.native=None
        if self.route["transport"]=="vendor_rpc":
            from dds_backend import VendorRpc
            self.native=VendorRpc(self.route)
            return
        if self.route["transport"]=="dds":
            from dds_backend import VendorChannel
            self.native=VendorChannel(self.route)
            return
        import rclpy
        from rclpy.context import Context
        from rclpy.executors import SingleThreadedExecutor
        from rclpy.qos import QoSProfile, ReliabilityPolicy
        from rosidl_runtime_py.utilities import get_message,get_service
        self.role=self.route["role"];self.latest=None
        if self.role=="call":
            self.cls=get_service(self.route["type"])
            verify(self.api,self.route["request"],self.cls.Request,get_message)
            verify(self.api,self.route["response"],self.cls.Response,get_message)
        else:
            self.cls=get_message(self.route["type"])
            verify(self.api,self.route["type"],self.cls,get_message)
        self.context=Context();rclpy.init(context=self.context)
        self.node=rclpy.create_node("uwros_booster_driver",context=self.context,use_global_arguments=False,
                                    enable_rosout=False,start_parameter_services=False)
        self.executor=SingleThreadedExecutor(context=self.context);self.executor.add_node(self.node)
        topic=self.topic
        if self.role=="call":self.handle=self.node.create_client(self.cls,topic)
        elif self.role=="read":
            qos=QoSProfile(depth=1,reliability=ReliabilityPolicy.BEST_EFFORT)
            self.handle=self.node.create_subscription(self.cls,topic,self._receive,qos,raw=True)
        else:self.handle=self.node.create_publisher(self.cls,topic,1)

    def _receive(self,data):
        if len(data)<=MAX_FRAME:self.latest=data
    def arm_device_watchdog(self, data, deadline):
        val=self.api._unframe(self.route["request"],data)
        request_parameters(self.route,val)
        return self.interlock.arm(self.topic,val,deadline)
    def safe_stop(self):self.interlock.stop(self.topic)
    def transact(self,data,deadline):
        r=self.route;req=r["request"]
        if req:
            value=self.api._unframe(req,data)
            request_parameters(r,value)
            if r.get("operation")=="PlaySound":site_rpc_body(r,value["msg"])
        elif data:raise ValueError("nonempty read request")
        remaining(deadline)
        if r["transport"]=="vendor_rpc":
            reply=self.native.call(site_rpc_body(r,value["msg"]),deadline)
            remaining(deadline)
            return b"\0"+self.api.encode(r["response"],reply)
        if self.native:
            result=self.native.exchange(data[1:] if req else b"",deadline)
        elif self.role=="read":
            while self.latest is None:self.executor.spin_once(timeout_sec=min(remaining(deadline),.04))
            result,self.latest=self.latest,None
        elif self.role=="publish":
            while not self.handle.get_subscription_count():self.executor.spin_once(timeout_sec=min(remaining(deadline),.03))
            remaining(deadline);self.handle.publish(bytes(data[1:]));return b""
        else:
            from rclpy.serialization import deserialize_message,serialize_message
            while not self.handle.wait_for_service(timeout_sec=min(remaining(deadline),.05)):pass
            remaining(deadline);f=self.handle.call_async(deserialize_message(bytes(data[1:]),self.cls.Request))
            try:
                while not f.done():self.executor.spin_once(timeout_sec=min(remaining(deadline),.04))
                result=serialize_message(f.result())
            finally:
                if not f.done():self.handle.remove_pending_request(f)
        remaining(deadline)
        if not r["response"]:return b""
        value=self.api.decode(r["response"],result,rmw_buffer=True)
        return b"\0"+self.api.encode(r["response"],value)
    def close(self):
        if self.native:self.native.close()
        else:
            self.executor.remove_node(self.node);self.node.destroy_node();self.executor.shutdown();self.context.shutdown()
