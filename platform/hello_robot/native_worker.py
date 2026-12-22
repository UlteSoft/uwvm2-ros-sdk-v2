"""Socket-activated companion for an original Python 2 Stretch Body installation."""
from __future__ import absolute_import, division, print_function
import argparse
import array
import base64
import binascii
import hashlib
import importlib
import inspect
import json
import math
import os
import re
import socket
import struct
import sys
import time

MAX_VALUE = 1 << 20
MAX_PACKET = MAX_VALUE + 8192
PY2 = sys.version_info[0] == 2
if PY2:
    text_type, integer_types = unicode, (int, long)
else:
    text_type, integer_types = str, (int,)
name_pattern = re.compile(r"^[A-Za-z][A-Za-z0-9_]*\Z")

if hasattr(time, "monotonic_ns"):
    now = time.monotonic_ns
else:
    import ctypes
    class Timespec(ctypes.Structure):
        _fields_ = [("seconds", ctypes.c_long), ("nanoseconds", ctypes.c_long)]
    clock_gettime = ctypes.CDLL("librt.so.1", use_errno=True).clock_gettime
    def now():
        ts = Timespec()
        if clock_gettime(1, ctypes.byref(ts)):
            raise OSError(ctypes.get_errno(), "clock_gettime")
        return ts.seconds * 1000000000 + ts.nanoseconds

def check_socket(sock, expected_uid):
    if sock.family != socket.AF_UNIX or sock.type & 15 != socket.SOCK_STREAM:
        raise ValueError("expected a connected local stream")
    uid = struct.unpack("3i", sock.getsockopt(socket.SOL_SOCKET, getattr(socket, "SO_PEERCRED", 17), 12))[1]
    if uid != expected_uid:
        raise ValueError("unapproved native worker peer")

def receive(sock, size, deadline=None):
    parts = []
    while size:
        if deadline is not None:
            left = deadline - now()
            if left <= 0:
                raise IOError("native worker deadline expired")
            sock.settimeout(None if deadline == (1 << 63) - 1 else left / 1e9)
        part = sock.recv(size)
        if not part:
            raise EOFError("native worker closed")
        parts.append(part)
        size -= len(part)
    return b"".join(parts)

def read_packet(sock, deadline=None):
    size, = struct.unpack("!I", receive(sock, 4, deadline))
    if not 0 < size <= MAX_PACKET:
        raise ValueError("native worker frame size")
    return json.loads(receive(sock, size, deadline).decode("utf-8"))

def packet_bytes(obj):
    raw = json.dumps(obj, ensure_ascii=True, allow_nan=False, separators=(",", ":")).encode("ascii")
    if len(raw) > MAX_PACKET:
        raise ValueError("native worker frame capacity")
    return struct.pack("!I", len(raw)) + raw

def write_packet(sock, obj):
    sock.sendall(packet_bytes(obj))

class Client(object):
    """The commissioned site supplies this connected socket and the expected worker UID."""
    def __init__(self, sock, uid, key, digest, profile):
        check_socket(sock, uid)
        self.sock, self.key, self.digest, self.profile = sock, key, digest, profile
        self.sequence = 0

    def call(self, desc, data, deadline):
        if deadline <= now():
            raise IOError("native worker deadline expired")
        seq = self.sequence + 1
        packet = packet_bytes({"sequence": seq, "key": self.key, "digest": self.digest,
                               "deadline": deadline, "owner": desc["owner"], "method": desc["method"],
                               "declared": desc["declared"], "kind": desc["kind"], "data": data})
        # A timeout or serialization error before send must leave both peers
        # at the same sequence. A partial send still invalidates the stream.
        left = deadline - now()
        if left <= 0:
            raise IOError("native worker deadline expired")
        self.sock.settimeout(None if deadline == (1 << 63) - 1 else left / 1e9)
        try:
            self.sock.sendall(packet)
            self.sequence = seq
            reply = read_packet(self.sock, deadline)
            if (reply.get("sequence"), reply.get("version"), reply.get("source")) != (
                    self.sequence, self.profile["version"], self.profile["archive_sha256"]):
                raise ValueError("native worker release or sequence differs")
            return reply["value"]
        except BaseException:
            self.close()
            raise

    def close(self):
        self.sock.close()

def binary(text):
    data = base64.b64decode(text)
    if len(data) > MAX_VALUE or base64.b64encode(data).decode("ascii") != text:
        raise ValueError("invalid native binary value")
    return data

def decode(value, site, depth=0):
    if depth > 24:
        raise ValueError("native argument nesting")
    if isinstance(value, list):
        return [decode(v, site, depth+1) for v in value]
    if not isinstance(value, dict):
        return value
    if len(value) == 1:
        k, v = next(iter(value.items()))
        if k == "$bytes": return binary(v)
        if k == "$bytearray": return bytearray(binary(v))
        if k == "$tuple": return tuple(decode(x, site, depth+1) for x in v)
        if k == "$ref": return site.resolve_reference(v)
        if k == "$array":
            fmt, values = v
            if fmt not in list("bBhHiIlLqQfd"): raise ValueError("invalid array format")
            if type(values) is not list or (depth == 24 and values):
                raise ValueError("invalid array payload")
            result = array.array(str(fmt), values)
            if fmt in ("f", "d") and any(math.isinf(x) or math.isnan(x) for x in result):
                raise ValueError("non-finite native array")
            return result
        if k == "$memoryview":
            fmt, shape, readonly, text = v
            raw = binary(text)
            if fmt not in list("bBhHiIlLqQfdc?") or type(readonly) is not bool:
                raise ValueError("invalid memory view")
            if len(shape) != 1 or shape[0] * struct.calcsize(str(fmt)) != len(raw):
                raise ValueError("Python 2 native worker requires a one-dimensional memory view")
            buf = raw if readonly else bytearray(raw)
            if fmt == "B": return memoryview(buf)
            if not PY2: return memoryview(buf).cast(str(fmt))
            if readonly: raise ValueError("original interpreter cannot create this typed read-only view")
            out = array.array(str(fmt)); out.fromstring(raw)
            return memoryview(out)
        if k == "$ndarray":
            import numpy as np
            name, shape, text = v
            dt = np.dtype(name)
            if dt.kind not in "biufc" or dt.itemsize > 32 or len(shape)>8 or any(
                    type(i) not in integer_types or not 0 <= i <= MAX_VALUE for i in shape):
                raise ValueError("invalid native array")
            raw = binary(text)
            size = dt.itemsize
            for n in shape: size *= n
            if len(raw) != size: raise ValueError("native array size")
            return np.frombuffer(raw, dtype=dt).reshape(shape).copy()
    if any(k.startswith("$") for k in value): raise ValueError("unknown native value")
    return {k: decode(v, site, depth+1) for k, v in value.items()}

def encode(value, site, depth=0):
    if depth > 24: raise ValueError("native result nesting")
    if value is None or isinstance(value, (bool, text_type) + integer_types): return value
    if isinstance(value, float):
        if math.isnan(value) or math.isinf(value): raise ValueError("non-finite native result")
        return value
    def raw(data):
        if len(data) > MAX_VALUE: raise ValueError("native result capacity")
        return base64.b64encode(data).decode("ascii")
    if isinstance(value, bytes): return {"$bytes": raw(value)}
    if isinstance(value, bytearray): return {"$bytearray": raw(bytes(value))}
    if isinstance(value, memoryview):
        return {"$memoryview": [value.format, list(value.shape), value.readonly, raw(value.tobytes())]}
    if isinstance(value, array.array): return {"$array":[value.typecode, value.tolist()]}
    if isinstance(value, (list, tuple)):
        items = [encode(v, site, depth+1) for v in value]
        return {"$tuple":items} if isinstance(value, tuple) else items
    if isinstance(value, dict) and all(isinstance(k,(bytes,text_type)) and not k.startswith("$") for k in value):
        return {k: encode(v, site, depth+1) for k,v in value.items()}
    if type(value).__module__.split(".")[0] == "numpy":
        import numpy as np
        if isinstance(value,np.generic):return encode(value.item(),site,depth+1)
        if isinstance(value,np.ndarray) and value.dtype.kind in "biufc" and value.ndim<=8 and value.nbytes<=MAX_VALUE:
            return {"$ndarray":[value.dtype.str, list(value.shape), raw(value.tostring(order="C"))]}
    return {"$ref":site.export_reference(value)}

def inventory(name):
    with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), name), "rb") as f:
        return json.load(f)

def run_worker(sock, key, peer_uid):
    import imp
    import pkg_resources
    check_socket(sock, peer_uid)
    route = inventory("routes.json")[key]
    version = route["version"]
    if not version.startswith("body@") or route.get("transport") != "stretch-body":
        raise ValueError("expected a Stretch Body native route")
    dataset = inventory("native_api.json")
    profile = dataset["profiles"][version]
    dist = pkg_resources.get_distribution(profile["distribution"])
    if dist.version != profile["version"]: raise ValueError("wrong installed Body release")
    scope = route["native"]
    site = importlib.import_module("uwros_hello_robot_legacy_site").open_session(
        key, route["sha256"], profile["archive_sha256"])
    checked = {}
    def load(module):
        if module in checked: return checked[module]
        pieces = module.split("."); paths = None
        for count, part in enumerate(pieces, 1):
            prefix = ".".join(pieces[:count])
            pin = profile["modules"].get(prefix, profile.get("parents",{}).get(prefix))
            if not pin: raise ValueError("module outside pinned Body source")
            stream, path, desc = imp.find_module(str(part), paths)
            if stream: stream.close()
            package = os.path.isdir(path)
            actual = os.path.join(path,"__init__.py") if package else path
            with open(actual,"rb") as src:
                if hashlib.sha256(src.read()).hexdigest()!=pin: raise ValueError("Body source digest differs")
            paths = [path] if package else []
        result=importlib.import_module(module)
        if os.path.realpath(inspect.getsourcefile(result))!=os.path.realpath(actual):
            raise ValueError("unexpected imported Body source")
        checked[module]=result
        return result
    sequence = 0
    try:
        while True:
            try: request=read_packet(sock)
            except EOFError: return
            deadline=request["deadline"]
            if request["sequence"]!=sequence+1 or request["key"]!=key or request["digest"]!=route["sha256"] or not now()<deadline<=(1<<63)-1:
                raise ValueError("unapproved or expired native call")
            sequence+=1
            owner, method, declared = (request[k] for k in ("owner","method","declared"))
            module = owner if owner in profile["modules"] else owner.rpartition(".")[0]
            kind = request["kind"]
            if module not in profile["modules"] or declared not in profile["modules"] or not name_pattern.match(method):
                raise ValueError("unknown native operation")
            group=module[len(profile["root"]):].lstrip(".").split(".")[0] or "module"
            cat="query" if kind in ("field","property") or method.startswith(("get_","is_","has_")) and not any(
                v in method for v in ("clear","release","reset","write","enable","calibrat","set_")) else "execute"
            if (scope["group"],scope["category"])!=(group,cat):raise ValueError("operation outside native route")
            meta=dataset["modules"][profile["modules"][declared]]
            if owner==module:
                entry=meta["functions"].get(method,meta.get("fields",{}).get(method))
                known=declared==module and entry and entry["kind"]==kind
            else:
                known=any(c["methods"].get(method,{}).get("kind")==kind for c in meta["classes"].values())
            if not known:raise ValueError("undeclared Body operation")
            data=request["data"]
            if not site.authorize(owner+"."+method,data,deadline):raise ValueError("legacy site declined operation")
            if now()>=deadline:raise IOError("native deadline expired")
            original=load(module);load(declared)
            obj=site.resolve(owner)
            if owner==module:
                if obj is not original:raise ValueError("wrong Body module")
            else:
                cls=getattr(original,owner.rpartition(".")[2])
                if obj is not cls and not isinstance(obj,cls):raise ValueError("wrong Body receiver")
                if not any(base.__module__==declared and meta["classes"].get(base.__name__,{}).get("methods",{}).get(method,{}).get("kind")==kind for base in inspect.getmro(cls)):
                    raise ValueError("method outside the pinned receiver hierarchy")
            args=decode(data["args"],site);kw=decode(data["kwargs"],site)
            if now()>=deadline:raise IOError("native deadline expired")
            if kind=="constructor":
                result=site.construct(owner,args,kw,deadline)
                if not isinstance(result,cls):raise TypeError("wrong constructed native object")
            else:
                member=getattr(obj,method)
                if now()>=deadline:raise IOError("native deadline expired")
                result=member if kind in ("property","field") else member(*args,**kw)
            if data.get("capture"):
                result={u"return":result,u"outputs":[args[i] if type(i) in integer_types else kw[i] for i in data["capture"]]}
            if now()>=deadline:raise IOError("native deadline expired")
            write_packet(sock,{"sequence":sequence,"source":profile["archive_sha256"],"version":dist.version,"value":encode(result,site)})
    finally:site.close()

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--connected-fd",type=int,required=True)
    parser.add_argument("--peer-uid",type=int,required=True)
    parser.add_argument("--route",required=True)
    args=parser.parse_args()
    connection=socket.fromfd(args.connected_fd,socket.AF_UNIX,socket.SOCK_STREAM)
    try:run_worker(connection,args.route,args.peer_uid)
    finally:connection.close()
