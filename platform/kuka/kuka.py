"""Typed Kuka records for a single selected U2ROSv2 deployment."""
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

class _EmptyRecords:
    def __init__(self,kind,count,record):
        self.kind,self.count,self.record=kind,count,record
    def __len__(self):return self.count
    def __getitem__(self,index):
        if isinstance(index,slice):return [self[i] for i in range(*index.indices(self.count))]
        if not -self.count<=index<self.count:raise IndexError(index)
        return self.record()

class Kuka(wire.AgileX):
    @lru_cache(maxsize=8192)
    def _zero_record(self,kind):
        return all(n>=0 and t in self.records and self._zero_record(t) for _,t,n,_ in self.records[kind]["fields"])
    def _empty_sequence(self,kind,count):
        if not self._zero_record(kind):return None
        def record():return self.decode(kind,b"")
        return [record() for _ in range(count)] if count<=128 else _EmptyRecords(kind,count,record)

    def _convert(self,name,value,data,big,packed,rmw_buffer=False):
        if name.startswith("kuka/rsi/"):
            from rsi import decode,encode
            if name not in self.native_types:raise KeyError(name)
            if big or rmw_buffer:raise ValueError("RSI uses native XML")
            _,_,layout,side=name.split("/")
            return decode(layout,side=="Command",data) if data is not None else encode(layout,side=="Command",value)
        if name.startswith(("kuka/proto/","kuka/fri_wire/")):
            from cyclic import supports,convert
            if not supports(self.version,name):raise KeyError(name)
            return convert(self.version,name,value,data,big,packed,rmw_buffer)
        return super()._convert(name,value,data,big,packed,rmw_buffer)

    def signature(self,operation):
        r=self._routes[operation]
        if r["version"]!=self.version:raise KeyError(operation)
        return {k:r[k] for k in ("type","request","response","transport","policy","native") if k in r}

    def _unframe(self, name, packet):
        if not packet or packet[0]:raise ValueError("invalid Kuka message wrapper")
        return self.decode(name,packet[1:])

    def __init__(self, version=None):
        inventory=catalog(HERE/"catalog.json")
        self.version=inventory["default"] if version is None else version
        self.release=inventory["releases"][self.version]
        self.records=self.release["records"]
        self.native_types={e["type"] for e in self.release["endpoints"] if e.get("native")}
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
    args=parser.parse_args();api=Kuka(args.version)
    if args.command=="version":print(api.version)
    elif args.command=="profiles":print("\n".join(catalog(HERE/"catalog.json")["releases"]))
    elif args.command=="routes":print("\n".join(k for k,r in api._routes.items() if r["version"]==api.version))
    elif args.command=="signature":
        print(json.dumps(api.signature(args.type),ensure_ascii=False))
    elif args.command=="schema":
        if args.type.startswith("kuka/proto/"):
            value=catalog(HERE/"native_api.json")[api.version]["messages"][args.type.split("/",2)[2]]
        elif args.type.startswith("kuka/fri_wire/"):value=catalog(HERE/"native_api.json")[api.version]["wire"][args.type]
        elif args.type.startswith("kuka/rsi/") and args.type in api.native_types:
            from rsi import specification
            _,_,layout,side=args.type.split("/");value=specification(layout,side=="Command")
        elif args.type in api.records:value=api.records[args.type]
        elif args.type in api.services:value={side:api.records[t] for side,t in zip(("request","response"),api.services[args.type])}
        elif args.type in api.actions:value=api.actions[args.type]
        else:parser.error("unknown type in selected profile")
        print(json.dumps(value,ensure_ascii=False))
    elif args.command=="encode":print(api.encode(args.type,json.loads(args.value)).hex())
    else:print(json.dumps(api.decode(args.type,bytes.fromhex(args.value)),default=list))
if __name__=="__main__":main()

