"""One reviewed WrosDeployer attachment to a Dobot ROS 1 or ROS 2 endpoint."""
import importlib
import json
from pathlib import Path
import io
import inspect
from contextlib import contextmanager
import os
import re
import threading
import time
from dobot import HERE,MAX_FRAME,Dobot,catalog
from site_config import target,ros_qos

_foxy_init_lock=threading.Lock()

@contextmanager
def domain_options(rclpy,domain):
    if domain is None:
        yield {}
    elif "domain_id" in inspect.signature(rclpy.init).parameters:
        yield {"domain_id":domain}
    else:
        # Foxy selects the domain from the environment while creating a context and node.
        with _foxy_init_lock:
            previous=os.environ.get("ROS_DOMAIN_ID")
            os.environ["ROS_DOMAIN_ID"]=str(domain)
            try:yield {}
            finally:
                if previous is None:os.environ.pop("ROS_DOMAIN_ID",None)
                else:os.environ["ROS_DOMAIN_ID"]=previous

def io_timeout(deadline):
    # None selects blocking I/O. Executor polling still uses short wakeups.
    return None if deadline == (1 << 63) - 1 else remaining(deadline)


def remaining(deadline):
    t=(deadline-time.monotonic_ns())/1e9
    if t<=0:raise TimeoutError("Dobot attachment expired")
    return t

def ros2_class(name,service=False):
    from rosidl_runtime_py.utilities import get_action,get_message,get_service
    if "/action/" not in name:return (get_service if service else get_message)(name)
    base,part=name.rsplit("/",1)
    action,suffix=part.split("_",1)
    cls=get_action(base+"/"+action)
    if suffix in ("Goal","Feedback","Result"):return getattr(cls,suffix)
    return getattr(cls.Impl,{"FeedbackMessage":"FeedbackMessage","SendGoal":"SendGoalService","GetResult":"GetResultService"}[suffix])

def verify(api,name,cls,loader,seen=None):
    seen=set() if seen is None else seen
    if name in seen:return
    seen.add(name)
    if cls is None:raise ValueError("missing installed ROS type "+name)
    installed=[]
    if api.release["ros"]==1:
        for field,slot in zip(cls.__slots__,cls._slot_types):
            m=re.fullmatch(r"([\w/]+)(?:\[(\d*)\])?",slot)
            if not m:raise ValueError(slot)
            t,n=m.groups()
            if t in ("time","duration"):t="builtin_interfaces/msg/"+t.title()
            elif "/" in t:t=t.replace("/","/msg/")
            installed.append((field,t,0 if n is None else int(n) if n else -1,None))
    else:
        aliases={"boolean":"bool","float":"float32","double":"float64","octet":"byte"}
        for field,slot in zip(cls.get_fields_and_field_types(),cls.SLOT_TYPES):
            inner=getattr(slot,"value_type",slot)
            count=getattr(slot,"size",-1) if inner is not slot else 0
            if type(slot).__name__=="BoundedSequence":count=-1-slot.maximum_size
            if hasattr(inner,"namespaces"):t="/".join((*inner.namespaces,inner.name))
            else:
                typ=getattr(inner,"typename","string" if type(inner).__name__ in ("UnboundedString","BoundedString") else None)
                t=aliases.get(typ,typ)
            installed.append((field,t,count,getattr(inner,"maximum_size",None)))
    fields=api.records[name]["fields"]
    if len(fields)!=len(installed):raise ValueError("installed field count differs for "+name)
    for (f,t,n,bound),(field,typ,count,installed_bound) in zip(fields,installed):
        if field!=f or count!=n or bound!=installed_bound or (t!=typ and not (api.release["ros"]==2 and {t,typ}=={"char","uint8"})):
            raise ValueError("installed ROS field differs at "+name+"."+f)
        if "/" in t and not (api.release["ros"]==1 and t.startswith("builtin_interfaces/")):verify(api,t,loader(t),loader,seen)

class RosEndpoint:
    def __init__(self,key,interlock=None):
        self.key=key
        self.route=catalog(HERE/"routes.json")[key]
        self.api=Dobot(self.route["version"])
        self.topic,domain=target(key,self.route)
        self.role=self.route["role"]
        self.operator=None
        self.interlock=interlock
        if self.route.get("site_only") or self.route.get("site_message"):
            from operator_backend import OperatorEndpoint
            self.operator=OperatorEndpoint(key,dict(self.route,bound_name=self.topic,bound_domain=domain),self.api)
            return
        if self.route["requires_interlock"] and interlock is None:
            self.interlock=importlib.import_module("uwros_dobot_interlock")
        self.ros1=self.api.release["ros"]==1
        self.condition=threading.Condition();self.latest=None
        if self.ros1:
            import rospy
            from roslib.message import get_message_class,get_service_class
            load=lambda name:get_message_class(name.replace("/msg/","/"))
            self.cls=get_service_class(self.route["type"].replace("/srv/","/")) if self.role=="call" else load(self.route["type"])
            if self.role=="call":
                verify(self.api,self.route["request"],self.cls._request_class,load);verify(self.api,self.route["response"],self.cls._response_class,load)
            else:verify(self.api,self.route["type"],self.cls,load)
            rospy.init_node("uwros_dobot_driver",anonymous=True,disable_signals=True,argv=[])
            if self.role=="call":self.handle=rospy.ServiceProxy(self.topic,self.cls)
            elif self.role=="read":self.handle=rospy.Subscriber(self.topic,self.cls,self._receive_ros1,queue_size=1)
            else:self.handle=rospy.Publisher(self.topic,self.cls,queue_size=None)
        else:
            import rclpy
            from rclpy.context import Context
            from rclpy.executors import SingleThreadedExecutor
            from rclpy.qos import QoSProfile,ReliabilityPolicy,DurabilityPolicy
            self.cls=ros2_class(self.route["type"],self.role=="call")
            if self.role=="call":
                verify(self.api,self.route["request"],self.cls.Request,ros2_class);verify(self.api,self.route["response"],self.cls.Response,ros2_class)
            else:verify(self.api,self.route["type"],self.cls,ros2_class)
            self.context=Context()
            with domain_options(rclpy,domain) as options:
                rclpy.init(context=self.context,**options)
                self.node=rclpy.create_node("uwros_dobot_driver",context=self.context,use_global_arguments=False,enable_rosout=False,start_parameter_services=False)
            self.executor=SingleThreadedExecutor(context=self.context);self.executor.add_node(self.node)
            if self.role=="call":self.handle=self.node.create_client(self.cls,self.topic)
            elif self.role=="read":
                self.handle=self.node.create_subscription(self.cls,self.topic,self._receive,ros_qos(self.route["qos"]),raw=True)
            else:self.handle=self.node.create_publisher(self.cls,self.topic,ros_qos(self.route["qos"]))

    def _receive(self,data):
        if len(data)<=MAX_FRAME:
            with self.condition:self.latest=data;self.condition.notify()
    def _receive_ros1(self,msg):
        b=io.BytesIO();msg.serialize(b);self._receive(b.getvalue())
    def arm_device_watchdog(self,data,deadline):
        if self.operator:return self.operator.arm_device_watchdog(data,deadline)
        value=self.api._unframe(self.route["request"],data)
        if self.route["type"].endswith("/TcpDashboard"):
            path=os.environ.get("DOBOT_SITE_BINDINGS")
            config=json.loads(Path(path).read_bytes()).get(self.key,{}) if path else {}
            if config.get("contract_sha256")!=self.route["sha256"] or value not in config.get("allowed_requests",[]):return False
        return self.interlock.arm(self.topic,value,deadline)
    def safe_stop(self):
        if self.operator:self.operator.safe_stop()
        else:self.interlock.stop(self.topic)

    def _call_ros1(self,wire,deadline):
        import rospy
        from rospy.impl.tcpros_base import TCPROSTransport
        req=self.cls._request_class().deserialize(wire)
        self.handle.wait_for_service(timeout=io_timeout(deadline))
        uri=self.handle._get_service_uri(req);host,port=rospy.core.parse_rosrpc_uri(uri)
        transport=TCPROSTransport(self.handle.protocol,self.handle.resolved_name)
        try:
            transport.connect(host,port,uri,timeout=io_timeout(deadline))
            transport.socket.settimeout(io_timeout(deadline));transport.send_message(req,1)
            transport.socket.settimeout(io_timeout(deadline));answers=transport.receive_once()
            if len(answers)!=1:raise ValueError("invalid ROS 1 response count")
            b=io.BytesIO();answers[0].serialize(b);return b.getvalue()
        finally:transport.close()

    def transact(self,data,deadline):
        if self.operator:return self.operator.transact(data,deadline)
        req=self.route["request"]
        if req:self.api._unframe(req,data)
        elif data:raise ValueError("read requires an empty request")
        wire=bytes(data[1:]);remaining(deadline)
        if self.role=="call" and self.ros1:result=self._call_ros1(wire,deadline)
        elif self.role=="call":
            from rclpy.serialization import serialize_message,deserialize_message
            while not self.handle.wait_for_service(timeout_sec=min(remaining(deadline),.04)):pass
            future=self.handle.call_async(deserialize_message(wire,self.cls.Request))
            try:
                while not future.done():self.executor.spin_once(timeout_sec=min(remaining(deadline),.04))
                result=serialize_message(future.result())
            finally:
                if not future.done():self.handle.remove_pending_request(future)
        else:
            while True:
                left=remaining(deadline)
                if self.role=="read":
                    with self.condition:
                        if self.latest is not None:result,self.latest=self.latest,None;break
                        if self.ros1:self.condition.wait(min(left,.02))
                else:
                    peers=self.handle.get_num_connections() if self.ros1 else self.handle.get_subscription_count()
                    if peers:
                        self.handle.publish(self.cls().deserialize(wire) if self.ros1 else wire)
                        return b""
                    if self.ros1:time.sleep(min(left,.02))
                if not self.ros1:self.executor.spin_once(timeout_sec=min(remaining(deadline),.02))
        remaining(deadline)
        t=self.route["response"]
        return b"\0"+self.api.encode(t,self.api.decode(t,result,rmw_buffer=not self.ros1))
    def close(self):
        if self.operator:self.operator.close()
        elif self.ros1:
            if self.role=="call":self.handle.close()
            else:self.handle.unregister()
        else:
            self.executor.remove_node(self.node);self.node.destroy_node();self.executor.shutdown();self.context.shutdown()
