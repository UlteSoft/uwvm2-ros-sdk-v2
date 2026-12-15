"""Typed Spot SDK and ROS records for one selected U2ROSv2 profile."""
import argparse
import hashlib
import importlib.util
import json
import sys
from functools import lru_cache
from pathlib import Path

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("u2ros_ros_wire",HERE.parent/"agilex"/"agilex.py")
wire=importlib.util.module_from_spec(spec)
spec.loader.exec_module(wire)
MAX_FRAME=wire.MAX_FRAME

@lru_cache(maxsize=2)
def catalog(path):
    return json.loads(path.read_bytes())

DEFAULT = "spot-sdk@5.0.1"
DESCRIPTORS = {
    DEFAULT: "spot.pb",
    "spot-sdk@5.2.0": "spot-5.2.0.pb",
    "orbit-api@1.0.0": "orbit.pb",
}


@lru_cache(maxsize=len(DESCRIPTORS))
def pool(version=DEFAULT):
    from google.protobuf import descriptor_pb2, descriptor_pool
    # Never mix releases in the global pool. Many messages retain a name but change fields.
    raw = (HERE / DESCRIPTORS[version]).read_bytes()
    expected = catalog(HERE / "catalog.json")["releases"][version]["descriptor_sha256"]
    if hashlib.sha256(raw).hexdigest() != expected:
        raise ValueError("descriptor set differs from " + version)
    result = descriptor_pool.DescriptorPool()
    for file in descriptor_pb2.FileDescriptorSet.FromString(raw).file:
        result.Add(file)
    return result


@lru_cache(maxsize=4096)
def protobuf(name, version=DEFAULT):
    from google.protobuf import message_factory
    desc = pool(version).FindMessageTypeByName(name)
    if hasattr(message_factory, "GetMessageClass"):
        return message_factory.GetMessageClass(desc)
    return message_factory.MessageFactory(pool(version)).GetPrototype(desc)


def _clear_json_names(desc):
    # protoc's descriptor output includes inferred JSON names. Python's embedded
    # descriptors can omit them, including inside nested messages and map entries.
    for field in desc.field:
        field.ClearField("json_name")
    for nested in desc.nested_type:
        _clear_json_names(nested)


@lru_cache(maxsize=4096)
def _compatible(actual, expected):
    from google.protobuf.descriptor_pb2 import DescriptorProto
    pending, seen = [(actual, expected)], set()
    while pending:
        left, right = pending.pop()
        if left is right or (left, right) in seen:
            continue
        seen.add((left, right))
        if left.full_name != right.full_name:
            return False
        a, b = DescriptorProto(), DescriptorProto()
        left.CopyToProto(a)
        right.CopyToProto(b)
        _clear_json_names(a)
        _clear_json_names(b)
        if a != b:
            return False
        # Referenced messages can change between releases without changing the
        # name in the enclosing field. Follow each pair once, including cycles.
        for field in left.fields:
            if field.message_type is not None:
                pending.append((field.message_type, right.fields_by_number[field.number].message_type))
    return True


def stream_request(r,op):
    if op not in (1,2,3,4,5) or op in (2,4) and not r["stream"]&1:
        raise ValueError("invalid operation for this RPC cardinality")
    return (op==1 and not r["stream"]&1) or op==2

class Spot(wire.AgileX):
    def __init__(self,version=None):
        data=catalog(HERE/"catalog.json")
        self.version=data["default"] if version is None else version
        self.release=data["releases"][self.version]
        self.records=self.release["records"];self.services=self.release["services"];self.endpoints=self.release["endpoints"]
        self._routes_path=HERE/"routes.json";self._routes=catalog(self._routes_path)

    def encode(self,name,value,*,big_endian=False,packed=False):
        if self.release["ros"]:return super().encode(name,value,big_endian=big_endian,packed=packed)
        if big_endian:raise ValueError("Protobuf has a fixed wire encoding")
        cls=protobuf(name,self.version)
        if isinstance(value,(bytes,bytearray,memoryview)):
            raw=bytes(value)
            if len(raw)>MAX_FRAME:raise ValueError("frame too large")
            cls.FromString(raw)
            return raw
        from google.protobuf import json_format
        if hasattr(value, "DESCRIPTOR"):
            if value.DESCRIPTOR.full_name != name:
                raise ValueError("unexpected message type")
            # Permit compatible generated vendor classes, but not another release's schema.
            if not _compatible(value.DESCRIPTOR, cls.DESCRIPTOR):
                raise ValueError("message descriptor does not match the selected profile")
            msg = value
        else:
            msg = json_format.ParseDict(value, cls(), descriptor_pool=pool(self.version))
        if msg.ByteSize()>MAX_FRAME:raise ValueError("frame too large")
        return msg.SerializeToString(deterministic=True)

    def decode(self,name,data,*,packed=False,rmw_buffer=False):
        if self.release["ros"]:return super().decode(name,data,packed=packed,rmw_buffer=rmw_buffer)
        if rmw_buffer or len(data)>MAX_FRAME:raise ValueError("invalid Protobuf frame")
        from google.protobuf import json_format
        msg=protobuf(name,self.version).FromString(bytes(data))
        return json_format.MessageToDict(msg,preserving_proto_field_name=True,descriptor_pool=pool(self.version))

    def _request_frame(self,r,value):
        if not r["stream"]:return super()._request_frame(r,value)
        op=value["op"];has_message=stream_request(r,op)
        if ("message" in value)!=has_message:raise ValueError("invalid stream operation payload")
        return bytes((0,op))+(self.encode(r["request"],value["message"]) if has_message else b"")

    def _response_value(self,r,packet):
        if not r["stream"]:return super()._response_value(r,packet)
        if len(packet)<2 or packet[0] or packet[1]>3:raise ValueError("invalid stream response")
        if packet[1]==1:return {"status":"item","message":self.decode(r["response"],packet[2:])}
        if len(packet)!=2:raise ValueError("unexpected stream response body")
        return {"status":("ack","item","end","pending")[packet[1]]}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--version",help="exact local interface profile")
    p.add_argument("operation",choices=["version","list","schema","routes","encode","decode"]);p.add_argument("name",nargs="?")
    args=p.parse_args()
    try:
        api=Spot(args.version);op=args.operation;name=args.name
        if op=="version":print(api.version)
        elif op=="list":print("\n".join(sorted(api.records)))
        elif op=="routes":print("\n".join(k+" "+r["policy"] for k,r in api._routes.items() if r["version"]==api.version))
        elif op=="schema":print(json.dumps(api.services[name] if name in api.services else api.records[name],indent=2))
        elif op=="encode":sys.stdout.buffer.write(api.encode(name,json.load(sys.stdin)))
        else:print(json.dumps(api.decode(name,sys.stdin.buffer.read(MAX_FRAME+1)),default=list))
    except (KeyError,ValueError,TypeError) as exc:p.exit(2,str(exc)+"\n")
if __name__=="__main__":main()
