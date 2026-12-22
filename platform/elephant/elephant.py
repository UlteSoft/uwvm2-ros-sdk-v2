"""Typed Elephant records for a single selected U2ROSv2 deployment."""
import argparse
from copy import deepcopy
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

def _keyword_route(kwargs):
    # Legacy callers can still select a route by keyword. With a positional
    # route, leave "method" untouched for the vendor's own parameter.
    if "method" not in kwargs:
        raise TypeError("missing native method")
    return kwargs.pop("method")


class Elephant(wire.AgileX):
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
        self._native = None

    def native_method(self, method):
        """Return editable metadata without sharing the cached dispatch contract."""
        return deepcopy(self._native_method(method))

    def _native_method(self, method):
        # Keep the original wire descriptor stable across signed deployments.
        # A model can inherit a same-named class from a different Python module.
        if self._native is None:
            profile = catalog(HERE/"native_api.json")[self.version]
            methods = profile["methods"]
            resolved = methods.copy()
            for model, spec in profile["models"].items():
                for name, binding in spec.get("implementations", {}).items():
                    key = model + "/" + name
                    resolved[key] = dict(methods[key], source=binding["source"], coroutine=binding["coroutine"])
            self._native = resolved
        return self._native[method]

    def cycle_request(self, method=None, /, *args, **kwargs):
        from native_backend import request_for
        if method is None:
            method = _keyword_route(kwargs)
        return request_for(self, method, args, kwargs, cycle=True)

    def native_request(self, method=None, /, *args, **kwargs):
        """Build a request without contacting a device.

        Pass the selector positionally to forward a vendor parameter named
        ``method``, e.g. ``native_request("Mercury/read_thread", method=None)``.
        A keyword-only selector such as ``method="MyCobot/get_angles"`` still works.
        """
        from native_backend import request_for
        if method is None:
            method = _keyword_route(kwargs)
        return request_for(self, method, args, kwargs)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version",choices=list(catalog(HERE/"catalog.json")["releases"]))
    parser.add_argument("command",choices=("version","profiles","routes","schema","native-signature","encode","decode"))
    parser.add_argument("type",nargs="?");parser.add_argument("value",nargs="?")
    args=parser.parse_args();api=Elephant(args.version)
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

