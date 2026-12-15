"""Route a single typed ATOM SDK call to a credential-checked local robot-side worker."""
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
import time
from dobot import Dobot,HERE,MAX_FRAME,catalog
from native_backend import remaining,recv_exact

HEADER=struct.Struct("<8s32sQI")
MAGIC=b"DBATOM1\0"
def peer(sock,uid):
    if sock.family!=socket.AF_UNIX or struct.unpack("3i",sock.getsockopt(socket.SOL_SOCKET,socket.SO_PEERCRED,12))[1]!=uid:
        raise PermissionError("ATOM worker UID mismatch")
class AtomEndpoint:
    def __init__(self,key,config=None,interlock=None):
        self.route=catalog(HERE/"routes.json")[key];self.digest=bytes.fromhex(self.route["sha256"])
        self.api=Dobot(self.route["version"]);self.permit=None;self.guard=interlock
        if config is None:
            f=os.environ.get("DOBOT_ATOM_BINDINGS")
            if not f:raise PermissionError("missing ATOM SDK site binding")
            config=json.loads(Path(f).read_bytes()).get(key,{})
        if config.get("contract_sha256")!=self.digest.hex():raise PermissionError("ATOM SDK contract mismatch")
        self.path=config["socket"];self.uid=int(config["peer_uid"])
        if self.route["requires_interlock"] and self.guard is None:self.guard=importlib.import_module("uwros_dobot_interlock")
    def arm_device_watchdog(self,data,deadline):
        remaining(deadline)
        if self.permit or not self.guard.arm(self.route["endpoint"],self.api._unframe(self.route["request"],data),deadline):return False
        self.permit=(hashlib.sha256(data).digest(),deadline);return True
    def safe_stop(self):
        self.permit=None
        if self.guard:self.guard.stop(self.route["endpoint"])
    def transact(self,data,deadline):
        if self.route["requires_interlock"]:
            permit,self.permit=self.permit,None
            if permit!=(hashlib.sha256(data).digest(),deadline):raise PermissionError("missing ATOM approval")
        self.api._unframe(self.route["request"],data)
        with socket.socket(socket.AF_UNIX,socket.SOCK_STREAM) as sock:
            sock.settimeout(remaining(deadline));sock.connect(self.path);peer(sock,self.uid)
            sock.sendall(HEADER.pack(MAGIC,self.digest,deadline,len(data))+data)
            magic,digest,end,n=HEADER.unpack(recv_exact(sock,HEADER.size,deadline))
            if (magic,digest,end)!=(MAGIC,self.digest,deadline) or n>MAX_FRAME:raise ValueError("invalid ATOM response header")
            response=recv_exact(sock,n,deadline);self.api._unframe(self.route["response"],response)
            return response
    def close(self):
        if self.permit:self.safe_stop()

class Worker:
    def __init__(self,args):self.args=args;self.child=None
    def close(self):
        if self.child:
            self.child.kill();self.child.wait()
            self.child.stdin.close();self.child.stdout.close();self.child=None
    def call(self,method,value,deadline):
        if not self.child:
            self.child=subprocess.Popen(self.args,stdin=subprocess.PIPE,stdout=subprocess.PIPE,bufsize=0)
            for stream in (self.child.stdin,self.child.stdout):os.set_blocking(stream.fileno(),False)
        infd=self.child.stdin.fileno();outfd=self.child.stdout.fileno()
        def receive(n):
            data=bytearray()
            while len(data)<n:
                if not select.select([outfd],[],[],remaining(deadline))[0]:raise TimeoutError("ATOM RPC deadline")
                part=os.read(outfd,n-len(data))
                if not part:raise EOFError("ATOM RPC worker exited")
                data.extend(part)
            return data
        raw=json.dumps({"method":method,"request":value},allow_nan=False,separators=(",",":"),default=list).encode()
        if len(raw)>1048576:raise ValueError("ATOM RPC request capacity")
        try:
            buf=memoryview(struct.pack("<I",len(raw))+raw)
            while buf:
                if not select.select([],[infd],[],remaining(deadline))[1]:raise TimeoutError("ATOM RPC write deadline")
                buf=buf[os.write(infd,buf):]
            n,=struct.unpack("<I",receive(4))
            if n>1048576:raise ValueError("ATOM RPC response capacity")
            answer=json.loads(receive(n))
            if answer.get("ok") is not True:raise ValueError(answer.get("error","ATOM RPC failure"))
            return answer["result"]
        except BaseException:
            self.close();raise

def handle(sock,uid,allowed,worker):
    peer(sock,uid);magic,digest,deadline,n=HEADER.unpack(recv_exact(sock,HEADER.size,time.monotonic_ns()+3_000_000_000))
    if magic!=MAGIC or digest not in allowed or n>MAX_FRAME or not time.monotonic_ns()<deadline<=(1<<63)-1:raise PermissionError("unreviewed ATOM method")
    route=allowed[digest];api=Dobot(route["version"])
    request=api._unframe(route["request"],recv_exact(sock,n,deadline))
    result=worker.call(route["native"]["method"],request,deadline)
    data=b"\0"+api.encode(route["response"],result)
    sock.settimeout(remaining(deadline));sock.sendall(HEADER.pack(MAGIC,digest,deadline,len(data))+data)
def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument("--listen-fd",type=int,required=True);parser.add_argument("--config",required=True)
    args=parser.parse_args();cfg=json.loads(Path(args.config).read_bytes());routes=catalog(HERE/"routes.json");allowed={}
    for key,digest in cfg["routes"].items():
        r=routes[key]
        if r.get("transport")!="atom-sdk" or digest!=r["sha256"]:raise ValueError(key)
        allowed[bytes.fromhex(digest)]=r
    ports=[int(cfg.get(k,port)) for k,port in (("algs_port",51234),("gcontrol_port",51235),("udp_port",51236))]
    if any(not 0<p<=65535 for p in ports):raise ValueError("invalid ATOM port")
    worker=Worker([cfg["worker"],str(ipaddress.ip_address(cfg["address"])),*map(str,ports)])
    with socket.socket(fileno=args.listen_fd) as server:
        if server.family!=socket.AF_UNIX:raise ValueError("expected an inherited Unix socket")
        try:
            while True:
                with server.accept()[0] as sock:
                    try:handle(sock,int(cfg["peer_uid"]),allowed,worker)
                    except (ValueError,KeyError,OSError,EOFError):continue
        finally:worker.close()
if __name__=="__main__":main()

