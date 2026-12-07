"""Verify an installed native service type for an endpoint missing a released ROS schema."""
import hashlib
import hmac
import json
from clearpath import wire

def layout_digest(name,cls):
    from rosidl_runtime_py.utilities import get_message
    layouts={}
    def describe(key,message):
        if key in layouts:return
        fields=list(message.get_fields_and_field_types().items())
        layouts[key]=fields
        for slot in message.SLOT_TYPES:
            inner=getattr(slot,"value_type",slot)
            if hasattr(inner,"namespaces"):
                child="/".join((*inner.namespaces,inner.name))
                describe(child,get_message(child))
    describe(name,cls)
    data=json.dumps([name,layouts],sort_keys=True,separators=(",",":")).encode()
    return hashlib.sha256(data).digest()

class NativeWire(wire.AgileX):
    """Canonical CDR1 for the installed ROSIDL request and response, including padding."""
    def __init__(self,name,cls):
        from rosidl_runtime_py.utilities import get_message
        self.release={"ros":2}
        self.records={}
        self.bounded={}
        aliases={"boolean":"bool","float":"float32","double":"float64","octet":"byte"}
        def describe(key,message):
            if key in self.records:return
            fields=[]
            self.records[key]={"fields":fields}
            for field,slot in zip(message.get_fields_and_field_types(),message.SLOT_TYPES):
                inner=getattr(slot,"value_type",slot)
                container=inner is not slot
                count=getattr(slot,"size",-1) if container else 0
                if container and hasattr(slot,"maximum_size"):self.bounded[key,field]=slot.maximum_size
                bound=None
                if hasattr(inner,"namespaces"):
                    kind="/".join((*inner.namespaces,inner.name));describe(kind,get_message(kind))
                elif type(inner).__name__ in ("UnboundedString","BoundedString"):
                    kind="string";bound=getattr(inner,"maximum_size",None)
                else:
                    kind=aliases.get(getattr(inner,"typename",None),getattr(inner,"typename",None))
                    if kind not in wire.FORMATS:raise ValueError("unsupported installed Clearpath CDR field "+key+"."+field)
                fields.append((field,kind,count,bound))
        describe(name,cls.Request);describe(name+"_Response",cls.Response)
        self.request_name=name;self.response_name=name+"_Response"

    def canonical(self,name,data,*,rmw_buffer):
        obj=self.decode(name,data,rmw_buffer=rmw_buffer)
        def check(key,value):
            for field,kind,count,_ in self.records[key]["fields"]:
                item=value[field]
                if (key,field) in self.bounded and len(item)>self.bounded[key,field]:
                    raise ValueError("Clearpath native sequence exceeds its ROSIDL bound")
                if kind in self.records:
                    for child in (item if count else (item,)):check(kind,child)
        if self.bounded:check(name,obj)
        return self.encode(name,obj)

class SiteService:
    def __init__(self,route,definition):
        from rosidl_runtime_py.utilities import get_service
        if not definition or definition["type"]!=route["native_type"]:
            raise PermissionError("missing approved Clearpath native service type")
        self.cls=get_service(definition["type"])
        self.codec=NativeWire(definition["type"],self.cls)
        self.digests={}
        for side,cls in (("request",self.cls.Request),("response",self.cls.Response)):
            expected=bytes.fromhex(definition[side+"_sha256"])
            actual=layout_digest(definition["type"]+"/"+side,cls)
            if not hmac.compare_digest(actual,expected):raise PermissionError("installed native ROS schema differs from the approved service")
            self.digests[side]=actual
    def request(self,value):
        from rclpy.serialization import deserialize_message
        record=value["record"]
        if not hmac.compare_digest(bytes(record["schema_sha256"]),self.digests["request"]):
            raise PermissionError("unapproved Clearpath native request schema")
        data=bytes(record["data"])
        if self.codec.canonical(self.codec.request_name,data,rmw_buffer=False)!=data:raise ValueError("expected canonical native CDR bytes")
        return deserialize_message(data,self.cls.Request)
    def response(self,value):
        from rclpy.serialization import serialize_message
        if not isinstance(value,self.cls.Response):raise TypeError("wrong Clearpath native ROS reply")
        return {"record":{"schema_sha256":self.digests["response"],"data":self.codec.canonical(self.codec.response_name,serialize_message(value),rmw_buffer=True)}}

