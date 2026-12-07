"""Typed Fanuc records for a single selected U2ROSv2 deployment."""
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

class Fanuc(wire.AgileX):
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

    @property
    def stream_packets(self):
        return catalog(HERE / "stream_layouts.json").get(self.version, {})

    def validate_packet(self, name, data, *, network):
        layout = self.stream_packets[name]
        if len(data) != layout["size"]:
            raise ValueError("incorrect Stream Motion packet length")
        order = ">" if network else "<"
        if struct.unpack_from(order + "I", data)[0] not in layout["opcodes"]:
            raise ValueError("incorrect Stream Motion packet type")
        if name.endswith("/CommandPacket"):
            if data[12] > 1 or data[13] > 1 or any(data[14:16]):
                raise ValueError("invalid Stream Motion command flags")
            if not all(map(math.isfinite, struct.unpack_from(order + "9d", data, 16))):
                raise ValueError("non-finite Stream Motion command")

    def _swap_packet(self, name, data):
        result = bytearray(data)
        offset = 0
        for width, count, _ in self.stream_packets[name]["fields"]:
            end = offset + width * count
            if width > 1:
                for pos in range(offset, end, width):
                    result[pos:pos + width] = data[pos:pos + width][::-1]
            offset = end
        return bytes(result)

    def encode(self, name, value, *, big_endian=False, packed=False):
        if name not in self.stream_packets:
            return super().encode(name, value, big_endian=big_endian, packed=packed)
        data = super().encode(name, value, packed=True)
        self.validate_packet(name, data, network=False)
        return data if packed else self._swap_packet(name, data)

    def decode(self, name, data, *, packed=False, rmw_buffer=False):
        if name not in self.stream_packets:
            return super().decode(name, data, packed=packed, rmw_buffer=rmw_buffer)
        if rmw_buffer:
            raise ValueError("Stream Motion has no DDS encapsulation")
        self.validate_packet(name, data, network=not packed)
        return super().decode(name, data if packed else self._swap_packet(name, data), packed=True)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version",choices=list(catalog(HERE/"catalog.json")["releases"]))
    parser.add_argument("command",choices=("version","profiles","routes","schema","encode","decode"))
    parser.add_argument("type",nargs="?");parser.add_argument("value",nargs="?")
    args=parser.parse_args();api=Fanuc(args.version)
    if args.command=="version":print(api.version)
    elif args.command=="profiles":print("\n".join(catalog(HERE/"catalog.json")["releases"]))
    elif args.command=="routes":print("\n".join(k for k,r in api._routes.items() if r["version"]==api.version))
    elif args.command=="schema":
        if args.type in api.records:value=api.records[args.type]
        elif args.type in api.services:value={side:api.records[t] for side,t in zip(("request","response"),api.services[args.type])}
        elif args.type in api.actions:value=api.actions[args.type]
        else:parser.error("unknown type in selected profile")
        print(json.dumps(value,ensure_ascii=False))
    elif args.command=="encode":print(api.encode(args.type,json.loads(args.value)).hex())
    else:print(json.dumps(api.decode(args.type,bytes.fromhex(args.value)),default=list))
if __name__=="__main__":main()

