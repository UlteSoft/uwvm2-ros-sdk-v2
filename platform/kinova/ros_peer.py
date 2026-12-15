"""Socket-activated robot-side ROS endpoint for the WrosDeployer Kinova driver."""
import argparse
import hashlib
import socket
import struct
import time
from kinova import HERE,MAX_FRAME,catalog
from ros_backend import RosEndpoint

NO_DEADLINE_NS=(1<<63)-1
HEADER=struct.Struct("<8s32sIIQQ")
MAGIC=b"KVROS01\0"


def serve(connection,key,peer_uid,limit):
    if connection.family!=socket.AF_UNIX or not 0<limit<=MAX_FRAME:
        raise ValueError("invalid local Kinova endpoint")
    _,uid,_=struct.unpack("3i",connection.getsockopt(socket.SOL_SOCKET,socket.SO_PEERCRED,12))
    if uid!=peer_uid:raise PermissionError("unexpected WrosDeployer UID")
    route=catalog(HERE/"routes.json")[key]
    digest=bytes.fromhex(route["sha256"])
    if route["transport"] in ("ros1", "ros2"):
        backend = RosEndpoint(key)
    elif route["transport"]=="kinova_classic":
        from classic import Endpoint
        backend = Endpoint(key)
    elif route["transport"]=="ros2_control":
        from control import Endpoint
        backend = Endpoint(key)
    else:
        from native import Endpoint
        backend = Endpoint(key)
    armed=None
    last=0
    def receive(n,deadline):
        out=bytearray()
        while len(out)<n:
            wait=(deadline-time.monotonic_ns())/1e9 if deadline and deadline!=NO_DEADLINE_NS else None
            if wait is not None and wait<=0:raise TimeoutError("Kinova receiver deadline")
            connection.settimeout(wait)
            chunk=connection.recv(n-len(out))
            if not chunk:raise EOFError
            out.extend(chunk)
        return bytes(out)
    try:
        while True:
            head=receive(HEADER.size,armed[1] if armed else None)
            magic,expected,op,size,deadline,seq=HEADER.unpack(head)
            now=time.monotonic_ns()
            if magic!=MAGIC or expected!=digest or size>limit or seq<=last or not now<deadline<=NO_DEADLINE_NS:
                raise ValueError("rejected Kinova transport header")
            # An observation may wait indefinitely. Never arm a device indefinitely.
            if deadline==NO_DEADLINE_NS and (route["motion"] or route["requires_interlock"]):
                raise PermissionError("device interlock requires a finite command deadline")
            last=seq
            body=receive(size,deadline)
            if op==2 and route["motion"]:
                armed=(hashlib.sha256(body).digest(),deadline,seq)
                if not backend.arm_device_watchdog(body,deadline):raise PermissionError("device interlock refused command")
                result=b""
            elif op==3 and route["motion"] and not body:
                backend.safe_stop();armed=None;result=b""
            elif op==1:
                if route["motion"] and (not armed or armed!=(hashlib.sha256(body).digest(),deadline,seq-1)):
                    raise PermissionError("missing matching device interlock")
                if route["requires_interlock"] and not route["motion"]:
                    armed=(hashlib.sha256(body).digest(),deadline,seq)
                    if not backend.arm_device_watchdog(body,deadline):raise PermissionError("device interlock refused operation")
                result=backend.transact(body,deadline)
            else:raise ValueError("invalid Kinova operation")
            remaining=(deadline-time.monotonic_ns())/1e9
            if remaining<=0 or len(result)>limit:raise TimeoutError("Kinova response deadline or capacity")
            connection.settimeout(None if deadline==NO_DEADLINE_NS else remaining)
            connection.sendall(HEADER.pack(MAGIC,digest,op|0x80000000,len(result),deadline,seq)+result)
    except EOFError:
        return
    finally:
        try:
            if armed:backend.safe_stop()
        finally:backend.close()


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--route",required=True)
    p.add_argument("--peer-uid",type=int,required=True)
    p.add_argument("--frame-bytes",type=int,default=MAX_FRAME)
    f=p.add_mutually_exclusive_group(required=True)
    f.add_argument("--listen-fd",type=int)
    f.add_argument("--connected-fd",type=int)
    args=p.parse_args()
    with socket.socket(fileno=args.listen_fd if args.listen_fd is not None else args.connected_fd) as sock:
        if args.listen_fd is None:serve(sock,args.route,args.peer_uid,args.frame_bytes)
        else:
            with sock.accept()[0] as connection:serve(connection,args.route,args.peer_uid,args.frame_bytes)


if __name__=="__main__":main()
