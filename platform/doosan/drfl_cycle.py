"""Fixed-layout real-time cycles between the site broker and its private DRFL process."""
import ctypes as C
import hashlib
import math
import struct
from doosan import wire

BINARY_FLAG=1<<31

def eligible(m):
    if not m["name"].lower().endswith("_rt"):return False
    ret=m["return"]
    if not (ret.get("wire")=="bool" or ret.get("pointee")=="RT_OUTPUT_DATA_LIST"):return False
    for p in m["params"]:
        if p["kind"]=="handle":continue
        if p["kind"]=="array" and p["base"] in ("float32","float64"):continue
        if p["kind"]=="scalar" and p["wire"] in wire.FORMATS:continue
        return False
    return True

class Cycle:
    def __init__(self,library,m):
        self.library=library;self.family=library.family(m);self.parts=[];self.pointers=[];offset=8
        for p in m["params"]:
            if p["kind"]=="handle":
                self.pointers.append(None);continue
            t=p.get("base",p["wire"]);fmt=wire.FORMATS[t];width=struct.calcsize("<"+fmt)
            count=math.prod(p["dims"]) if p["kind"]=="array" else 1
            if offset%width:raise ValueError("unaligned native cycle layout")
            self.parts.append((offset,width*count,fmt,library.domains.get(p["cpp"])))
            self.pointers.append(offset);offset+=width*count
        self.size=offset;self.ret=m["return"];self.capacity=library.size(self.ret["wire"])
        self.method=getattr(library.lib,"u2ros_call_"+hashlib.sha256(m["key"].encode()).hexdigest()[:16])
        self.method.argtypes=[C.c_void_p,C.POINTER(C.c_void_p),C.c_void_p,C.c_size_t];self.method.restype=C.c_int64
    def invoke(self,framed):
        if len(framed)!=self.size+1 or framed[0]:raise ValueError("invalid native cycle frame")
        raw=memoryview(framed)[1:]
        token,=struct.unpack_from("<Q",raw);h=self.library.handles.get(token)
        if h is None or h[0]!=self.family:raise PermissionError("wrong native cycle handle")
        for pos,size,fmt,enum in self.parts:
            if fmt in ("f","d") and not all(math.isfinite(x[0]) for x in struct.iter_unpack("<"+fmt,raw[pos:pos+size])):
                raise ValueError("nonfinite native cycle")
            if enum and struct.unpack_from("<"+fmt,raw,pos)[0] not in enum:raise ValueError("invalid native cycle enum")
            if fmt=="?" and raw[pos]>1:raise ValueError("invalid native cycle boolean")
        body=C.create_string_buffer(bytes(raw));base=C.addressof(body)
        args=(C.c_void_p*len(self.pointers))(*(base+p if p is not None else None for p in self.pointers))
        output=C.create_string_buffer(self.capacity);n=self.method(h[1],args,output,self.capacity)
        if self.ret["kind"]=="record":
            if n==-1:return b"\0\0"+bytes(self.capacity)
            if n!=self.capacity:raise RuntimeError("invalid native cycle result")
            return b"\0\1"+output.raw
        if n!=1 or output.raw[0]>1:raise RuntimeError("invalid native cycle acknowledgement")
        return b"\0"+output.raw
