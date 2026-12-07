"""ROS 2 backend for an admitted, single-endpoint AgiBot driver."""
import importlib
import json
import time
from pathlib import Path
import rclpy
from rclpy.context import Context
from rclpy.executors import SingleThreadedExecutor
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy
from rclpy.serialization import deserialize_message, serialize_message
from rosidl_runtime_py.utilities import get_message, get_service
from aimdk import AimDK


class RosEndpoint:
    def __init__(self,key,interlock=None):
        route=json.loads(Path(__file__).with_name("routes.json").read_text())[key]
        self.api=AimDK(route["version"])
        self.route=route
        self.interlock=interlock
        if route["requires_interlock"] and self.interlock is None:
            self.interlock=importlib.import_module("uwros_agibot_interlock")
        self.context=Context()
        rclpy.init(context=self.context)
        self.node=rclpy.create_node("uwros_agibot_driver",context=self.context,use_global_arguments=False,
                                    enable_rosout=False,start_parameter_services=False)
        self.executor=SingleThreadedExecutor(context=self.context)
        self.executor.add_node(self.node)
        meta=next(e for e in self.api.endpoints if (e["name"],e["type"])==(route["endpoint"],route["type"]))
        text=meta.get("qos","").upper()
        qos=QoSProfile(depth=10)
        if "BEST_EFFORT" in text:qos.reliability=ReliabilityPolicy.BEST_EFFORT
        elif "RELIABLE" in text:qos.reliability=ReliabilityPolicy.RELIABLE
        elif route["role"]=="read":qos.reliability=ReliabilityPolicy.BEST_EFFORT
        if "TRANSIENT_LOCAL" in text:qos.durability=DurabilityPolicy.TRANSIENT_LOCAL
        elif "VOLATILE" in text:qos.durability=DurabilityPolicy.VOLATILE
        name=route["endpoint"]
        self.latest=None
        if route["role"]=="call":
            self.type=get_service(route["type"])
            self._verify(route["request"],self.type.Request,set())
            self._verify(route["response"],self.type.Response,set())
            self.handle=self.node.create_client(self.type,name)
        else:
            self.type=get_message(route["type"])
            self._verify(route["type"],self.type,set())
            if route["role"]=="read":
                self.handle=self.node.create_subscription(self.type,name,self._receive,qos,raw=True)
            else:self.handle=self.node.create_publisher(self.type,name,qos)

    def _verify(self,name,cls,seen):
        if name in seen:return
        seen.add(name)
        expected=self.api.records[name]["fields"]
        installed=list(cls.get_fields_and_field_types().items())
        if [f[0] for f in expected]!=[k for k,_ in installed]:
            raise ValueError(f"installed AimDK field names disagree with {name}")
        aliases={"boolean":"bool","double":"float64","float":"float32","octet":"byte"}
        for field,slot in zip(expected,cls.SLOT_TYPES):
            base=getattr(slot,"value_type",slot)
            if type(slot).__name__=="BoundedSequence":
                raise ValueError(f"unexpected bounded sequence at {name}.{field[0]}")
            shape=(slot.size if hasattr(slot,"size") else -1) if base is not slot else 0
            if hasattr(base,"namespaces"):actual="/".join((*base.namespaces,base.name))
            elif hasattr(base,"typename"):actual=aliases.get(base.typename,base.typename)
            else:actual="string" if type(base).__name__=="UnboundedString" else ""
            # ROSIDL maps legacy 'char' declarations to IDL uint8.
            if (actual!=field[1] and {actual,field[1]}!={"char","uint8"}) or shape!=field[2]:
                raise ValueError(f"installed AimDK field differs at {name}.{field[0]}: {actual}[{shape}]")
            if "/" in actual:self._verify(actual,get_message(actual),seen)

    def _receive(self,sample):
        self.latest=sample

    def _until(self,predicate,deadline):
        while True:
            remaining=(deadline-time.monotonic_ns())/1e9
            if remaining<=0:raise TimeoutError(self.route["endpoint"])
            if predicate():return
            self.executor.spin_once(timeout_sec=min(remaining,.02))

    def arm_device_watchdog(self,data,deadline):
        return bool(self.interlock and self.interlock.arm(self.route["endpoint"],
                    self.api.decode(self.route["request"],data),deadline))

    def safe_stop(self):
        self.interlock.stop(self.route["endpoint"])

    def transact(self,data,deadline):
        if time.monotonic_ns()>=deadline:raise TimeoutError(self.route["endpoint"])
        role=self.route["role"]
        if role=="publish":
            if self.route["requires_interlock"]:
                self._until(lambda:self.handle.get_subscription_count()>0,deadline)
            self.handle.publish(data)
            return b""
        if role=="read":
            self._until(lambda:self.latest is not None,deadline)
            wire,self.latest=self.latest,None
        else:
            self._until(self.handle.service_is_ready,deadline)
            future=self.handle.call_async(deserialize_message(data,self.type.Request))
            try:self._until(future.done,deadline)
            finally:
                if not future.done():self.handle.remove_pending_request(future)
            wire=serialize_message(future.result())
        # Publish only the declared values. Native alignment holes and unused RMW
        # capacity can contain old allocator bytes.
        typ=self.route["response"]
        return self.api.encode(typ,self.api.decode(typ,wire,rmw_buffer=True))

    def close(self):
        self.executor.remove_node(self.node)
        self.node.destroy_node()
        self.executor.shutdown()
        self.context.shutdown()
