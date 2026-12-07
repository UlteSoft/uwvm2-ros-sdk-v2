"""Typed Doosan records for a single selected U2ROSv2 deployment."""
import argparse
from functools import lru_cache
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("u2ros_ros_wire",HERE.parent/"agilex"/"agilex.py")
wire=importlib.util.module_from_spec(spec)
spec.loader.exec_module(wire)
MAX_FRAME=wire.MAX_FRAME

@lru_cache(maxsize=4)
def catalog(path):
    return json.loads(path.read_bytes())

class Doosan(wire.AgileX):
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

    def native_method(self, method):
        methods=catalog(HERE/"drfl_api.json")[self.version]["methods"]
        if method not in methods and self.version.startswith("drfl-legacy@") and method.startswith("cpp/CDRFLEx/"):
            method=method.replace("cpp/CDRFLEx/","cpp/CDRFL/",1)
        return methods[method]

    def native_request(self,method,**values):
        """Apply the original argument defaults and check the selected method's wire types."""
        m=self.native_method(method);data=dict(values)
        for p in m["params"]:
            name=p["wire_name"]
            if p["kind"] not in ("handle","out") and name not in data and "default" in p:data[name]=p["default"]
        key=self.version+":call:/drfl/"+m["key"]
        typ=self._routes[key]["request"]
        if set(data)!={f[0] for f in self.records[typ]["fields"]}:raise ValueError("unexpected or missing DRFL inputs")
        self.encode(typ,data)
        return data

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version",choices=list(catalog(HERE/"catalog.json")["releases"]))
    parser.add_argument("command",choices=("version","profiles","routes","schema","native-signature","encode","decode"))
    parser.add_argument("type",nargs="?");parser.add_argument("value",nargs="?")
    args=parser.parse_args();api=Doosan(args.version)
    if args.command=="version":print(api.version)
    elif args.command=="profiles":print("\n".join(catalog(HERE/"catalog.json")["releases"]))
    elif args.command=="routes":print("\n".join(k for k,r in api._routes.items() if r["version"]==api.version))
    elif args.command=="native-signature":print(json.dumps(api.native_method(args.type),ensure_ascii=False))
    elif args.command=="schema":
        if args.type in api.records:value=api.records[args.type]
        elif args.type in api.services:value={side:api.records[t] for side,t in zip(("request","response"),api.services[args.type])}
        elif args.type in api.actions:value=api.actions[args.type]
        else:parser.error("unknown type in selected profile")
        print(json.dumps(value,ensure_ascii=False))
    elif args.command=="encode":print(api.encode(args.type,json.loads(args.value)).hex())
    else:print(json.dumps(api.decode(args.type,bytes.fromhex(args.value)),default=list))
if __name__=="__main__":main()

