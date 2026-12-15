"""Robot-side peer for a single reviewed native EthCommand or robot-server operation."""
from datetime import datetime
import importlib
import hashlib
import hmac
import json
import math
import re
import socket
import ssl
import struct
import time
from xml.etree import ElementTree as ET
from deep_robotics import HERE,DeepRobotics,catalog

ETH=struct.Struct("<III")
MONITOR=struct.Struct("<4sHHBBB5s")
SYNC=b"\xeb\x91\xeb\x90"
SDK_SYNC=b"\xeb\x90\xeb\x90"
MAX_ASDU=65535

def seconds_left(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    left=(deadline-time.monotonic_ns())/1e9
    if left<=0:raise TimeoutError("robot reply expired")
    return left

def pairs(pairs_):
    values={}
    for key,value in pairs_:
        if key in values:raise ValueError("duplicate Items field")
        values[key]=value
    return values

def finite(x):
    raise ValueError("non-finite JSON number")

def checked(value,depth=0):
    if depth>24:raise ValueError("Items nesting limit")
    if isinstance(value,dict):
        for key,v in value.items():
            if not isinstance(key,str) or not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.-]{0,95}",key):raise ValueError("invalid Items field name")
            checked(v,depth+1)
    elif isinstance(value,list):
        for v in value:checked(v,depth+1)
    elif isinstance(value,float) and not math.isfinite(value):raise ValueError("non-finite Items value")
    return value

def parse_items(text,allow_array=False):
    if len(text.encode("utf8"))>MAX_ASDU:raise ValueError("Items exceeds native frame size")
    obj=json.loads(text,object_pairs_hook=pairs,parse_constant=finite)
    if not (isinstance(obj,dict) or allow_array and isinstance(obj,list) and all(isinstance(v,dict) for v in obj)):
        raise ValueError("invalid native Items container")
    return checked(obj)

def xml_fields(parent,values):
    for name,value in values.items():
        for item in value if isinstance(value,list) else (value,):
            child=ET.SubElement(parent,name)
            if isinstance(item,dict):xml_fields(child,item)
            elif item is None:child.text=""
            elif isinstance(item,bool):child.text="true" if item else "false"
            else:child.text=str(item)

def xml_items(element,depth=0):
    if depth>24 or element.attrib:raise ValueError("invalid XML Items")
    if not len(element):return element.text or ""
    result={}
    for child in element:
        val=xml_items(child,depth+1)
        if child.tag in result:
            if not isinstance(result[child.tag],list):result[child.tag]=[result[child.tag]]
            result[child.tag].append(val)
        else:result[child.tag]=val
    return result

def body_for(op,items,fmt):
    stamp=datetime.now().astimezone()
    when=stamp.strftime("%Y-%m-%d %H:%M:%S")
    if op["dialect"]=="fragment-v1":when+=f".{stamp.microsecond//1000:03d}"
    content=dict(Type=op["type_code"],Command=op["command"],Time=when,Items=checked(items))
    if fmt:return json.dumps({"PatrolDevice":content},ensure_ascii=False,separators=(",",":"),allow_nan=False).encode()
    document=ET.Element("PatrolDevice");xml_fields(document,content)
    return ET.tostring(document,encoding="utf-8",xml_declaration=True)

def decode_body(data,op,fmt):
    if fmt:
        root=json.loads(data,object_pairs_hook=pairs,parse_constant=finite)
        if not isinstance(root,dict) or set(root)!={"PatrolDevice"}:raise ValueError("wrong response root")
        obj=root["PatrolDevice"]
    else:
        if b"<!" in data:raise ValueError("invalid native XML declaration")
        root=ET.fromstring(data)
        if root.tag!="PatrolDevice" or root.attrib:raise ValueError("wrong XML response root")
        headers=[e for e in root if e.tag!="Items"]
        if len({e.tag for e in headers})!=len(headers):raise ValueError("duplicate response header")
        obj={e.tag:e.text for e in headers}
        items=[xml_items(e) if len(e) else {} for e in root.iterfind("Items")]
        if not items:raise ValueError("missing response Items")
        obj["Items"]=items[0] if len(items)==1 else items
    if not isinstance(obj,dict):raise ValueError("invalid response object")
    for field,key in (("Type","type_code"),("Command","command")):
        v=obj[field]
        if not ((type(v) is int and v==op[key]) or (not fmt and isinstance(v,str) and v==str(op[key]))):raise ValueError("wrong native operation in reply")
    items=obj["Items"]
    if not (isinstance(items,dict) or isinstance(items,list) and all(isinstance(v,dict) for v in items)):raise ValueError("invalid response Items")
    return checked(items)

def frames(data,op,seq,fmt):
    if not 0<len(data)<=MAX_ASDU:raise ValueError("monitor body length exceeds protocol")
    fragmented=op["dialect"]=="fragment-v1";size=1000 if fragmented else MAX_ASDU
    sync=SDK_SYNC if op["dialect"]=="sdk-xml" else SYNC
    for part,start in enumerate(range(0,len(data),size)):
        body=data[start:start+size]
        yield MONITOR.pack(sync,len(body),seq,fmt,part,int(fragmented),bytes(5))+body

class NativeEndpoint:
    """The site supplies a connected channel and the interlock for the exact reviewed route."""
    def __init__(self,key,channels=None):
        self.route=catalog(HERE/"routes.json")[key];self.op=self.route["native"];self.api=DeepRobotics(self.route["version"])
        if channels is None:channels=importlib.import_module("uwros_deep_robotics_transport").CHANNELS
        factory=channels.get((key,self.route["sha256"]))
        if factory is None:raise PermissionError("no reviewed native robot channel")
        self.channel=factory();self.seq=0;self.pending=bytearray();self.watchdog=self.channel.watchdog if self.route["requires_interlock"] else None
        try:
            self.sock=self.channel.socket
            self.datagram=self.sock.getsockopt(socket.SOL_SOCKET,socket.SO_TYPE)==socket.SOCK_DGRAM
            self.sock.getpeername()
            if self.op["protocol"]=="piper" and self.datagram:raise ValueError("Piper requires a connected stream")
            if self.op["protocol"]=="eth" and not self.datagram:raise ValueError("EthCommand needs a connected datagram channel")
            if self.op.get("dialect")=="fragment-v1":
                authenticated=getattr(self.channel,"authenticated_tunnel",False) is True
                if isinstance(self.sock,ssl.SSLSocket):
                    cert=self.sock.getpeercert(binary_form=True)
                    pin=getattr(self.channel,"expected_cert_sha256","")
                    pinned=bool(cert and isinstance(pin,str) and hmac.compare_digest(hashlib.sha256(cert).hexdigest(),pin))
                    authenticated=bool(cert and self.sock.context.verify_mode==ssl.CERT_REQUIRED and (self.sock.context.check_hostname or pinned))
                if not authenticated:raise PermissionError("TLS/DTLS site channel required")
            self.fmt=int(getattr(self.channel,"use_json",self.op.get("dialect") not in ("sdk-xml","x30-xml")))
            if self.fmt not in (0,1) or self.fmt and self.op.get("dialect") in ("sdk-xml","x30-xml"):raise ValueError("unsupported monitor format")
        except BaseException:
            self.channel.close();raise
    def arm_device_watchdog(self,data,deadline):
        seconds_left(deadline)
        value=self.api._unframe(self.route["request"],data)
        return self.watchdog is not None and self.watchdog.arm(self.route,value,deadline)
    def safe_stop(self):
        if self.watchdog is not None:self.watchdog.stop(self.route)
    def close(self):self.channel.close()
    def _get(self,size,deadline):
        data=bytearray()
        while len(data)<size:
            self.sock.settimeout(seconds_left(deadline))
            b=self.sock.recv(size-len(data))
            if not b:raise EOFError("native stream closed")
            data.extend(b)
        return bytes(data)
    def _datagram(self,size,deadline):
        self.sock.settimeout(seconds_left(deadline))
        data=self.sock.recv(size+1)
        if len(data)>size:raise ValueError("oversized native datagram")
        return data
    def _send(self,data,deadline):
        self.sock.settimeout(seconds_left(deadline))
        if self.datagram:
            if self.sock.send(data)!=len(data):raise IOError("partial datagram")
        else:self.sock.sendall(data)
    def _monitor_receive(self,seq,deadline):
        data=bytearray();frag=self.op["dialect"]=="fragment-v1";response_format=None
        for part in range(66 if frag else 1):
            if self.datagram:
                packet=self._datagram(MONITOR.size+(1000 if frag else MAX_ASDU),deadline)
                header,body=packet[:MONITOR.size],packet[MONITOR.size:]
            else:header=self._get(MONITOR.size,deadline);body=None
            if len(header)!=MONITOR.size:raise ValueError("short robot server header")
            sync,n,ident,fmt,idx,version,reserved=MONITOR.unpack(header)
            if seq is None:seq=ident
            if response_format is None:response_format=fmt
            if (sync!=(SDK_SYNC if self.op["dialect"]=="sdk-xml" else SYNC) or ident!=seq or fmt not in (0,1) or fmt!=response_format or
                self.op["dialect"] in ("x30-xml","sdk-xml") and fmt or idx!=part or version!=int(frag) or any(reserved) or
                not 0<n<=(1000 if frag else MAX_ASDU) or len(data)+n>MAX_ASDU):raise ValueError("invalid robot server frame")
            if body is None:body=self._get(n,deadline)
            if len(body)!=n:raise ValueError("truncated native response")
            data.extend(body)
            try:return decode_body(bytes(data),self.op,fmt)
            except (UnicodeDecodeError,json.JSONDecodeError,ET.ParseError):
                if not frag or n<1000:raise
        raise ValueError("unterminated fragmented response")
    def _eth(self,data,deadline):
        op=self.op;role=self.route["role"];typ=self.route["type"]
        if role=="publish":
            request=self.api._unframe(typ,data)
            if op["complex"]:
                body=bytes(request["data"]) if op["opaque"] else self.api.encode(typ,request)
                if len(body)>1024:raise ValueError("EthCommand body exceeds bound")
                word=len(body)
            else:body=b"";word=request["value"]&0xffffffff
            self._send(ETH.pack(op["code"],word,int(op["complex"]))+body,deadline);return b""
        frame=self._datagram(ETH.size+1024,deadline)
        if len(frame)<ETH.size:raise ValueError("truncated EthCommand")
        cmd,word,flags=ETH.unpack_from(frame);body=frame[ETH.size:]
        if cmd!=op["code"] or (flags&255)!=int(op["complex"]):raise ValueError("wrong EthCommand")
        if op["complex"]:
            if len(body)!=word:raise ValueError("EthCommand size mismatch")
            if typ=="deep_robotics_udp/msg/RcsData" and len(body)==72:
                # The vendor example uses 32-bit seconds. Its other published layout uses C long.
                times=struct.unpack_from("<4i",body,24)
                body=body[:24]+struct.pack("<4q",*times)+body[40:]
            obj={"data":list(body)} if op["opaque"] else self.api.decode(typ,body)
        else:
            if body:raise ValueError("unexpected EthCommand body")
            obj={"value":struct.unpack("<i",struct.pack("<I",word))[0]}
        return b"\0"+self.api.encode(typ,obj)
    def _piper(self,data,deadline):
        name=self.op["command"]
        def vector(obj,key,count):
            v=obj.get(key)
            if not isinstance(v,list) or len(v)!=count or any(type(x) not in (float,int) or not math.isfinite(x) for x in v):
                raise ValueError("invalid Piper "+key)
            return v
        if self.route["role"]=="publish":
            record=self.api._unframe(self.route["request"],data)
            obj=parse_items(record["fields_json"])
            if "type" in obj:raise ValueError("Piper command is set by the route")
            if name=="joint":
                values=vector(obj,"target",6)
                limits=((-150,150),(0,180),(-170,0),(-100,100),(-70,70),(-120,120))
                if not all(math.radians(lo)<=x<=math.radians(hi) for x,(lo,hi) in zip(values,limits)):
                    raise ValueError("Piper joint target exceeds published limits")
            elif name in ("link6_offset","pose_offset"):vector(obj,"xyz_m",3)
            elif name=="gripper":
                opening=obj.get("opening_m")
                if type(opening) not in (float,int) or not 0<=opening<=0.08:raise ValueError("Piper gripper range")
            wire=json.dumps({"type":name,**obj},ensure_ascii=False,allow_nan=False,separators=(",",":")).encode()+b"\n"
            if len(wire)>65536:raise ValueError("Piper frame exceeds bound")
            self._send(wire,deadline)
            return b""
        for _ in range(256):
            while b"\n" not in self.pending:
                limit=65536-len(self.pending)
                if limit<=0:raise ValueError("Piper response exceeds bound")
                self.sock.settimeout(seconds_left(deadline))
                part=self.sock.recv(min(8192,limit))
                if not part:raise EOFError("Piper channel closed")
                self.pending.extend(part)
            line,_,suffix=self.pending.partition(b"\n");self.pending=bytearray(suffix)
            obj=parse_items(line.decode("utf-8"))
            if obj.pop("type",None)==name:
                return b"\0"+self.api.encode(self.route["response"],{"fields_json":json.dumps(obj,ensure_ascii=False,allow_nan=False,separators=(",",":"))})
        raise ValueError("too many unrelated Piper events")
    def transact(self,data,deadline):
        seconds_left(deadline)
        if self.op["protocol"]=="eth":return self._eth(data,deadline)
        if self.op["protocol"]=="piper":return self._piper(data,deadline)
        seq=None
        if self.route["role"]!="read":
            value=self.api._unframe(self.route["request"],data);items=parse_items(value["items_json"],allow_array=True);seq=self.seq;self.seq=(seq+1)&0xffff
            for frame in frames(body_for(self.op,items,self.fmt),self.op,seq,self.fmt):self._send(frame,deadline)
        items=self._monitor_receive(seq,deadline)
        return b"\0"+self.api.encode(self.route["response"],{"items_json":json.dumps(items,ensure_ascii=False,separators=(",",":"),allow_nan=False)})

