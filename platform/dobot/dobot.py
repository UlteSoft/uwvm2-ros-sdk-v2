"""Typed Dobot records for a single selected U2ROSv2 deployment."""
import argparse
from functools import lru_cache
import importlib.util
import json
import pkgutil
# The ROS 1 Magician package also owns dobot.msg and dobot.srv.
__path__=pkgutil.extend_path([],__name__)
from pathlib import Path

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("u2ros_ros_wire",HERE.parent/"agilex"/"agilex.py")
wire=importlib.util.module_from_spec(spec)
spec.loader.exec_module(wire)
MAX_FRAME=wire.MAX_FRAME

@lru_cache(maxsize=2)
def catalog(path):
    return json.loads(path.read_bytes())

class Dobot(wire.AgileX):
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

    def _check_feedback(self, name, data):
        if name=="dobot_native/msg/Feedback":
            width=8 if self.version.startswith("tcp6-v3@") else 2
            if len(data)!=1440 or int.from_bytes(data[:width],"little")!=1440 or data[48:56]!=bytes.fromhex("efcdab8967452301"):
                raise ValueError("invalid Dobot feedback length or synchronization marker")
        return data

    def encode(self, name, value, **options):
        return self._check_feedback(name,super().encode(name,value,**options))

    def decode(self, name, data, **options):
        return super().decode(name,self._check_feedback(name,data),**options)

    def native_method(self, method):
        spec=self.release["methods"][method]
        if self.version=="tcp6-v3@1.0.0" and method=="move/Jump":
            # The Python stub omits the six positional arguments in the V3 motion driver.
            ros=catalog(HERE/"catalog.json")["releases"]["ros1-v3@1.0.0"]
            request=ros["services"]["dobot_bringup/srv/Jump"][0]
            names=[field[0] for field in ros["records"][request]["fields"]]
            return dict(spec,parameters=[{"name":n} for n in names],signature="self, "+", ".join(names),
                        upstream_python_signature=spec["signature"],source=ros["repo"]+"@"+ros["revision"]+"/dobot_bringup/src/cr5_robot.cpp")
        return spec

    def native_request(self, method, *args, **kwargs):
        from native_backend import arguments
        return arguments(self,method,args,kwargs)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version",choices=list(catalog(HERE/"catalog.json")["releases"]))
    parser.add_argument("command",choices=("version","profiles","routes","schema","native-signature","encode","decode"))
    parser.add_argument("type",nargs="?");parser.add_argument("value",nargs="?")
    args=parser.parse_args();api=Dobot(args.version)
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

