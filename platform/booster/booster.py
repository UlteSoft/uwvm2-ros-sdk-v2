"""Inspect the selected Booster ABI or encode, decode and exchange a typed record."""
import argparse
import importlib.util
import json
import struct
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("u2ros_ros_wire", HERE.parent / "agilex" / "agilex.py")
wire = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wire)
FORMATS, MAX_FRAME = wire.FORMATS, wire.MAX_FRAME

class Booster(wire.AgileX):
    def __init__(self, version=None, catalog=None):
        super().__init__(version, catalog or HERE / "catalog.json")

    def rpc(self, route, parameters, submit, *, token, packet_bytes, frame_bytes=0):
        from policy import request_parameters
        if self._routes is None:
            self._routes = json.loads(self._routes_path.read_bytes())
        endpoint = self._routes[route]
        if endpoint["role"] != "call" or endpoint["version"] != self.version:
            raise ValueError("expected a service in this Booster profile")
        body = "" if parameters is None else json.dumps(parameters, ensure_ascii=False, allow_nan=False, separators=(",", ":"))
        request = {"msg":{"api_id":endpoint["method"], "body":body}}
        request_parameters(endpoint, request)
        return self.exchange(route, request, submit, token=token, packet_bytes=packet_bytes, frame_bytes=frame_bytes)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version");parser.add_argument("operation",choices=("version","schema","list","endpoints","encode","decode"))
    parser.add_argument("name",nargs="?");parser.add_argument("--big-endian",action="store_true")
    opts=parser.parse_args()
    try:
        api=Booster(opts.version)
        if opts.operation=="encode":sys.stdout.buffer.write(api.encode(opts.name,json.load(sys.stdin),big_endian=opts.big_endian))
        elif opts.operation=="decode":print(json.dumps(api.decode(opts.name,sys.stdin.buffer.read(MAX_FRAME+1)),default=list))
        elif opts.operation=="version":print(api.version)
        elif opts.operation=="list":print("\n".join(sorted(set(api.records)|set(api.services))))
        elif opts.operation=="endpoints":print(json.dumps(api.endpoints,indent=2))
        else:print(json.dumps(api.services[opts.name] if opts.name in api.services else api.records[opts.name],indent=2))
    except (ValueError,KeyError,TypeError,struct.error) as exc:parser.exit(2,str(exc)+"\n")
if __name__=="__main__":main()
