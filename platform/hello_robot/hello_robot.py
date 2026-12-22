"""Typed HelloRobot records for a single selected U2ROSv2 deployment."""
import argparse
from functools import lru_cache
import importlib.util
import json
import math
import struct
from pathlib import Path

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("u2ros_ros_wire",HERE.parent/"agilex"/"agilex.py")
wire=importlib.util.module_from_spec(spec)
spec.loader.exec_module(wire)
MAX_FRAME=wire.MAX_FRAME

@lru_cache(maxsize=4)
def catalog(path):
    return json.loads(path.read_bytes())

class HelloRobot(wire.AgileX):
    SERIAL = "hello_robot_serial/msg/UsbFrame"

    @staticmethod
    def _crc(data):
        value=65535
        for byte in data:
            value^=byte
            for _ in range(8):value=(value>>1)^(0xa001 if value&1 else 0)
        return value

    def _convert(self,name,value,data,big,packed,rmw_buffer=False):
        if name!=self.SERIAL:return super()._convert(name,value,data,big,packed,rmw_buffer)
        if big or rmw_buffer:raise ValueError("USB frames use the Stretch transport order")
        if data is None:
            payload=bytes(value["payload"])
            if len(payload)>60:raise ValueError("USB payload exceeds 60 bytes")
            if packed:return payload
            raw=payload+self._crc(payload).to_bytes(2,"big")
            return b"".join(bytes([len(part)+1])+part for part in raw.split(bytes(1)))+bytes(1)
        raw=bytes(data)
        if packed:
            if len(raw)>60:raise ValueError("USB payload exceeds 60 bytes")
            return {"payload":list(raw)}
        if not 4<=len(raw)<=64 or raw[-1]!=0:raise ValueError("invalid USB frame length or delimiter")
        parts=[];at=0
        while at<len(raw)-1:
            n=raw[at]
            if not n or at+n>len(raw)-1 or 0 in raw[at+1:at+n]:raise ValueError("invalid COBS block")
            parts.append(raw[at+1:at+n]);at+=n
        decoded=bytes(1).join(parts)
        if len(decoded)<2 or self._crc(decoded[:-2])!=int.from_bytes(decoded[-2:],"big"):raise ValueError("USB CRC mismatch")
        return {"payload":list(decoded[:-2])}

    def native_request(self, operation=None, /, *args, **kwargs):
        """When passing a vendor argument named operation, select the route positionally."""
        from native import native_request
        if operation is None:
            if "operation" not in kwargs:
                raise TypeError("missing native operation")
            operation = kwargs.pop("operation")
        return native_request(self,operation,args,kwargs)

    def native_call_record(self,operation,args=(),kwargs=None,*,capture=()):
        from native import native_request
        return native_request(self,operation,args,kwargs,capture=capture)

    def signature(self,operation):
        from native import signature
        return signature(self.version,operation)

    def _unframe(self, name, packet):
        if not packet or packet[0]:raise ValueError("invalid HelloRobot message wrapper")
        return self.decode(name,packet[1:])

    def __init__(self, version=None):
        inventory=catalog(HERE/"catalog.json")
        self.version=inventory["default"] if version is None else version
        self.release=inventory["releases"][self.version]
        self.records=self.release["records"]
        self.services=self.release["services"]
        self.actions=self.release["actions"]
        self.endpoints=self.release["endpoints"]
        self._routes=catalog(HERE/"routes.json")
        self._routes_path=HERE/"routes.json"

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version",choices=list(catalog(HERE/"catalog.json")["releases"]))
    parser.add_argument("command",choices=("version","profiles","routes","schema","signature","encode","decode"))
    parser.add_argument("type",nargs="?");parser.add_argument("value",nargs="?")
    args=parser.parse_args();api=HelloRobot(args.version)
    if args.command=="version":print(api.version)
    elif args.command=="profiles":print("\n".join(catalog(HERE/"catalog.json")["releases"]))
    elif args.command=="routes":print("\n".join(k for k,r in api._routes.items() if r["version"]==api.version))
    elif args.command=="signature":
        print(json.dumps(api.signature(args.type),ensure_ascii=False))
    elif args.command=="schema":
        if args.type in api.records:value=api.records[args.type]
        elif args.type in api.services:value={side:api.records[t] for side,t in zip(("request","response"),api.services[args.type])}
        elif args.type in api.actions:value=api.actions[args.type]
        else:parser.error("unknown type in selected profile")
        print(json.dumps(value,ensure_ascii=False))
    elif args.command=="encode":print(api.encode(args.type,json.loads(args.value)).hex())
    else:print(json.dumps(api.decode(args.type,bytes.fromhex(args.value)),default=list))
if __name__=="__main__":main()

