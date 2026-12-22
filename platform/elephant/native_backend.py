"""Robot-side, digest-bound Elephant SDK broker. The guest never opens a device."""
import asyncio
import argparse
import base64
import ctypes
import enum
import hashlib
import importlib
import importlib.util
import inspect
import json
import math
import multiprocessing
import os
from pathlib import Path
import re
import socket
import struct
import time
from functools import lru_cache
from elephant import HERE, Elephant, catalog

MAX_VALUE = 49152
FRAME = struct.Struct("<8s32sQI")
MAGIC = b"ELSDK01\0"
FORMAT = {"int32": "i", "uint32": "I", "bool": "?", "float64": "d"}
EMPTY = inspect.Parameter.empty
DEFAULT = object()

def digest(data):
    return hashlib.sha256(data).hexdigest()

def remaining(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    delay = (deadline - time.monotonic_ns()) / 1e9
    if delay <= 0: raise TimeoutError("native call deadline")
    return delay

def receive(sock, size, deadline):
    data = bytearray()
    while len(data) < size:
        sock.settimeout(remaining(deadline))
        chunk = sock.recv(size - len(data))
        if not chunk: raise EOFError("closed native channel")
        data.extend(chunk)
    return bytes(data)

def uid_of(sock):
    if sock.family != socket.AF_UNIX: raise PermissionError("a local device socket is required")
    return struct.unpack("3i",sock.getsockopt(socket.SOL_SOCKET,socket.SO_PEERCRED,12))[1]

def encode_value(value, depth=0):
    if depth > 24: raise ValueError("value too deeply nested")
    if isinstance(value,enum.Enum):return encode_value(value.value,depth+1)
    if value is None or type(value) in (bool,str):return value
    if type(value) is int and -(1<<63)<=value<1<<64:return value
    if type(value) is float and math.isfinite(value):return value
    if isinstance(value,(bytes,bytearray,memoryview)):
        if len(value)>MAX_VALUE:raise ValueError("byte string exceeds contract")
        return {"bytes":base64.b64encode(value).decode("ascii")}
    if isinstance(value,(tuple,list,dict)) and len(value)<=8192:
        if isinstance(value,dict):return {"map":[[encode_value(k,depth+1),encode_value(v,depth+1)] for k,v in value.items()]}
        seq=[encode_value(v,depth+1) for v in value]
        return {"tuple":seq} if isinstance(value,tuple) else seq
    raise ValueError("unsupported native value")

def decode_value(value,depth=0):
    if depth>24:raise ValueError("value too deeply nested")
    if isinstance(value,list):
        if len(value)>8192:raise ValueError("oversized array")
        return [decode_value(x,depth+1) for x in value]
    if isinstance(value,dict):
        if len(value)!=1:raise ValueError("ambiguous tagged value")
        tag,body=next(iter(value.items()))
        if tag=="bytes" and isinstance(body,str):return base64.b64decode(body,validate=True)
        if tag=="tuple" and isinstance(body,list):return tuple(decode_value(body,depth+1))
        if tag=="map" and isinstance(body,list) and len(body)<=8192:
            result={}
            for pair in body:
                if not isinstance(pair,list) or len(pair)!=2:raise ValueError("invalid map pair")
                key,val=(decode_value(x,depth+1) for x in pair)
                if key in result:raise ValueError("duplicate map key")
                result[key]=val
            return result
        raise ValueError("unknown native value tag")
    return encode_value(value,depth)

def pack(value):
    data=json.dumps(encode_value(value),allow_nan=False,separators=(",",":"),ensure_ascii=False).encode()
    if len(data)>MAX_VALUE:raise ValueError("native value exceeds contract")
    return data

# The wire representation is immutable. Decoded argument containers must
# always be new because a local driver may mutate them during dispatch.
_EMPTY_CALL = pack(([], {}))


def unpack(data):
    if len(data)>MAX_VALUE:raise ValueError("native value exceeds contract")
    def obj(pairs):
        d=dict(pairs)
        if len(d)!=len(pairs):raise ValueError("duplicate JSON key")
        return d
    return decode_value(json.loads(data,object_pairs_hook=obj))

@lru_cache(maxsize=8192)
def signature(version,method):
    desc=catalog(HERE/"native_api.json")[version]["methods"][method]
    return inspect.Signature([inspect.Parameter(p["name"],getattr(inspect.Parameter,p["kind"]),
        default=p.get("default",DEFAULT if "default_expression" in p else EMPTY)) for p in desc["parameters"]])

@lru_cache(maxsize=8192)
def _plain_arity(version, method):
    """Cache only arity for simple signatures. Never cache argument values."""
    params = signature(version, method).parameters.values()
    if any(p.kind not in (p.POSITIONAL_ONLY, p.POSITIONAL_OR_KEYWORD) for p in params):
        return None
    return sum(p.default is EMPTY for p in params), len(params)


def _validate_arguments(version, method, args, kwargs):
    if type(kwargs) is dict and not kwargs and type(args) in (tuple, list):
        limits = _plain_arity(version, method)
        if limits is not None and limits[0] <= len(args) <= limits[1]:
            return
    # Preserve inspect's validation and exceptions for all other calls.
    signature(version, method).bind(*args, **kwargs)


def args_record(api,route,args,kwargs):
    n=route["native"];method=n["model"]+"/"+n["method"]
    if "fields" not in n:
        _validate_arguments(api.version, method, args, kwargs)
        if type(args) in (tuple, list) and type(kwargs) is dict and not args and not kwargs:
            return {"arguments": _EMPTY_CALL}
        return {"arguments": pack((list(args), kwargs))}
    bound=signature(api.version,method).bind(*args,**kwargs)
    bound.apply_defaults();record={}
    for name,key,t,opt in n["fields"]:
        value=bound.arguments[name]
        if opt:
            record["has_"+key]=value is not None
            if value is None:value=[] if "[" in t else False if t=="bool" else 0
        record[key]=value
    return record

def request_for(api,method,args,kwargs,cycle=False):
    item=api._native_method(method)
    path=item["cycle" if cycle else "route"]
    route=api._routes[api.version+":call:"+path]
    return args_record(api,route,args,kwargs)

def variant(value,device):
    if value is device:return {"kind":5,"integer":0,"number":0.0,"values":[]}
    if value is None:kind=0
    elif type(value) is bool:kind=1
    elif type(value) is int:kind=2
    elif type(value) is float and math.isfinite(value):kind=3
    elif isinstance(value,(tuple,list)) and len(value)<=32 and all(type(x) in (int,float) and math.isfinite(x) for x in value):kind=4
    else:raise ValueError("unsupported cyclic result")
    return {"kind":kind,"integer":int(value) if kind in (1,2) else 0,"number":value if kind==3 else 0.0,"values":value if kind==4 else []}

def unpack_call(api,r,body):
    if not body or body[0]:raise ValueError("bad device frame")
    n=r["native"];record=api.decode(r["request"],body[1:]);method=n["model"]+"/"+n["method"]
    if "fields" in n:
        kwargs={field:(None if opt and not record["has_"+key] else record[key]) for field,key,t,opt in n["fields"]}
        bound=signature(api.version,method).bind(**kwargs)
        return bound.args,bound.kwargs
    if record["arguments"] == _EMPTY_CALL:
        _validate_arguments(api.version, method, (), {})
        return [], {}
    pair=unpack(record["arguments"])
    if not isinstance(pair,tuple) or len(pair)!=2 or type(pair[0]) is not list or type(pair[1]) is not dict:
        raise ValueError("expected positional and named arguments")
    args,kwargs=pair
    if any(type(k) is not str for k in kwargs):raise ValueError("expected keyword name")
    _validate_arguments(api.version, method, args, kwargs)
    return args,kwargs

def external(value):
    if isinstance(value,(bytes,str)):return True
    if isinstance(value,(tuple,list)):return any(external(v) for v in value)
    if isinstance(value,dict):return any(external(k) or external(v) for k,v in value.items())
    return False

def review(api,r,body,grant):
    args,kwargs=unpack_call(api,r,body)
    name=r["native"]["method"]
    sensitive=re.search(r"serial|firmware|flash|file|socket|network|shell|script|program|system|command|packet|address|modbus|register|parameter|gpio|^open$|^write$|^read$|^send$|^connect",name,re.I)
    if sensitive or any(external(v) for v in (*args,*kwargs.values())) or "request_sha256" in grant:
        if digest(body) not in grant.get("request_sha256",[]):raise PermissionError("device arguments require site review")
    return args,kwargs

# The 4.0.8 validator accepts both class names but omits the TCP client
# from RobotLimit. Only a site can supply the missing per-device envelope.
_PRO630_SOURCES = {
    "pymycobot.error": "00a5d28e65241d2b9ce28b07a709859e156dd2358b6ed5ddb0bcbb3dd3318c2b",
    "pymycobot.robot_info": "4ab362fe35482815557a3659e88606a8d240299601d59e75972de2c25ab071f3",
    "pymycobot.pro630": "b91499660162534187bcc0d93ad622ef454fb7f2b18b79bd6f2b8464ea2c6c68",
    "pymycobot.close_loop": "221841dae2f192501ae476dbe7446a6a3b47aa5df593a6af0dd5bb7e2c7465ac",
    "pymycobot.pro630client": "df496a7f195e7b1e926b9870e1eab9786f12a19d01c79fbf051bf14eabdfb977",
}


def _site_calibration(api, site):
    """Prepare the optional TCP validator before opening a device."""
    if "pro630_client_limits" not in site:
        return None
    if site["model"] != "Pro630Client" or api.version != "pymycobot@4.0.8":
        raise ValueError("Pro630Client limits require pymycobot@4.0.8 and the exact model")
    limits = site["pro630_client_limits"]
    keys = ("angles_min", "angles_max", "coords_min", "coords_max")
    if type(limits) is not dict or limits.keys() != set(keys):
        raise ValueError("expected four Pro630Client limit vectors")
    for values in limits.values():
        if (type(values) is not list or len(values) != 6 or
                any(type(v) is not int and (type(v) is not float or not math.isfinite(v)) for v in values)):
            raise ValueError("expected six finite numbers per Pro630Client vector")

    modules = {}
    for name, expected in _PRO630_SOURCES.items():
        mod = importlib.import_module(name)
        if digest(Path(mod.__file__).read_bytes().replace(b"\r\n", b"\n")) != expected:
            raise PermissionError("Pro630Client calibration source mismatch")
        modules[name] = mod

    original = modules["pymycobot.error"].calibration_parameters
    tables = modules["pymycobot.robot_info"].RobotLimit.robot_limit
    if "Pro630Client" in tables:
        raise ValueError("refusing to replace existing Pro630Client calibration")
    # The shared six-axis API bounds can only constrain an explicit site table.
    # They are never chosen as an implicit configuration.
    maximum = tables["Pro630"]
    for prefix in ("angles", "coords"):
        lo, hi = prefix + "_min", prefix + "_max"
        for i in range(6):
            if not maximum[lo][i] <= limits[lo][i] < limits[hi][i] <= maximum[hi][i]:
                raise ValueError("site limits must fit the Pro630 API envelope")

    from types import FunctionType, SimpleNamespace

    local = {name: tuple(values) for name, values in limits.items()}
    for name in ("joint_id", "servo_id", "coord_id"):
        local[name] = tuple(maximum[name])
    # Preserve the actual class name and the pinned vendor function body.
    # Only this function's name lookup sees the private immutable vectors.
    scope = dict(original.__globals__)
    scope["RobotLimit"] = SimpleNamespace(robot_limit={"Pro630Client": local})
    validator = FunctionType(original.__code__, scope, original.__name__, original.__defaults__, original.__closure__)
    kind = modules["pymycobot.pro630client"].Pro630Client

    def attach(device):
        if type(device) is not kind:
            raise ValueError("unexpected Pro630Client device")
        current = getattr(device, "calibration_parameters", None)
        if current is not original and current is not validator:
            raise ValueError("unexpected Pro630Client validator")
        device.calibration_parameters = validator

    return attach


def load_device(api,site):
    model=site["model"];info=catalog(HERE/"native_api.json")[api.version]["models"][model]
    if "header" in info:
        import native_cpp
        return native_cpp.Device(site,api)
    module=info["module"]
    if module=="elegripper":
        origin=Path(site["vendor_file"])
        if digest(origin.read_bytes())!=info["sha256"]:raise PermissionError("gripper revision mismatch")
        spec=importlib.util.spec_from_file_location("elegripper",origin)
        impl=importlib.util.module_from_spec(spec);spec.loader.exec_module(impl)
    else:
        import pymycobot
        if pymycobot.__version__!=api.release["version"]:raise PermissionError("pymycobot version mismatch")
        impl=importlib.import_module(module)
        if digest(Path(impl.__file__).read_bytes().replace(b"\r\n",b"\n"))!=info["text_sha256"]:raise PermissionError("device source digest mismatch")
    return getattr(impl,model)(*site.get("args",[]),**site.get("kwargs",{}))

# Numeric enum values have a stable representation on the existing wire.
# Resolve only the parameter slots of the two verified vendor classes.
_ENUM_DEVICES = {"Phoenix": "pymycobot.mycobotpro630", "ElephantRobot": "pymycobot.elephantrobot"}
_PHOENIX_TYPES = {
    "joint": "Joint", "axis": "Axis", "direction": "JogDirection",
    "task_mode": "TaskMode", "m": "TaskMode", "jog_mode": "JogMode",
}
_PHOENIX_PINS = {
    "get_digital_in": "DI", "get_digital_out": "DO", "set_digital_out": "DO",
    "get_analog_in": "AI", "get_analog_out": "AO", "set_analog_out": "AO",
}
_ELEPHANT_TYPES = {
    ("get_joint_loss_pkg", "joint_number"): "Joint",
    ("release_joint_brake", "joint"): "Joint",
    ("is_in_position", "jog_mode"): "JogMode",
}


def _vendor_enums(device, model, desc, args, kwargs):
    cls = type(device)
    path = _ENUM_DEVICES[model]
    if cls.__module__ != path:
        return  # Injected transports receive the original wire values.
    module = importlib.import_module(path)
    if cls is not getattr(module, model):
        raise TypeError("unexpected enum owner")
    method = desc["attribute"]
    mode = None
    for index, info in enumerate(desc["parameters"]):
        name = info["name"]
        if model == "Phoenix":
            if name == "pin_number":
                kind = _PHOENIX_PINS[method]
            elif name == "joint_or_axis":
                kind = "Joint" if mode is module.JogMode.JOG_JOINT else "Axis"
            else:
                kind = _PHOENIX_TYPES.get(name)
        else:
            kind = _ELEPHANT_TYPES.get((method, name))
        if not kind or (index >= len(args) and name not in kwargs):
            continue
        value = args[index] if index < len(args) else kwargs[name]
        if method == "set_mode" and name == "m" and value == "STEP_MODE":
            continue
        if type(value) is not int:
            raise TypeError("expected an integer enum value")
        member = getattr(module, kind)(value)
        if name == "jog_mode":
            mode = member
        if index < len(args):
            args[index] = member
        else:
            kwargs[name] = member


def run_worker(pipe,site,factory):
    api=Elephant(site["profile"])
    loop=None
    try:
        loop=asyncio.new_event_loop();asyncio.set_event_loop(loop)
        attach = _site_calibration(api, site)
        device=factory(api,site)
        if attach is not None:
            attach(device)
        grants=site["routes"];by_id={bytes.fromhex(v["sha256"]):k for k,v in grants.items()}
        pipe.send_bytes(b"\0")
        while True:
            data=pipe.recv_bytes(MAX_VALUE+1024);key=by_id[data[:32]];body=data[32:];r=api._routes[key];n=r["native"]
            args,kwargs=review(api,r,body,grants[key])
            if n["protocol"]=="elephant-cpp":value=device.invoke(n,*args,**kwargs)
            else:
                desc=api._native_method(n["model"]+"/"+n["method"])
                if desc["kind"]=="property_set":
                    setattr(device,desc["attribute"],next(iter(args or kwargs.values())));value=None
                elif desc["kind"]=="property_get":value=getattr(device,desc["attribute"])
                else:
                    if n["model"] in _ENUM_DEVICES and api.version == "pymycobot@4.0.8":
                        _vendor_enums(device, n["model"], desc, args, kwargs)
                    value=getattr(device,desc["attribute"])(*args,**kwargs)
                    if inspect.isawaitable(value):value=loop.run_until_complete(value)
                    if isinstance(value,type(device)):
                        device=value
                        if attach is not None:
                            attach(device)
            if "fields" not in n:result={"value":pack(value if value is not device else {"device":n["model"]})}
            elif n["result"]=="variant":result=variant(value,device)
            else:result={"value":value} if n["result"] else {}
            pipe.send_bytes(b"\0\0"+api.encode(r["response"],result))
    except (KeyboardInterrupt,EOFError):pass
    except BaseException as error:
        try:pipe.send_bytes(b"\1"+type(error).__name__.encode("ascii","replace")[:80])
        except (OSError,EOFError):pass
    finally:
        try:
            if loop is not None:
                asyncio.set_event_loop(None)
                loop.close()
        finally:
            pipe.close()

class Broker:
    def __init__(self,site,factory=load_device):
        self.site=site;self.api=Elephant(site["profile"]);self.routes={};self.process=None;self.pipe=None;self.failed=False
        if not site["routes"]:raise ValueError("missing approved routes")
        for key,grant in site["routes"].items():
            r=self.api._routes[key];n=r.get("native",{})
            if r["version"]!=self.api.version or n.get("model")!=site["model"] or grant["sha256"]!=r["sha256"]:
                raise PermissionError("device grant does not match contract")
            self.routes[bytes.fromhex(r["sha256"])]=(key,r,grant)
        self.factory=factory
    def read(self,deadline):
        if not self.pipe.poll(remaining(deadline)):raise TimeoutError("device did not reply")
        data=self.pipe.recv_bytes(MAX_VALUE+1024)
        if not data or data[0]:raise RuntimeError("device failed: "+data[1:].decode("ascii","replace"))
        return data[1:]
    def call(self,ident,body,deadline):
        remaining(deadline)
        if self.failed:raise RuntimeError("device session requires restart")
        key,r,grant=self.routes[ident];review(self.api,r,body,grant)
        try:
            if self.process is None:
                ctx=multiprocessing.get_context("spawn");self.pipe,other=ctx.Pipe()
                self.process=ctx.Process(target=run_worker,args=(other,self.site,self.factory),daemon=True)
                self.process.start();other.close();self.read(deadline)
            self.pipe.send_bytes(ident+body)
            result=self.read(deadline);remaining(deadline);return result
        except BaseException:
            self.failed=True;self.close();raise
    def serve(self,conn):
        if uid_of(conn)!=self.site["peer_uid"]:raise PermissionError("unexpected native client UID")
        head=receive(conn,FRAME.size,time.monotonic_ns()+5_000_000_000)
        magic,ident,deadline,size=FRAME.unpack(head)
        if magic!=MAGIC or ident not in self.routes or size>MAX_VALUE+128:raise PermissionError("unapproved device frame")
        result=self.call(ident,receive(conn,size,deadline),deadline)
        conn.settimeout(remaining(deadline));conn.sendall(FRAME.pack(MAGIC,ident,deadline,len(result))+result)
    def close(self):
        if self.pipe:self.pipe.close()
        if self.process:
            self.process.join(.05)
            if self.process.is_alive():self.process.kill();self.process.join()
            self.process.close()
        self.process=None;self.pipe=None

class NativeEndpoint:
    def __init__(self,key):
        self.route=catalog(HERE/"routes.json")[key];self.api=Elephant(self.route["version"])
        self.digest=bytes.fromhex(self.route["sha256"])
        self.interlock=importlib.import_module("uwros_elephant_interlock") if self.route["requires_interlock"] else None
        self.socket=os.environ["ELEPHANT_NATIVE_SOCKET"];self.uid=int(os.environ["ELEPHANT_NATIVE_UID"])
    def arm_device_watchdog(self,body,deadline):
        args,kwargs=unpack_call(self.api,self.route,body);remaining(deadline)
        return self.interlock.arm(self.route["endpoint"],(args,kwargs),deadline)
    def safe_stop(self):self.interlock.stop(self.route["endpoint"])
    def close(self):pass
    def transact(self,body,deadline):
        unpack_call(self.api,self.route,body)
        with socket.socket(socket.AF_UNIX,socket.SOCK_STREAM) as peer:
            peer.settimeout(remaining(deadline));peer.connect(self.socket)
            if uid_of(peer)!=self.uid:raise PermissionError("unexpected device broker UID")
            peer.sendall(FRAME.pack(MAGIC,self.digest,deadline,len(body))+body)
            head=receive(peer,FRAME.size,deadline);magic,ident,stamp,size=FRAME.unpack(head)
            if (magic,ident,stamp)!=(MAGIC,self.digest,deadline) or size>MAX_VALUE+128:raise ValueError("bad device response")
            data=receive(peer,size,deadline)
            if not data or data[0]:raise ValueError("invalid native reply")
            self.api.decode(self.route["response"],data[1:])
            return data

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--site",required=True);parser.add_argument("--listen-fd",required=True,type=int)
    options=parser.parse_args();broker=Broker(json.loads(Path(options.site).read_bytes()))
    try:
        with socket.socket(fileno=options.listen_fd) as listener:
            if listener.family!=socket.AF_UNIX:raise ValueError("a local listening socket is required")
            while not broker.failed:
                with listener.accept()[0] as conn:
                    try:broker.serve(conn)
                    except (OSError,EOFError,KeyError,ValueError,RuntimeError):pass
    finally:broker.close()
    if broker.failed:raise SystemExit("native device session stopped")
if __name__=="__main__":main()
