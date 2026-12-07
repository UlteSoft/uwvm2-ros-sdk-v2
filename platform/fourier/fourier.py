"""Typed Fourier records for a single selected U2ROSv2 deployment."""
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

class Fourier(wire.AgileX):
    def _convert(self,name,value,data,big,packed,rmw_buffer=False):
        rec=self.records[name]
        if "packet" in rec:
            if rmw_buffer: raise ValueError("RMW padding is only defined for ROS 2")
            from lcm_wire import convert
            return convert(rec,value,data,packed)
        return super()._convert(name,value,data,big,packed,rmw_buffer)
    def _unframe(self, name, packet):
        if not packet or packet[0]:raise ValueError("invalid Fourier message wrapper")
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
    args=parser.parse_args();api=Fourier(args.version)
    if args.command=="version":print(api.version)
    elif args.command=="profiles":print("\n".join(catalog(HERE/"catalog.json")["releases"]))
    elif args.command=="routes":print("\n".join(k for k,r in api._routes.items() if r["version"]==api.version))
    elif args.command=="signature":
        matches=[(k,r["native"]) for k,r in api._routes.items() if r["version"]==api.version and "native" in r and (k==args.type or r["native"].get("method")==args.type)]
        if not matches:parser.error("unknown native method in selected profile")
        print(json.dumps(dict(matches),ensure_ascii=False))
    elif args.command=="schema":
        if args.type in api.records:value=api.records[args.type]
        elif args.type in api.services:value={side:api.records[t] for side,t in zip(("request","response"),api.services[args.type])}
        elif args.type in api.actions:value=api.actions[args.type]
        else:parser.error("unknown type in selected profile")
        print(json.dumps(value,ensure_ascii=False))
    elif args.command=="encode":print(api.encode(args.type,json.loads(args.value)).hex())
    else:print(json.dumps(api.decode(args.type,bytes.fromhex(args.value)),default=list))
if __name__=="__main__":main()

