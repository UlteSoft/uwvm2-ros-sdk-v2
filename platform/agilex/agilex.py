"""Typed AgileX chassis records. Values are mappings, sequences, strings and numeric scalars."""
import argparse
import json
import struct
import sys
from pathlib import Path

FORMATS = dict(bool="?",char="B",byte="B",int8="b",uint8="B",int16="h",uint16="H",
               int32="i",uint32="I",int64="q",uint64="Q",float32="f",float64="d")
MAX_FRAME = 32 << 20
PAGE_HEADER = struct.Struct("<4sB3xQII")


class AgileX:
    def __init__(self, version=None, catalog=None):
        path = Path(catalog) if catalog else Path(__file__).with_name("catalog.json")
        data = json.loads(path.read_text())
        self._routes_path = path.with_name("routes.json")
        self._routes = None
        self.version = data["default"] if version is None else version
        self.release = data["releases"][self.version]
        self.records = self.release["records"]
        self.services = self.release["services"]
        self.endpoints = self.release["endpoints"]

    def encode(self, name, value, *, big_endian=False, packed=False):
        return self._convert(name, value, None, big_endian, packed)

    def decode(self, name, data, *, packed=False, rmw_buffer=False):
        return self._convert(name, None, data, False, packed, rmw_buffer)

    def exchange(self, route, request, submit, *, token, packet_bytes, frame_bytes=0):
        """Transact on an already reviewed attachment. submit exchanges one payload on that handle."""
        if self._routes is None:
            self._routes=json.loads(self._routes_path.read_text())
        endpoint=self._routes[route]
        if (endpoint["version"]!=self.version or not 0<token<1<<64 or not 0<=frame_bytes<=MAX_FRAME
                or not 0<packet_bytes<=65536 or (frame_bytes and packet_bytes<=24)):
            raise ValueError("invalid release or attachment limits")
        req,res=endpoint["request"],endpoint["response"]
        if req is None and request is not None:
            raise ValueError("this endpoint accepts an empty request")
        source=self._request_frame(endpoint,request) if req else b""
        if frame_bytes and len(source)>frame_bytes:raise ValueError("request exceeds deployment reservation")
        if endpoint["motion"] or not frame_bytes:
            if len(source)>packet_bytes:raise ValueError("request exceeds the single-packet limit")
            raw=submit(source)
            if len(raw)>packet_bytes:raise ValueError("response exceeds the single-packet limit")
            if res:return self._response_value(endpoint,raw)
            if raw:raise ValueError("unexpected acknowledgement payload")
            return None
        head=PAGE_HEADER
        def part(op,offset,total,chunk=b""):
            answer=submit(head.pack(b"AGP\1",op,token,offset,total)+chunk)
            if len(answer)<head.size or len(answer)>packet_bytes:raise ValueError("invalid attachment response")
            magic,action,ident,at,n=head.unpack_from(answer)
            if magic!=b"AGP\1" or answer[5:8]!=bytes(3) or ident!=token or n>frame_bytes or at>n:
                raise ValueError("mismatched fragment response")
            return action,at,n,answer[head.size:]
        for offset in range(0,len(source),packet_bytes-head.size):
            chunk=source[offset:offset+packet_bytes-head.size]
            if part(1,offset,len(source),chunk)!=(4,offset+len(chunk),len(source),b""):
                raise ValueError("unexpected staging acknowledgement")
        action,at,total,body=part(2,0,len(source))
        if action!=5 or at or len(body)>total or (total and not body):raise ValueError("invalid first response fragment")
        output=bytearray(body)
        while len(output)<total:
            action,at,n,body=part(3,len(output),total)
            if action!=5 or at!=len(output) or n!=total or not body or len(body)>total-at:
                raise ValueError("invalid response continuation")
            output.extend(body)
        if res:return self._response_value(endpoint,output)
        if output:raise ValueError("unexpected response body")
        return None

    def _request_frame(self, endpoint, value):
        return b"\0"+self.encode(endpoint["request"],value)

    def _response_value(self, endpoint, data):
        return self._unframe(endpoint["response"],data)

    def _unframe(self, name, packet):
        if not packet or packet[0]:
            raise ValueError("invalid AgileX message wrapper")
        return self.decode(name,packet[1:])

    def _convert(self, name, value, data, big, packed, rmw_buffer=False):
        ros1 = self.release["ros"] == 1
        if ros1 and (big or rmw_buffer):
            raise ValueError("ROS 1 uses a compact little-endian message body")
        packed = packed or ros1
        reading = data is not None
        legacy_padding = False
        if reading:
            if len(data)>MAX_FRAME:
                raise ValueError("frame exceeds the VM limit")
            buf = memoryview(data).cast("B")
            if not packed:
                if len(buf)<4 or buf[0] or buf[1]>1 or buf[2] or buf[3]>3 or buf[3]>len(buf)-4:
                    raise ValueError("invalid CDR1 header")
                big = not buf[1]
                legacy_padding = buf[3]==0
                buf = buf[4:len(buf)-buf[3]]
        else:
            buf = bytearray()
        pos = 0
        estimate = 0
        byte_order = ">" if big and not packed else "<"

        def transfer(n, alignment, raw=None):
            nonlocal pos, estimate
            if rmw_buffer:
                estimate+=(-estimate)%alignment+n
            pad = (-pos) % alignment if not packed else 0
            start, end = pos+pad, pos+pad+n
            if n<0 or end>MAX_FRAME or (reading and end>len(buf)):
                raise ValueError("truncated or excessive field")
            pos = end
            if reading:
                return buf[start:end]
            buf.extend(bytes(pad))
            buf.extend(raw)

        def scalar(kind, item, string_bound=None):
            if kind == "string":
                if reading:
                    length = scalar("uint32", None)
                    if string_bound is not None and length > string_bound + int(not ros1):
                        raise ValueError("ROS string exceeds declared bound")
                    b = transfer(length, 1)
                    if ros1:
                        return bytes(b).decode("utf-8","surrogateescape")
                    if not length or b[-1]!=0:
                        raise ValueError("unterminated ROS string")
                    return bytes(b[:-1]).decode("utf-8", "surrogateescape")
                raw = item.encode("utf-8","surrogateescape") + (b"" if ros1 else b"\0")
                if string_bound is not None and len(raw) > string_bound + int(not ros1):
                    raise ValueError("ROS string exceeds declared bound")
                scalar("uint32", len(raw))
                transfer(len(raw),1,raw)
            elif kind in FORMATS:
                fmt = byte_order+FORMATS[kind]
                width = struct.calcsize(fmt)
                if reading:
                    b = transfer(width,width)
                    if kind=="bool" and b[0]>1:
                        raise ValueError("invalid ROS boolean")
                    return struct.unpack(fmt,b)[0]
                if kind=="bool" and type(item) is not bool:
                    raise ValueError("expected boolean")
                transfer(width,width,struct.pack(fmt,item))
            else:
                return record(kind,item)

        def record(key, obj):
            nonlocal estimate
            fields = self.records[key]["fields"]
            if not reading and (not isinstance(obj,dict) or set(obj)!={f[0] for f in fields}):
                raise ValueError(f"field mismatch for {key}")
            result = {}
            if not fields and not ros1:
                scalar("uint8",0)
            for field,kind,count,bound in fields:
                if ros1 and kind=="byte":kind="int8"
                item = None if reading else obj[field]
                if not count:
                    result[field] = scalar(kind,item,bound)
                    continue
                if count<0:
                    maximum = -1-count if count < -1 else None
                    if reading:
                        count = scalar("uint32",None)
                    else:
                        count = len(item)
                        scalar("uint32",count)
                    if maximum is not None and count > maximum:
                        raise ValueError("sequence exceeds its declared bound")
                empty_sequence=getattr(self,"_empty_sequence",None)
                if ros1 and empty_sequence and kind in self.records:
                    empty=empty_sequence(kind,count)
                    if empty is not None and reading:
                        result[field]=empty
                        continue
                    if empty is not None and type(empty)==type(item) and getattr(item,"kind",None)==kind and len(item)==count:
                        continue
                if (reading and count>len(buf)-pos) or (not reading and len(item)!=count):
                    raise ValueError("invalid array length")
                if rmw_buffer and not count and kind in FORMATS:
                    estimate+=(-estimate)%struct.calcsize("="+FORMATS[kind])
                if kind in ("byte","uint8","char"):
                    if reading:
                        result[field] = bytes(transfer(count,1))
                    else:
                        transfer(count,1,bytes(item))
                elif reading:
                    result[field] = [scalar(kind,None,bound) for _ in range(count)]
                else:
                    for v in item:
                        scalar(kind,v,bound)
            return result

        result = record(name,value)
        if reading:
            reported=rmw_buffer and len(buf) in {estimate,estimate+(-estimate)%4}
            if pos!=len(buf) and not (legacy_padding and (reported or (len(buf)-pos==(-pos)%4 and not any(buf[pos:])))):
                raise ValueError("trailing record data")
            return result
        prefix = b"" if packed else bytes((0,int(not big),0,0))
        if len(prefix)+len(buf)>MAX_FRAME:
            raise ValueError("frame exceeds the VM limit")
        return prefix+buf


def main():
    p = argparse.ArgumentParser(description="AgileX chassis interface inspector and CDR codec")
    p.add_argument("--version",default=None,help="select a pinned AgileX product release")
    p.add_argument("operation",choices=["version","list","endpoints","schema","encode","decode"])
    p.add_argument("name",nargs="?")
    p.add_argument("--big-endian",action="store_true")
    args = p.parse_args()
    try:
        api = AgileX(args.version)
        if args.operation=="version":
            print(api.version)
        elif args.operation=="list":
            print("\n".join(sorted(set(api.records)|set(api.services))))
        elif args.operation=="endpoints":
            print(json.dumps(api.endpoints,ensure_ascii=False,indent=2))
        elif args.operation=="schema":
            print(json.dumps(api.services[args.name] if args.name in api.services else api.records[args.name],indent=2))
        elif args.operation=="encode":
            sys.stdout.buffer.write(api.encode(args.name,json.load(sys.stdin),big_endian=args.big_endian))
        else:
            print(json.dumps(api.decode(args.name,sys.stdin.buffer.read(MAX_FRAME+1)),default=list))
    except (KeyError,ValueError,TypeError,struct.error) as exc:
        p.exit(2,f"AgileX: {exc}\n")


if __name__ == "__main__":
    main()
