"""Controller transport for a single reviewed WrosDeployer peer attachment."""
import hashlib
import http.client
import importlib
import inspect
import ipaddress
import json
import math
import os
import re
import socket
import time
from pathlib import Path
from dobot import Dobot,HERE,MAX_FRAME,catalog
import native_formats

WORD=re.compile(r"[A-Za-z0-9_./+ %-]{0,256}\Z",re.ASCII)
OPTION=re.compile(r"[A-Za-z][A-Za-z0-9_]*=(?:[-+.0-9eE]+|\{[-+.0-9eE, ]+\})\Z",re.ASCII)
TABLE=re.compile(r"\{[-+.0-9eE, ]+\}\Z",re.ASCII)
def remaining(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    timeout=(deadline-time.monotonic_ns())/1e9
    if timeout<=0:raise TimeoutError("Dobot attachment deadline")
    return timeout
def signature(spec):
    args=[inspect.Parameter(p["name"],inspect.Parameter.POSITIONAL_OR_KEYWORD,default=p.get("default",inspect.Parameter.empty)) for p in spec["parameters"]]
    if spec["varargs"]:args.append(inspect.Parameter(spec["varargs"],inspect.Parameter.VAR_POSITIONAL))
    if spec["kwargs"]:args.append(inspect.Parameter(spec["kwargs"],inspect.Parameter.VAR_KEYWORD))
    return inspect.Signature(args)
def tree(value,depth=0):
    if depth>8:raise ValueError("nested controller argument")
    if value is None or type(value) is bool:return
    if type(value) is int and -(1<<63)<=value<1<<64:return
    if type(value) is float and math.isfinite(value):return
    if isinstance(value,str) and ".." not in value and (WORD.fullmatch(value) or OPTION.fullmatch(value) or TABLE.fullmatch(value) or (len(value)<=256 and all(c.isalnum() or c in " _./+%-" for c in value))):return
    if isinstance(value,(list,tuple)) and len(value)<=256:
        for item in value:tree(item,depth+1)
        return
    raise ValueError("invalid controller argument")
def arguments(api,method,args,kwargs):
    spec=api.native_method(method)
    signature(spec).bind(*args,**kwargs)
    return {"arguments":json.dumps([list(args),kwargs],allow_nan=False,ensure_ascii=True,separators=(",",":"))}
def unpack(api,method,request):
    text=request["arguments"]
    if len(text)>16384:raise ValueError("oversize controller arguments")
    def unique(pairs):
        out={}
        for key,value in pairs:
            if key in out:raise ValueError("repeated controller argument")
            out[key]=value
        return out
    args,kwargs=json.loads(text,object_pairs_hook=unique)
    if not isinstance(args,list) or not isinstance(kwargs,dict):raise ValueError("expected positional and named arguments")
    bound=signature(api.native_method(method)).bind(*args,**kwargs)
    return bound
def format_command(api,method,bound,config):
    group,name=method.split("/")
    if method=="dashboard/TcpSendAndParse":
        cmd=bound.arguments["cmd"]
        if cmd not in config.get("allowed_literals",()) or not isinstance(cmd,str) or not re.fullmatch(r"[A-Za-z]\w*\([A-Za-z_0-9.,={} +%-]*\)",cmd,re.ASCII):
            raise PermissionError("unreviewed nested controller command")
        return 'TcpSendAndParse("'+cmd+'")'
    for x in (*bound.args,*bound.kwargs.values()):tree(x)
    if api.version=="tcp6-v3@1.0.0" and method=="move/Jump":
        offsets=bound.args
        if len(offsets)!=6 or any(type(v) not in (float,int) or not math.isfinite(v) for v in offsets):
            raise ValueError("six finite offsets are required")
        return "Jump("+",".join(format(v,".3f") for v in offsets)+")"
    if api.version.startswith("tcp4@") and name=="SetHoldRegs":
        # MG400 bringup publishes the four-argument form and an optional fifth type.
        v=bound.arguments
        table=v["table"]
        count=v["count"]
        if not isinstance(count,int) or not 1<=count<=16:raise ValueError("invalid register count")
        if isinstance(table,(list,tuple)):
            if any(type(x) not in (float,int) for x in table):raise ValueError("invalid register value")
            table="{"+",".join(map(str,table))+"}"
        if not isinstance(table,str) or not TABLE.fullmatch(table) or len(table[1:-1].split(","))!=count:raise ValueError("invalid register table")
        typ=v.get("type")
        if typ is not None and typ not in ("U16","U32","F32","F64"):raise ValueError("invalid register type")
        return "SetHoldRegs("+",".join([str(int(v["id"])),str(int(v["addr"])),str(count),table]+([typ] if typ else []))+")"
    family={"tcp4":"FourAxis","tcp6-v3":"SixAxisV3","tcp6-v4":"SixAxisV4"}[api.version.split("@")[0]]
    cls=getattr(native_formats,family+group.title())
    builder=getattr(cls(),name,None)
    if builder is None:raise NotImplementedError("the pinned vendor client supplies no wire command for "+method)
    cmd=builder(*bound.args,**bound.kwargs)
    if not isinstance(cmd,str) or len(cmd)>16384 or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*\([^();\r\n\x00]*\)",cmd,re.ASCII):
        raise ValueError("vendor formatter produced no single controller command")
    return cmd
def recv_exact(sock,length,deadline):
    out=bytearray()
    while len(out)<length:
        sock.settimeout(remaining(deadline));part=sock.recv(length-len(out))
        if not part:raise EOFError("short controller feedback")
        out.extend(part)
    return bytes(out)
class NativeEndpoint:
    def __init__(self,key,config=None,interlock=None):
        self.route=catalog(HERE/"routes.json")[key];self.api=Dobot(self.route["version"])
        if config is None:
            bindings=os.environ.get("DOBOT_CONTROLLER_BINDINGS")
            if not bindings:raise PermissionError("missing reviewed controller binding")
            config=json.loads(Path(bindings).read_bytes()).get(key,{})
        if config.get("contract_sha256")!=self.route["sha256"]:raise PermissionError("controller contract digest mismatch")
        self.host=str(ipaddress.ip_address(config["address"]))
        native=self.route["native"];self.method=native.get("method");self.feedback=self.method is None
        self.http=self.method=="dashboard/GetError"
        port=30004 if self.feedback else 22000 if self.http else 30003 if self.method.startswith("move/") else 29999
        self.port=int(config.get("port",port));self.config=config
        if not 0<self.port<=65535:raise ValueError("invalid controller port")
        self.sock=None;self.permit=None;self.interlock=interlock
        if self.route["requires_interlock"] and interlock is None:self.interlock=importlib.import_module("uwros_dobot_interlock")
    def arm_device_watchdog(self,data,deadline):
        remaining(deadline)
        if self.permit is not None:return False
        value=self.api._unframe(self.route["request"],data)
        bound=unpack(self.api,self.method,value)
        if not self.http:format_command(self.api,self.method,bound,self.config)
        if not self.interlock.arm(self.route["endpoint"],value,deadline):return False
        self.permit=(hashlib.sha256(data).digest(),deadline)
        return True
    def safe_stop(self):
        self.permit=None
        if self.interlock:self.interlock.stop(self.route["endpoint"])
    def alarm(self,bound,deadline):
        bound.apply_defaults();language=bound.arguments["language"]
        if language not in ("zh_cn","zh_hant","en","ja","de","vi","es","fr","ko","ru"):raise ValueError("invalid controller alarm language")
        conn=http.client.HTTPConnection(self.host,self.port,timeout=remaining(deadline))
        try:
            for method,path,body in (("POST","/interface/language",json.dumps({"type":language})),("GET","/protocol/getAlarm",None)):
                if conn.sock:conn.sock.settimeout(remaining(deadline))
                conn.request(method,path,body,{"Content-Type":"application/json"})
                response=conn.getresponse();data=response.read(min(MAX_FRAME,65536)+1)
                if response.status!=200 or len(data)>min(MAX_FRAME,65536):raise OSError("invalid controller alarm response")
            return json.dumps(json.loads(data),separators=(",",":"),ensure_ascii=False)
        finally:conn.close()
    def transact(self,data,deadline):
        if self.feedback:
            if data:raise ValueError("feedback takes an empty request")
            if self.sock is None:self.sock=socket.create_connection((self.host,self.port),timeout=remaining(deadline))
            try:
                packet=recv_exact(self.sock,1440,deadline)
                self.api._check_feedback(self.route["response"],packet)
                return b"\0"+packet
            except BaseException:
                self.sock.close();self.sock=None;raise
        if self.route["requires_interlock"]:
            permit,self.permit=self.permit,None
            if permit!=(hashlib.sha256(data).digest(),deadline):raise PermissionError("controller operation requires a matching interlock")
        bound=unpack(self.api,self.method,self.api._unframe(self.route["request"],data))
        if self.http:reply=self.alarm(bound,deadline)
        else:
            cmd=format_command(self.api,self.method,bound,self.config).encode("utf-8")
            with socket.create_connection((self.host,self.port),timeout=remaining(deadline)) as sock:
                sock.settimeout(remaining(deadline));sock.sendall(cmd);answer=bytearray()
                while b";" not in answer:
                    sock.settimeout(remaining(deadline));part=sock.recv(4096)
                    if not part:raise EOFError("unterminated Dobot response")
                    answer.extend(part)
                    if len(answer)>min(MAX_FRAME,65536):raise ValueError("controller reply too long")
                payload,_,tail=answer.partition(b";")
                if tail.strip():raise ValueError("unexpected second controller response")
                reply=(payload+b";").decode("utf-8")
        remaining(deadline)
        return b"\0"+self.api.encode(self.route["response"],{"reply":reply})
    def close(self):
        if self.sock:self.sock.close();self.sock=None
        if self.permit:self.safe_stop()

