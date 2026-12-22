"""Private process owning DRFL objects, callback buffers and the verified vendor library."""
import ctypes as C
import hashlib
import json
import math
import os
import secrets
import struct
import sys
from pathlib import Path
from doosan import Doosan,HERE,catalog,wire
from drfl_cycle import BINARY_FLAG,Cycle,eligible
RPC_LIMIT=16<<20
TEXT_CAP=1<<16
def checked_file(path,digest):
    path=Path(path).resolve(strict=True)
    with path.open("rb") as f:
        h=hashlib.sha256()
        while part:=f.read(1<<20):h.update(part)
    if h.hexdigest()!=digest:raise PermissionError("DRFL site library checksum mismatch")
    return path
def zero(api,t):
    if t=="string":return ""
    if t in wire.FORMATS:return False if t=="bool" else 0
    if t.endswith("]"):
        k,_,n=t[:-1].partition("[")
        return [zero(api,k) for _ in range(int(n))]
    return {f:(zero(api,k) if n==0 else [zero(api,k) for _ in range(max(0,n))]) for f,k,n,_ in api.records[t]["fields"]}
def validate_finite(v):
    if isinstance(v,float) and not math.isfinite(v):raise ValueError("nonfinite DRFL input")
    if isinstance(v,dict):
        for x in v.values():validate_finite(x)
    if isinstance(v,(list,tuple)):
        for x in v:validate_finite(x)
def enum_domains(meta):
    domains={}
    for t,names in meta["enums"].items():
        values={v for k,v in names.items() if not k.endswith("_LAST")}
        for k,low in names.items():
            if k.endswith("_MIN") and k[:-4]+"_MAX" in names:
                values.update(range(low,names[k[:-4]+"_MAX"]+1))
        domains[t]=values
    return domains

class Library:
    def __init__(self,cfg):
        self.profile=cfg["profile"];self.api=Doosan(self.profile)
        self.meta=catalog(HERE/"drfl_api.json")[self.profile]
        self.domains=enum_domains(self.meta)
        # Keep typed entry points local to this exact verified library.
        # Arguments, result storage and device handles stay per call.
        self._bindings={}
        self.lib=C.CDLL(str(checked_file(cfg["library"],cfg["library_sha256"])))
        self.lib.u2ros_drfl_profile.argtypes=[];self.lib.u2ros_drfl_profile.restype=C.c_char_p
        if self.lib.u2ros_drfl_profile()!=self.profile.encode():raise ValueError("DRFL header/worker profile mismatch")
        self.handles={};self.callbacks={};self.events={};self.sequence=0;self.cycles={}
        for key,digest in cfg["routes"].items():
            route=self.api._routes[key]
            m=self.meta["methods"].get(route["native"].get("method"))
            if m and eligible(m) and route["version"]==self.profile and digest==route["sha256"]:
                self.cycles[bytes.fromhex(digest)]=Cycle(self,m)
    def size(self,t):
        if t in wire.FORMATS:return struct.calcsize("<"+wire.FORMATS[t])
        if t.endswith("]"):
            base,_,n=t[:-1].partition("[");return int(n)*self.size(base)
        return self.meta["records"][t.rsplit("/",1)[1]]["native_size"]
    def check_type(self,t,v):
        if t in self.domains:
            if v not in self.domains[t]:raise ValueError("invalid DRFL "+t)
            return
        rec=self.meta["records"].get(t)
        if rec and not rec.get("packed_bytes"):
            for f in rec["fields"]:
                if f["base"] not in self.domains and f["base"] not in self.meta["records"]:continue
                value=v[f["name"]]
                if f["dims"]:
                    for item in value:self.check_type(f["base"],item)
                else:self.check_type(f["base"],value)
    def pack(self,t,v):
        if t in wire.FORMATS:return struct.pack("<"+wire.FORMATS[t],v)
        self.check_type(t.rsplit("/",1)[-1],v)
        return self.api.encode(t,v)
    def unpack(self,t,b):
        if t in wire.FORMATS:return struct.unpack("<"+wire.FORMATS[t],b)[0]
        if t.endswith("]"):
            base=t.split("[")[0];step=self.size(base)
            return [self.unpack(base,b[i:i+step]) for i in range(0,len(b),step)]
        return self.api.decode(t,b)
    def read_event(self,name):
        if name not in self.meta["callbacks"]:raise KeyError(name)
        return self.events.get(name) or zero(self.api,"doosan_drfl/msg/Event"+name)
    def callback(self,token,kind,enabled):
        if not enabled:return 0
        key=(token,kind)
        if key in self.callbacks:return C.cast(self.callbacks[key],C.c_void_p).value
        t=self.meta["callbacks"][kind]
        rec=self.meta["pointers"].get(t)
        args=[C.c_void_p] if rec or t.startswith("char[") else [C.c_ubyte if t=="unsigned char" else C.c_int32] if t else []
        @C.CFUNCTYPE(None,*args)
        def capture(*v):
            if token not in self.handles:return
            frame=dict(present=True,handle=token)
            if rec:
                if not v[0]:return
                typ="doosan_drfl/msg/"+rec
                frame["value"]=self.unpack(typ,C.string_at(v[0],self.size(typ)))
            elif t.startswith("char["):
                if not v[0]:return
                bounds=C.CDLL(None).strnlen;bounds.argtypes=[C.c_void_p,C.c_size_t];bounds.restype=C.c_size_t
                size=bounds(v[0],256)
                frame["value"]=list(C.string_at(v[0],size).ljust(256,b"\0"))
            elif t:frame["value"]=v[0]
            self.sequence+=1;frame["sequence"]=self.sequence;self.events[kind]=frame
        self.callbacks[key]=capture
        return C.cast(capture,C.c_void_p).value
    def family(self,m):
        if m["class"]:return m["class"]
        return "udp" if m["name"]=="_create_robot_control_udp" or m["name"] in self.meta["udp_methods"] else "tcp"
    def _binding(self, key, method):
        binding = self._bindings.get(key)
        if binding is None:
            result = method["return"]
            kind = result["kind"]
            if kind == "text":
                capacity = TEXT_CAP
            elif kind == "create":
                capacity = C.sizeof(C.c_void_p)
            else:
                capacity = self.size(result["wire"]) if "wire" in result else 0
            fn = getattr(self.lib, "u2ros_call_" + hashlib.sha256(key.encode()).hexdigest()[:16])
            fn.argtypes = [C.c_void_p, C.POINTER(C.c_void_p), C.c_void_p, C.c_size_t]
            fn.restype = C.c_int64
            binding = fn, capacity, C.c_void_p * len(method["params"])
            self._bindings[key] = binding
        return binding

    def call(self,key,request):
        if key.startswith("event/"):return self.read_event(key[6:])
        m=self.meta["methods"][key];r=m["return"];kind=r["kind"];family=self.family(m)
        new=kind=="create";token=request.get("handle");handle=None
        if new:
            if len(self.handles)>=128:raise ValueError("site object capacity")
        elif not m.get("static"):
            entry=self.handles.get(token)
            if entry is None:raise PermissionError("unknown site handle")
            if family==entry[0]:handle=entry[1]
            elif family=="CDRFL" and entry[0]=="CDRFLEx" and m["kind"]=="cpp":
                cast=self.lib.u2ros_drfl_base;cast.argtypes=[C.c_void_p];cast.restype=C.c_void_p;handle=cast(entry[1])
            else:raise PermissionError("mismatched site handle")
        validate_finite(request)
        args=[];owned=[];outs={};result={}
        for p in m["params"]:
            t=p["kind"];name=p["wire_name"];wt=p["wire"]
            if t=="handle":args.append(None);continue
            if t=="out":
                buf=C.create_string_buffer(self.size(wt));outs[name]=(wt,buf)
            else:
                val=request[name]
                if t=="callback":args.append(self.callback(token,p["callback"],val));continue
                if t=="string":
                    data=val.encode()
                    if b"\0" in data or len(data)>TEXT_CAP:raise ValueError("invalid DRFL text")
                    buf=C.create_string_buffer(data)
                else:
                    if t=="array":
                        if len(val)!=math.prod(p["dims"]):raise ValueError("DRFL array length")
                        fmt = wire.FORMATS.get(p["base"])
                        if fmt is not None:
                            data = struct.pack("<" + str(len(val)) + fmt, *val)
                        else:
                            data = b"".join(self.pack(p["base"], x) for x in val)
                        if name in ("tTargetPos","fTargetPos") and "nPosCount" in request and not 0<=request["nPosCount"]<=p["dims"][0]:
                            raise ValueError("DRFL trajectory count exceeds storage")
                    elif t=="span":
                        if len(val)>p["limit"] or not 0<=request["iSize"]<=len(val):raise ValueError("native print count exceeds storage")
                        data=b"".join(self.pack(p["base"],x) for x in val)
                    elif t=="serial":
                        data=bytes(val)
                        if len(data)>256 or len(data)!=request["nSize"]:raise ValueError("DRFL serial count exceeds payload")
                    else:
                        self.check_type(p["cpp"].removeprefix("const "),val)
                        data=self.pack(wt,val)
                    buf=C.create_string_buffer(data)
            owned.append(buf);args.append(C.addressof(buf))
        if "nCnt" in request and not 0<=request["nCnt"]<=4:raise ValueError("coordinate count exceeds storage")
        func,cap,argv_type=self._binding(key,m)
        argv=argv_type(*args)
        buf=C.create_string_buffer(max(1,cap));n=func(handle,argv,buf,cap)
        nullable=kind in ("matrix","record","text")
        if n<(-1 if nullable else 0) or n>cap or (n>=0 and kind!="text" and n!=cap):raise RuntimeError("DRFL adapter failed")
        for name,(t,v) in outs.items():result[name]=self.unpack(t,v.raw)
        if nullable:result["valid"]=n>=0
        if new:
            ptr=int.from_bytes(buf.raw[:n],sys.byteorder)
            if not ptr:raise RuntimeError("DRFL object creation failed")
            token=secrets.randbits(63) or 1
            while token in self.handles:token=secrets.randbits(63) or 1
            self.handles[token]=(family,ptr);result["result"]=token
        elif "wire" in r:
            result["result"]=zero(self.api,r["wire"]) if n<0 else buf.raw[:n].decode() if kind=="text" else self.unpack(r["wire"],buf.raw[:n])
        if m["kind"]=="destroy" or m["name"] in ("_DestroyRobotControl","_destroy_robot_control_udp"):
            del self.handles[token]
            for k in [k for k in self.callbacks if k[0]==token]:del self.callbacks[k]
        return result

def write_packet(stream,data):
    b=json.dumps(data,allow_nan=False,separators=(",",":"),default=list).encode()
    if len(b)>RPC_LIMIT:raise ValueError("DRFL RPC capacity exceeded")
    stream.write(struct.pack("<I",len(b))+b);stream.flush()
def run():
    cfg=json.loads(Path(sys.argv[1]).read_bytes())
    source=sys.stdin.buffer
    # Some vendor releases print diagnostics to stdout. The binary transport owns a separate fd.
    destination=os.fdopen(os.dup(sys.stdout.fileno()),"wb",buffering=0)
    os.dup2(sys.stderr.fileno(),sys.stdout.fileno())
    worker=Library(cfg)
    while head:=source.read(4):
        if len(head)!=4:raise EOFError
        n,=struct.unpack("<I",head);binary=bool(n&BINARY_FLAG);n&=~BINARY_FLAG
        if n>RPC_LIMIT:raise ValueError("DRFL RPC capacity exceeded")
        data=source.read(n)
        if len(data)!=n:raise EOFError
        if binary:
            try:reply=b"\0"+worker.cycles[data[:32]].invoke(data[32:])
            except (ValueError,KeyError,PermissionError,RuntimeError,OverflowError) as ex:reply=b"\1"+str(ex).encode()
            destination.write(struct.pack("<I",len(reply))+reply)
            continue
        try:
            msg=json.loads(data);reply={"ok":True,"result":worker.call(msg["method"],msg["request"])}
        except (RuntimeError,ValueError,PermissionError,KeyError,TypeError,OverflowError) as ex:reply={"ok":False,"error":str(ex)}
        write_packet(destination,reply)
if __name__=="__main__":run()
