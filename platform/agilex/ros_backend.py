"""Robot-side ROS endpoint for one reviewed AgileX attachment."""
import importlib
import io
import json
import re
import threading
import time
from pathlib import Path
from agilex import AgileX, MAX_FRAME


def verify(api, name, cls, resolve, seen=None):
    """Check every installed field, including fixed lengths and nested message identity."""
    seen = set() if seen is None else seen
    if name in seen:
        return
    seen.add(name)
    ros1 = api.release["ros"] == 1
    if ros1:
        slots = []
        for n, definition in zip(cls.__slots__, cls._slot_types):
            match = re.fullmatch(r'([\w/]+)(?:\[(\d*)\])?', definition)
            if not match:
                raise ValueError(definition)
            kind, count = match.groups()
            if kind in ("time","duration"):
                kind = "builtin_interfaces/msg/"+kind.title()
            elif "/" in kind:
                kind = kind.replace("/","/msg/")
            slots.append((n, kind, 0 if count is None else int(count) if count else -1))
    else:
        slots = []
        aliases = {"boolean":"bool","double":"float64","float":"float32","octet":"byte"}
        for n, slot in zip(cls.get_fields_and_field_types(), cls.SLOT_TYPES):
            elem = getattr(slot,"value_type",slot)
            if type(slot).__name__=="BoundedSequence":
                raise ValueError("unexpected sequence bound for "+name+"."+n)
            count = (slot.size if hasattr(slot,"size") else -1) if elem is not slot else 0
            if hasattr(elem,"namespaces"):
                kind = "/".join((*elem.namespaces,elem.name))
            elif hasattr(elem,"typename"):
                kind = aliases.get(elem.typename,elem.typename)
            else:
                kind = "string" if type(elem).__name__=="UnboundedString" else ""
            slots.append((n,kind,count))
    expected = api.records[name]["fields"]
    if len(slots)!=len(expected):
        raise ValueError("installed field count differs for "+name)
    for (n,kind,count), (field,typ,size,_) in zip(slots,expected):
        same = kind==typ or not ros1 and {kind,typ}=={"char","uint8"}
        if not same or n!=field or count!=size:
            raise ValueError("installed layout differs at "+name+"."+field)
        if "/" in kind and not (ros1 and kind.startswith("builtin_interfaces/")):
            verify(api,kind,resolve(kind),resolve,seen)


class RosEndpoint:
    def __init__(self, key, interlock=None):
        self.route = json.loads(Path(__file__).with_name("routes.json").read_text())[key]
        self.api = AgileX(self.route["version"])
        self.interlock = interlock
        if self.route["requires_interlock"] and self.interlock is None:
            self.interlock = importlib.import_module("uwros_agilex_interlock")
        self.latest = None
        self.condition = threading.Condition()
        self.ros1 = self.api.release["ros"]==1
        if self.ros1:
            import rospy
            from roslib.message import get_message_class, get_service_class
            load = lambda typ: get_message_class(typ.replace("/msg/","/"))
            if self.route["role"]=="call":
                self.cls = get_service_class(self.route["type"].replace("/srv/","/"))
                verify(self.api,self.route["request"],self.cls._request_class,load)
                verify(self.api,self.route["response"],self.cls._response_class,load)
            else:
                self.cls = load(self.route["type"])
                verify(self.api,self.route["type"],self.cls,load)
            rospy.init_node("uwros_agilex_driver",anonymous=True,disable_signals=True,argv=[])
            name = self.route["endpoint"]
            if self.route["role"]=="read":
                self.handle = rospy.Subscriber(name,self.cls,self._receive_one,queue_size=1)
            else:
                if self.route["role"]=="call":
                    self.handle = rospy.ServiceProxy(name,self.cls)
                    return
                # Synchronous publishing prevents queued commands from outliving their review.
                self.handle = rospy.Publisher(name,self.cls,queue_size=None)
        else:
            import rclpy
            from rclpy.context import Context
            from rclpy.executors import SingleThreadedExecutor
            from rclpy.qos import QoSProfile, ReliabilityPolicy
            from rosidl_runtime_py.utilities import get_message
            self.cls = get_message(self.route["type"])
            verify(self.api,self.route["type"],self.cls,get_message)
            self.context = Context()
            rclpy.init(context=self.context)
            self.node = rclpy.create_node("uwros_agilex_driver",context=self.context,use_global_arguments=False,
                                          enable_rosout=False,start_parameter_services=False)
            self.executor = SingleThreadedExecutor(context=self.context)
            self.executor.add_node(self.node)
            qos = QoSProfile(depth=1)
            name = self.route["endpoint"]
            if self.route["role"]=="read":
                qos.reliability = ReliabilityPolicy.BEST_EFFORT
                self.handle = self.node.create_subscription(self.cls,name,self._receive,qos,raw=True)
            else:
                self.handle = self.node.create_publisher(self.cls,name,qos)

    def _receive(self, wire):
        if len(wire)<=MAX_FRAME:
            with self.condition:
                self.latest = wire
                self.condition.notify()

    def _receive_one(self, msg):
        buf = io.BytesIO()
        msg.serialize(buf)
        self._receive(buf.getvalue())

    def arm_device_watchdog(self, data, deadline):
        value = self.api._unframe(self.route["request"],data)
        return bool(self.interlock and self.interlock.arm(self.route["endpoint"],value,deadline))

    def safe_stop(self):
        self.interlock.stop(self.route["endpoint"])

    def _service(self, data, deadline):
        import rospy
        from rospy.impl.tcpros_base import TCPROSTransport
        def remaining():
            if deadline == (1 << 63) - 1: return None
            wait = (deadline-time.monotonic_ns())/1e9
            if wait<=0:
                raise TimeoutError(self.route["endpoint"])
            return wait
        self.api._unframe(self.route["request"],data)
        request = self.cls._request_class().deserialize(bytes(data[1:]))
        self.handle.wait_for_service(timeout=remaining())
        uri = self.handle._get_service_uri(request)
        host,port = rospy.core.parse_rosrpc_uri(uri)
        transport = TCPROSTransport(self.handle.protocol,self.handle.resolved_name)
        try:
            transport.connect(host,port,uri,timeout=remaining())
            transport.socket.settimeout(remaining())
            transport.send_message(request,1)
            transport.socket.settimeout(remaining())
            replies = transport.receive_once()
            if len(replies)!=1:
                raise ValueError("parking service returned an invalid response count")
            remaining()
            buf = io.BytesIO()
            replies[0].serialize(buf)
            wire = buf.getvalue()
            self.api.decode(self.route["response"],wire)
            return b"\0"+wire
        finally:
            transport.close()

    def transact(self, data, deadline):
        role = self.route["role"]
        if role=="call":
            return self._service(data,deadline)
        while True:
            remaining = (deadline-time.monotonic_ns())/1e9
            if remaining<=0:
                raise TimeoutError(self.route["endpoint"])
            if role=="read":
                if data:
                    raise ValueError("read requires an empty request")
                with self.condition:
                    if self.latest is not None:
                        wire,self.latest = self.latest,None
                        break
                    if self.ros1:
                        self.condition.wait(min(remaining,.02))
            else:
                peers = self.handle.get_num_connections() if self.ros1 else self.handle.get_subscription_count()
                if peers:
                    typ = self.route["request"]
                    self.api._unframe(typ,data)
                    if time.monotonic_ns()>=deadline:
                        raise TimeoutError(self.route["endpoint"])
                    if self.ros1:
                        self.handle.publish(self.cls().deserialize(bytes(data[1:])))
                    else:
                        self.handle.publish(bytes(data[1:]))
                    return b""
                if self.ros1:
                    time.sleep(min(remaining,.01))
            if not self.ros1:
                self.executor.spin_once(timeout_sec=min(remaining,.02))
        typ = self.route["response"]
        return b"\0"+self.api.encode(typ,self.api.decode(typ,wire,rmw_buffer=not self.ros1))

    def close(self):
        if self.ros1:
            if self.route["role"]=="call":
                self.handle.close()
            else:
                self.handle.unregister()
        else:
            self.executor.remove_node(self.node)
            self.node.destroy_node()
            self.executor.shutdown()
            self.context.shutdown()
