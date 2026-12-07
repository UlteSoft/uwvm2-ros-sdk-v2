"""Versioned Protobuf records. Packed and native wire representations are identical for KUKA."""
import base64
from functools import lru_cache
from pathlib import Path
from kuka import HERE, MAX_FRAME, catalog

def supports(version,name):
    return version in catalog(HERE/"native_api.json") and (name.startswith("kuka/proto/") or name.startswith("kuka/fri_wire/"))

@lru_cache(maxsize=11)
def pool_for(version):
    from google.protobuf import descriptor_pb2,descriptor_pool
    data=catalog(HERE/"native_api.json")[version]
    pool=descriptor_pool.DescriptorPool()
    pending={name:descriptor_pb2.FileDescriptorProto.FromString(base64.b64decode(blob)) for name,blob in data["descriptors"].items()}
    while pending:
        ready=[f for f in pending.values() if all(d not in pending for d in f.dependency)]
        if not ready:raise ValueError("circular KUKA descriptor imports")
        for desc in ready:
            pool.AddSerializedFile(desc.SerializeToString());del pending[desc.name]
    return pool
@lru_cache(maxsize=8192)
def message_class(version,full_name):
    from google.protobuf import message_factory
    desc=pool_for(version).FindMessageTypeByName(full_name)
    if hasattr(message_factory,"GetMessageClass"):return message_factory.GetMessageClass(desc)
    return message_factory.MessageFactory(pool_for(version)).GetPrototype(desc)
def assign(message,values):
    if not isinstance(values,dict):raise ValueError("a KUKA record needs a field mapping")
    selected=set()
    for key,value in values.items():
        f=message.DESCRIPTOR.fields_by_name.get(key)
        if f is None:raise ValueError("unknown KUKA field "+key)
        if f.containing_oneof:
            group=f.containing_oneof.name
            if group in selected:raise ValueError("multiple members of "+group)
            selected.add(group)
        if (f.is_repeated if hasattr(f,'is_repeated') else f.label==3):
            target=getattr(message,key)
            if f.type==11:
                for item in value:assign(target.add(),item)
            else:target.extend(value)
        elif f.type==11:
            target=getattr(message,key);target.SetInParent();assign(target,value)
        else:setattr(message,key,bytes(value) if f.type==12 else value)
def values(message):
    out={}
    for f,v in message.ListFields():
        if (f.is_repeated if hasattr(f,'is_repeated') else f.label==3):out[f.name]=[values(x) if f.type==11 else x for x in v]
        else:out[f.name]=values(v) if f.type==11 else v
    return out
def check_native_fields(version,msg):
    if not msg.IsInitialized():raise ValueError("missing required FRI field")
    spec=catalog(HERE/"native_api.json")[version]["messages"][msg.DESCRIPTOR.full_name]
    limits={f[0]:f[5] for f in spec if f[5]}
    for field,value in msg.ListFields():
        repeated=field.is_repeated if hasattr(field,"is_repeated") else field.label==3
        limit=limits.get(field.name)
        if limit:
            count=len(value) if repeated else len(value.encode("utf-8")) if isinstance(value,str) else 0
            if count>limit:raise ValueError("field exceeds native FRI allocation: "+field.name)
        if field.type==11:
            for child in (value if repeated else [value]):check_native_fields(version,child)
def proto(version,name,value,data,big,packed,rmw_buffer):
    if big or rmw_buffer:raise ValueError("KUKA uses its native protobuf wire format")
    cls=message_class(version,name[len("kuka/proto/"):])
    if data is not None or isinstance(value,(bytes,bytearray,memoryview)):
        raw=bytes(data if data is not None else value)
        if len(raw)>MAX_FRAME:raise ValueError("KUKA frame too large")
        obj=cls.FromString(raw)
        check_native_fields(version,obj)
        return values(obj) if data is not None else raw
    obj=cls();assign(obj,value);check_native_fields(version,obj);size=obj.ByteSize()
    if size>MAX_FRAME:raise ValueError("KUKA frame too large")
    return obj.SerializeToString(deterministic=True)

def convert(version,name,value,data,big,packed,rmw_buffer):
    import struct,zlib
    if name.startswith("kuka/proto/"):return proto(version,name,value,data,big,packed,rmw_buffer)
    if big or rmw_buffer:raise ValueError("FRI uses its native datagram format")
    wire=catalog(HERE/"native_api.json")[version]["wire"][name]
    typ="kuka/proto/"+wire["message"]
    if data is not None or isinstance(value,(bytes,bytearray,memoryview)):
        raw=bytes(data if data is not None else value)
        if len(raw)>wire["limit"]:raise ValueError("oversized FRI datagram")
        body=raw
        if wire["crc32"]:
            if len(raw)<8 or struct.unpack_from("<I",raw)[0]!=len(raw)-8:raise ValueError("incorrect FRI message length")
            body=raw[4:-4]
            if zlib.crc32(body)!=struct.unpack_from("<I",raw,len(raw)-4)[0]:raise ValueError("incorrect FRI checksum")
        parsed=proto(version,typ,None,body,False,True,False)
        if parsed["header"]["messageIdentifier"]!=wire["identifier"]:raise ValueError("incorrect FRI message identifier")
        return parsed if data is not None else raw
    if value["header"]["messageIdentifier"]!=wire["identifier"]:raise ValueError("incorrect FRI message identifier")
    body=proto(version,typ,value,None,False,True,False)
    raw=struct.pack("<I",len(body))+body+struct.pack("<I",zlib.crc32(body)) if wire["crc32"] else body
    if len(raw)>wire["limit"]:raise ValueError("oversized FRI datagram")
    return raw
