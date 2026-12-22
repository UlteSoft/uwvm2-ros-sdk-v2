"""Invoke a pinned Stretch Body operation through one locally provisioned WrosDeployer endpoint."""
import array
import asyncio
import base64
import concurrent.futures
import hashlib
import importlib
import importlib.metadata
import importlib.machinery
import inspect
import json
import math
import sys
import struct
import time
from functools import lru_cache
from pathlib import Path
from hello_robot import HERE, HelloRobot, catalog

MAX_ARGUMENT_BYTES = 1 << 20
MAX_DEPTH = 24

def _group(profile,module):
    return module[len(profile["root"]):].lstrip(".").split(".")[0] or "module"

def _category(method):
    return "query" if method.startswith(("get_","is_","has_")) and not any(x in method for x in ("clear","release","reset","write","enable","calibrat","set_")) else "execute"

def _base_name(base,module,owner,metadata,profile):
    name,_,rest=base.partition(".")
    resolved=metadata["aliases"].get(name)
    if resolved:
        if resolved.startswith("."):
            package=module if module+"."+name in profile["modules"] else module.rpartition(".")[0]
            try:resolved=importlib.util.resolve_name(resolved,package)
            except ImportError:return ""
        return resolved+("."+rest if rest else "")
    return module+"."+base if "." not in base else base

@lru_cache(maxsize=512)
def operations(version,owner):
    data=catalog(HERE/"native_api.json")
    p=data["profiles"][version]
    if owner in p["modules"]:
        m=data["modules"][p["modules"][owner]]
        return {n:(owner,desc) for n,desc in {**m.get("fields",{}),**m["functions"]}.items()}
    mod,_,cls=owner.rpartition(".")
    def members(module,name,seen):
        if (module,name) in seen or module not in p["modules"]:return {}
        metadata=data["modules"][p["modules"][module]]
        c=metadata["classes"].get(name)
        if c is None:return {}
        out={}
        for base in reversed(c["bases"]):
            parent=_base_name(base,module,name,metadata,p);bm,_,bc=parent.rpartition(".")
            out.update(members(bm,bc,seen|{(module,name)}))
        out.update((n,(module,desc)) for n,desc in c["methods"].items())
        return out
    return members(mod,cls,set())

@lru_cache(maxsize=4096)
def _resolve_operation(version, qualified):
    owner,sep,name=qualified.rpartition(".")
    if not sep or not name.isidentifier() or name.startswith("_"):raise ValueError("invalid public operation")
    try:declared,definition=operations(version,owner)[name]
    except KeyError:raise ValueError("operation absent from selected release") from None
    p=catalog(HERE/"native_api.json")["profiles"][version]
    mod=owner if owner in p["modules"] else owner.rpartition(".")[0]
    return dict(owner=owner,method=name,declared=declared,group=_group(p,mod),category="query" if definition["kind"] in ("field","property") else _category(name),**definition)

def signature(version, qualified):
    # A caller editing its copy must not mutate the cached contract.
    result = _resolve_operation(version, qualified).copy()
    if "parameters" in result:
        result["parameters"] = [list(p) for p in result["parameters"]]
    return result


@lru_cache(maxsize=2048)
def _argument_signature(parameters):
    # Cache the immutable shape, never bound values, site data, or a mutable descriptor.
    kinds = dict(posonly=inspect.Parameter.POSITIONAL_ONLY, pos=inspect.Parameter.POSITIONAL_OR_KEYWORD,
                 args=inspect.Parameter.VAR_POSITIONAL, kw=inspect.Parameter.KEYWORD_ONLY,
                 kwargs=inspect.Parameter.VAR_KEYWORD)
    signature = inspect.Signature(inspect.Parameter(name, kinds[kind],
        default=inspect.Parameter.empty if default is None else default)
        for name, kind, default in parameters)
    # Fast path only for valid calls with no keywords. Keep Signature.bind
    # for every error so positional-only, duplicate and missing arguments
    # have the same diagnostics as before.
    low = high = 0
    for _, kind, default in parameters:
        if kind in ("pos", "posonly"):
            high += 1
            if default is None:
                low += 1
        elif kind == "args":
            high = sys.maxsize
        elif kind == "kw" and default is None:
            high = -1
            break
    return signature, low, high


def _validate_args(desc,args,kwargs):
    if type(args) not in (list,tuple) or type(kwargs) is not dict or (
            kwargs and not all(type(k) is str for k in kwargs)):
        raise ValueError("invalid argument vectors")
    signature, low, high = _argument_signature(tuple(map(tuple, desc["parameters"])))
    if not kwargs and low <= len(args) <= high:
        return
    signature.bind(*args, **kwargs)


def _encode(value,session=None,depth=0):
    if depth>MAX_DEPTH:raise ValueError("native argument nesting limit")
    if value is None or type(value) in (str,bool,int):return value
    if type(value) is float:
        if not math.isfinite(value):raise ValueError("non-finite native scalar")
        return value
    if isinstance(value,(bytes,bytearray,memoryview)):
        if isinstance(value,memoryview):
            if value.ndim > 8 or not value.c_contiguous or value.format not in "bBhHiIlLqQfdc?" or len(value.format)!=1:
                raise ValueError("expected a contiguous native numeric memoryview")
            if value.nbytes>MAX_ARGUMENT_BYTES:raise ValueError("native buffer capacity exceeded")
            return {"$memoryview":[value.format,list(value.shape),value.readonly,base64.b64encode(value).decode("ascii")]}
        if len(value)>MAX_ARGUMENT_BYTES:raise ValueError("native buffer capacity exceeded")
        key="$bytearray" if isinstance(value,bytearray) else "$bytes"
        return {key:base64.b64encode(value).decode("ascii")}
    if isinstance(value,array.array):
        if value.typecode not in "bBhHiIlLqQfd":
            raise ValueError("invalid array element type")
        if depth == MAX_DEPTH and value:
            raise ValueError("native argument nesting limit")
        items = value.tolist()
        if value.typecode in "fd" and not all(map(math.isfinite,items)):
            raise ValueError("non-finite native scalar")
        return {"$array":[value.typecode,items]}
    if type(value) in (list,tuple):
        seq=[_encode(x,session,depth+1) for x in value]
        return {"$tuple":seq} if type(value) is tuple else seq
    if type(value) is dict and all(type(k) is str and not k.startswith("$") for k in value):return {k:_encode(v,session,depth+1) for k,v in value.items()}
    if type(value).__module__.split(".")[0]=="numpy":
        import numpy as np
        if isinstance(value,np.generic):return _encode(value.item(),session,depth+1)
        if isinstance(value,np.ndarray) and value.dtype.kind in "biufc" and value.ndim<=8:
            if value.nbytes>MAX_ARGUMENT_BYTES:raise ValueError("native array capacity exceeded")
            return {"$ndarray":[value.dtype.str,list(value.shape),base64.b64encode(value.tobytes(order="C")).decode("ascii")]}
    if isinstance(value,Reference):return {"$ref":value.key}
    if session is not None and callable(getattr(session,"export_reference",None)):
        return {"$ref":Reference(session.export_reference(value)).key}
    raise TypeError("native value requires a site-bound reference")

class Reference:
    def __init__(self,key):
        if not isinstance(key,str) or not key or len(key)>128:raise ValueError("invalid site reference")
        self.key=key

def _decode(value,session=None,depth=0):
    if depth>MAX_DEPTH:raise ValueError("native argument nesting limit")
    if type(value) is list:return [_decode(v,session,depth+1) for v in value]
    if type(value) is not dict:
        if type(value) is float and not math.isfinite(value):raise ValueError("non-finite native scalar")
        return value
    key = next(iter(value)) if len(value)==1 else None
    if key in ("$bytes","$bytearray"):
        raw=base64.b64decode(value[key],validate=True)
        if len(raw)>MAX_ARGUMENT_BYTES:raise ValueError("native buffer capacity exceeded")
        return raw if key=="$bytes" else bytearray(raw)
    if key=="$memoryview":
        fmt,shape,readonly,data=value["$memoryview"]
        if type(fmt) is not str or len(fmt)!=1 or fmt not in "bBhHiIlLqQfdc?" or type(readonly) is not bool:
            raise ValueError("invalid native buffer format")
        if type(shape) is not list or len(shape)>8 or any(type(n) is not int or not 0<=n<=MAX_ARGUMENT_BYTES for n in shape):
            raise ValueError("invalid native buffer dimensions")
        raw=base64.b64decode(data,validate=True)
        if len(raw)>MAX_ARGUMENT_BYTES or math.prod(shape)*struct.calcsize(fmt)!=len(raw):raise ValueError("invalid native buffer storage")
        view=memoryview(raw if readonly else bytearray(raw))
        return view.cast(fmt) if len(shape)==1 else view.cast(fmt,shape)
    if key=="$tuple":return tuple(_decode(v,session,depth+1) for v in value["$tuple"])
    if key=="$array":
        code,items=value["$array"]
        if code not in ("b","B","h","H","i","I","l","L","q","Q","f","d"):raise ValueError("invalid array element type")
        if type(items) is not list:
            raise ValueError("invalid array payload")
        if depth == MAX_DEPTH and items:
            raise ValueError("native argument nesting limit")
        result = array.array(code,items)
        if code in ("f","d") and not all(map(math.isfinite,result)):
            raise ValueError("non-finite native scalar")
        return result
    if key=="$ndarray":
        import numpy as np
        dtype,shape,data=value["$ndarray"]
        if not isinstance(dtype,str) or len(dtype)>8 or not isinstance(shape,list) or len(shape)>8 or any(type(n) is not int or not 0<=n<=MAX_ARGUMENT_BYTES for n in shape):raise ValueError("invalid array shape")
        dtype=np.dtype(dtype)
        if dtype.kind not in "biufc" or not 0<dtype.itemsize<=32:raise ValueError("invalid array element type")
        size=math.prod(shape)*dtype.itemsize
        raw=base64.b64decode(data,validate=True)
        if size!=len(raw) or size>MAX_ARGUMENT_BYTES:raise ValueError("invalid array storage")
        return np.frombuffer(raw,dtype=dtype).reshape(shape).copy()
    if key=="$ref":
        ref=Reference(value["$ref"])
        return ref if session is None else session.resolve_reference(ref.key)
    if any(k.startswith("$") for k in value):raise ValueError("invalid native argument record")
    return {k:_decode(v,session,depth+1) for k,v in value.items()}

def native_request(api,operation,args=(),kwargs=None,*,capture=()):
    desc=_resolve_operation(api.version,operation);kwargs={} if kwargs is None else kwargs
    _validate_args(desc,args,kwargs)
    key=api.version+":call:/body/"+desc["group"]+"/"+desc["category"]
    if not args and not kwargs and not capture:
        return key,{"operation":operation,"arguments":'{"args":[],"kwargs":{}}'}
    data={"args":_encode(args if type(args) is list else list(args)),"kwargs":_encode(kwargs)}
    if capture:
        _check_capture(capture,args,kwargs)
        data["capture"]=list(capture)
    text=json.dumps(data,separators=(",",":"),allow_nan=False)
    # json.dumps uses ensure_ascii=True, so character count equals wire length.
    if len(text)>MAX_ARGUMENT_BYTES:raise ValueError("native argument capacity exceeded")
    return key,{"operation":operation,"arguments":text}

def _check_capture(keys,args,kwargs):
    if not isinstance(keys,(list,tuple)) or len(keys)>64 or not all((type(i) is int and 0<=i<len(args)) or (type(i) is str and i in kwargs) for i in keys):raise ValueError("invalid native output parameter selection")

def native_result(record):return _decode(json.loads(record["value"]))

class Endpoint:
    def __init__(self,key,*,session_factory=None):
        self.route=catalog(HERE/"routes.json")[key];self.api=HelloRobot(self.route["version"])
        self.profile=catalog(HERE/"native_api.json")["profiles"][self.api.version]
        if self.route["transport"]!="stretch-body":raise ValueError("not a Stretch Body attachment")
        from body_compat import prepare
        prepare(self.api.version)
        if session_factory is None:session_factory=importlib.import_module("uwros_hello_robot_site").open_session
        self.session=session_factory(key,self.route["sha256"],self.profile.get("git_revision") or self.profile["archive_sha256"])
        self.worker=None
        try:
            opener=getattr(self.session,"open_legacy_socket",None)
            if self.api.version.startswith("body@") and callable(opener):
                from native_worker import Client
                sock,uid=opener()
                try:self.worker=Client(sock,uid,key,self.route["sha256"],self.profile)
                except BaseException:
                    sock.close();raise
            elif importlib.metadata.version(self.profile["distribution"])!=self.profile["version"]:
                raise ValueError("installed Stretch Body release differs from the deployment")
        except BaseException:
            self.session.close();raise
        self.checked=set();self.pool=concurrent.futures.ThreadPoolExecutor(max_workers=1)
    def _check_module(self,mod):
        if mod in self.checked:return
        expected=self.profile["modules"].get(mod)
        # Resolve and verify the installed source before import executes its module body.
        search=sys.path
        parts=mod.split(".")
        for end in range(1,len(parts)+1):
            prefix=".".join(parts[:end])
            spec=importlib.machinery.PathFinder.find_spec(prefix,search)
            if spec is None:raise ValueError("missing installed Stretch module "+prefix)
            pins=self.profile.get("parents",{})
            pin=self.profile["modules"].get(prefix,pins.get(prefix))
            if pin is None and (prefix not in pins or spec.origin is not None):
                raise ValueError("unverified enclosing package "+prefix)
            if pin is not None and (not spec.origin or hashlib.sha256(Path(spec.origin).read_bytes()).hexdigest()!=pin):
                raise ValueError("installed Stretch source differs at "+prefix)
            search=spec.submodule_search_locations
        if expected is None or not spec.origin:raise ValueError("module absent from pinned sources")
        package=importlib.import_module(mod)
        if Path(inspect.getsourcefile(package)).resolve()!=Path(spec.origin).resolve():raise ValueError("loaded module differs from verified source")
        self.checked.add(mod)
    def _invoke(self,body,deadline):
        # A call can expire while waiting for the single driver thread.
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        value=self.api._unframe(self.route["request"],body)
        operation=value["operation"];desc=signature(self.api.version,operation);native=self.route["native"]
        if desc["group"]!=native["group"] or desc["category"]!=native["category"]:raise PermissionError("operation outside attached route")
        text=value["arguments"]
        if len(text.encode())>MAX_ARGUMENT_BYTES:raise ValueError("native argument capacity exceeded")
        data=json.loads(text)
        if type(data) is not dict or set(data) not in ({"args","kwargs"},{"args","kwargs","capture"}):raise ValueError("invalid invocation")
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        if not self.session.authorize(operation,data,deadline):raise PermissionError("site declined the operation")
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        context=None if self.worker is not None else self.session
        args=_decode(data["args"],context);kw=_decode(data["kwargs"],context);_validate_args(desc,args,kw)
        _check_capture(data.get("capture",[]),args,kw)
        if self.worker is not None:
            if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
            value=self.worker.call(desc,data,deadline)
            if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
            encoded=json.dumps(value,separators=(",",":"),allow_nan=False)
            if len(encoded)>MAX_ARGUMENT_BYTES:raise ValueError("native response capacity exceeded")
            return b"\0"+self.api.encode(self.route["response"],{"value":encoded})
        mod=desc["owner"] if desc["owner"] in self.profile["modules"] else desc["owner"].rpartition(".")[0]
        self._check_module(mod);self._check_module(desc["declared"])
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        obj=self.session.resolve(desc["owner"])
        if desc["owner"] in self.profile["modules"]:
            if obj is not sys.modules[mod]:raise PermissionError("site supplied the wrong native module")
        else:
            cls=getattr(sys.modules[mod],desc["owner"].rpartition(".")[2])
            if not isinstance(obj,cls) and obj is not cls:raise PermissionError("site supplied the wrong native object")
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        if desc["kind"]=="constructor":
            result=self.session.construct(desc["owner"],args,kw,deadline)
            if not isinstance(result,cls):raise TypeError("site constructor returned the wrong type")
        else:
            member=getattr(obj,desc["method"])
            if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
            result=member if desc["kind"] in ("property","field") else member(*args,**kw)
        if inspect.isawaitable(result):
            if time.monotonic_ns()>=deadline:
                if inspect.iscoroutine(result):result.close()
                raise TimeoutError("native deadline expired")
            result=asyncio.run(result)
        if time.monotonic_ns()>=deadline:raise TimeoutError("native deadline expired")
        if data.get("capture"):
            result={"return":result,"outputs":[args[i] if type(i) is int else kw[i] for i in data["capture"]]}
        encoded=json.dumps(_encode(result,self.session),separators=(",",":"),allow_nan=False)
        if len(encoded)>MAX_ARGUMENT_BYTES:raise ValueError("native response capacity exceeded")
        return b"\0"+self.api.encode(self.route["response"],{"value":encoded})
    def transact(self,body,deadline):
        remaining=(deadline-time.monotonic_ns())/1e9
        if remaining<=0:raise TimeoutError("native deadline expired")
        return self.pool.submit(self._invoke,body,deadline).result(timeout=remaining)
    def arm_device_watchdog(self,body,deadline):return bool(self.session.arm_device_watchdog(body,deadline))
    def safe_stop(self):self.session.safe_stop()
    def close(self):
        self.pool.shutdown(wait=False,cancel_futures=True) if sys.version_info>=(3,9) else self.pool.shutdown(wait=False)
        try:
            if self.worker is not None:self.worker.close()
        finally:self.session.close()
