"""Local socket activation for Doosan's native SDK. Run one broker per site and trust domain."""
import argparse
import hashlib
import importlib
import ipaddress
import json
import os
from pathlib import Path
import select
import socket
import struct
import subprocess
import sys
import time
from doosan import Doosan,HERE,MAX_FRAME,catalog
from drfl_native import RPC_LIMIT
from drfl_cycle import BINARY_FLAG,eligible
HEADER=struct.Struct("<8s32sQI")
MAGIC=b"DSDRFL1\0"
def remaining(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    seconds=(deadline-time.monotonic_ns())/1e9
    if seconds<=0:raise TimeoutError("DRFL deadline expired")
    return seconds
def receive(sock,n,deadline):
    buf=bytearray()
    while len(buf)<n:
        sock.settimeout(remaining(deadline))
        chunk=sock.recv(n-len(buf))
        if not chunk:raise EOFError("DRFL connection closed")
        buf.extend(chunk)
    return bytes(buf)
def check_peer(sock,uid):
    if sock.family!=socket.AF_UNIX or struct.unpack("3i",sock.getsockopt(socket.SOL_SOCKET,socket.SO_PEERCRED,12))[1]!=uid:
        raise PermissionError("unexpected DRFL site UID")
def request(api,r,data):
    if r["request"]:return api._unframe(r["request"],data)
    if data:raise ValueError("event reads take an empty request")
    return {}
class DrflEndpoint:
    def __init__(self,key,config=None,interlock=None):
        self.route=catalog(HERE/"routes.json")[key];self.api=Doosan(self.route["version"])
        self.digest=bytes.fromhex(self.route["sha256"]);self.guard=interlock;self.permit=None
        self.cycle_reply=0
        key_method=self.route["native"].get("method")
        if key_method:
            method=self.api.native_method(key_method)
            if eligible(method):
                ret=method["return"]
                if ret["kind"]=="scalar":self.cycle_reply=2
                elif ret.get("pointee")=="RT_OUTPUT_DATA_LIST":
                    rec=catalog(HERE/"drfl_api.json")[self.route["version"]]["records"][ret["pointee"]]
                    numeric={"float","double","unsigned char","unsigned short","unsigned int"}
                    if rec["fields"] and all(f["base"] in numeric for f in rec["fields"]):
                        self.cycle_reply=2+rec["native_size"]
        if config is None:
            path=os.environ.get("DOOSAN_DRFL_BINDINGS")
            if not path:raise PermissionError("missing DRFL site binding")
            config=json.loads(Path(path).read_bytes())[key]
        if config.get("contract_sha256")!=self.digest.hex():raise PermissionError("unbound DRFL contract")
        self.path=config["socket"];self.uid=int(config["peer_uid"])
        if self.route["requires_interlock"] and self.guard is None:self.guard=importlib.import_module("uwros_doosan_interlock")
    def arm_device_watchdog(self,data,deadline):
        remaining(deadline)
        if self.permit or not self.guard.arm(self.route["endpoint"],request(self.api,self.route,data),deadline):return False
        self.permit=(hashlib.sha256(data).digest(),deadline);return True
    def safe_stop(self):
        self.permit=None
        if self.guard:self.guard.stop(self.route["endpoint"])
    def transact(self,data,deadline):
        if self.route["requires_interlock"]:
            permit,self.permit=self.permit,None
            if permit!=(hashlib.sha256(data).digest(),deadline):raise PermissionError("missing native device interlock")
        elif self.cycle_reply:
            if len(data)!=9 or data[0]:raise ValueError("invalid native real-time feedback request")
        else:request(self.api,self.route,data)
        with socket.socket(socket.AF_UNIX,socket.SOCK_STREAM) as sock:
            sock.settimeout(remaining(deadline));sock.connect(self.path);check_peer(sock,self.uid)
            sock.sendall(HEADER.pack(MAGIC,self.digest,deadline,len(data))+data)
            magic,digest,end,n=HEADER.unpack(receive(sock,HEADER.size,deadline))
            if (magic,digest,end)!=(MAGIC,self.digest,deadline) or n>MAX_FRAME:raise ValueError("invalid DRFL worker reply")
            body=receive(sock,n,deadline)
            if self.cycle_reply:
                if len(body)!=self.cycle_reply or body[0] or body[1]>1:raise ValueError("invalid native real-time response")
            else:self.api._unframe(self.route["response"],body)
            return body
    def close(self):
        if self.permit:self.safe_stop()

class Worker:
    def __init__(self,config):
        self.config=str(config);self.child=None
    def close(self):
        if self.child is not None:
            self.child.kill();self.child.wait();self.child.stdin.close();self.child.stdout.close();self.child=None
    def call(self,method,value,deadline):
        data=json.dumps(dict(method=method,request=value),allow_nan=False,default=list,separators=(",",":")).encode()
        reply=json.loads(self.exchange(data,deadline))
        if not reply["ok"]:raise ValueError(reply["error"])
        return reply["result"]
    def cycle(self,digest,frame,deadline):
        data=self.exchange(digest+frame,deadline,binary=True)
        if not data or data[0]:raise ValueError(data[1:].decode(errors="replace") if data else "empty native cycle reply")
        return data[1:]
    def exchange(self,data,deadline,binary=False):
        if self.child is None:
            self.child=subprocess.Popen([sys.executable,"-B",str(HERE/"drfl_native.py"),self.config],stdin=subprocess.PIPE,stdout=subprocess.PIPE,bufsize=0)
            for file in (self.child.stdin,self.child.stdout):os.set_blocking(file.fileno(),False)
        inp=self.child.stdout.fileno();out=self.child.stdin.fileno()
        def read(n):
            b=bytearray()
            while len(b)<n:
                if not select.select([inp],[],[],remaining(deadline))[0]:raise TimeoutError("DRFL site deadline")
                part=os.read(inp,n-len(b))
                if not part:raise EOFError("DRFL process exited")
                b.extend(part)
            return bytes(b)
        if len(data)>RPC_LIMIT:raise ValueError("DRFL RPC request capacity")
        try:
            buf=memoryview(struct.pack("<I",len(data)|(BINARY_FLAG if binary else 0))+data)
            while buf:
                if not select.select([],[out],[],remaining(deadline))[1]:raise TimeoutError("DRFL site write deadline")
                buf=buf[os.write(out,buf):]
            n,=struct.unpack("<I",read(4))
            if n>RPC_LIMIT:raise ValueError("DRFL RPC reply capacity")
            return read(n)
        except (OSError,EOFError,ValueError):
            self.close();raise

def review(m,request,cfg):
    name=m["name"].lstrip("_").replace("_","").lower()
    fields=json.loads(json.dumps({k:v for k,v in request.items() if k!="handle"},default=list,allow_nan=False))
    # A connection has one locally approved destination. Additional remote I/O and
    # interpreter operations require approval of the complete non-handle arguments.
    if name in ("openconnection","connectrtcontrol"):
        setting=cfg.get("target",{})
        ip=next((v for k,v in fields.items() if "ipaddr" in k.lower()),None)
        port=next((v for k,v in fields.items() if "port" in k.lower()),None)
        approved=setting.get("rt_port" if name=="connectrtcontrol" else "port")
        if ip is None or str(ipaddress.ip_address(ip))!=setting.get("address") or port!=approved:
            raise PermissionError("connection target differs from site binding")
    privileged=(any("ipaddr" in p.lower() or "filename" in p.lower() or "drlprogram" in p.lower() for p in fields)
                or "serialwrite" in name or name.startswith(("drlstart","playdrl","manageaccess","setrobotnetwork")))
    if privileged and name not in ("openconnection","connectrtcontrol"):
        if fields not in cfg.get("allowed_arguments",{}).get(m["key"],[]):raise PermissionError("native arguments require site approval")
def grants(cfg):
    rts=catalog(HERE/"routes.json");result={}
    for key,d in cfg["routes"].items():
        r=rts[key]
        if r["transport"]!="drfl" or r["version"]!=cfg["profile"] or d!=r["sha256"]:raise PermissionError("unreviewed DRFL route")
        result[bytes.fromhex(d)]=r
    return result
def handle(sock,cfg,allowed,worker):
    check_peer(sock,int(cfg["peer_uid"]))
    magic,d,deadline,n=HEADER.unpack(receive(sock,HEADER.size,time.monotonic_ns()+3_000_000_000))
    if magic!=MAGIC or d not in allowed or n>MAX_FRAME or not time.monotonic_ns()<deadline<=(1<<63)-1:raise PermissionError("invalid DRFL site request")
    route=allowed[d];api=Doosan(route["version"]);frame=receive(sock,n,deadline)
    meta=route["native"];key=meta.get("method");m=api.native_method(key) if key else None
    if m and eligible(m):
        body=worker.cycle(d,frame,deadline)
    else:
        v=request(api,route,frame)
        if m:review(m,v,cfg)
        else:key="event/"+meta["event"]
        result=worker.call(key,v,deadline)
        body=b"\0"+api.encode(route["response"],result)
    sock.settimeout(remaining(deadline));sock.sendall(HEADER.pack(MAGIC,d,deadline,len(body))+body)
def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument("--listen-fd",type=int,required=True);parser.add_argument("--config",type=Path,required=True)
    args=parser.parse_args();cfg=json.loads(args.config.read_bytes());allowed=grants(cfg);worker=Worker(args.config)
    with socket.socket(fileno=args.listen_fd) as server:
        if server.family!=socket.AF_UNIX:raise ValueError("expected a Unix listening socket")
        try:
            while True:
                with server.accept()[0] as sock:
                    try:handle(sock,cfg,allowed,worker)
                    except (KeyError,ValueError,OSError,EOFError):continue
        finally:worker.close()
if __name__=="__main__":main()
