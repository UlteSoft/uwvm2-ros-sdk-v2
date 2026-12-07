"""Versioned Protobuf records. Packed and native wire representations are identical for Kortex."""
import base64
from functools import lru_cache
from pathlib import Path
from kinova import HERE, MAX_FRAME, catalog

def supports(version,name):
    return version.startswith("kortex@") and name.startswith("kortex/proto/")

@lru_cache(maxsize=11)
def pool_for(version):
    from google.protobuf import descriptor_pb2,descriptor_pool
    data=catalog(HERE/"native_api.json")[version.split("@",1)[1]]
    pool=descriptor_pool.DescriptorPool()
    pending={name:descriptor_pb2.FileDescriptorProto.FromString(base64.b64decode(blob)) for name,blob in data["descriptors"].items()}
    while pending:
        ready=[f for f in pending.values() if all(d not in pending for d in f.dependency)]
        if not ready:raise ValueError("circular Kortex descriptor imports")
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
    if not isinstance(values,dict):raise ValueError("a Kortex record needs a field mapping")
    selected=set()
    for key,value in values.items():
        f=message.DESCRIPTOR.fields_by_name.get(key)
        if f is None:raise ValueError("unknown Kortex field "+key)
        if f.containing_oneof:
            group=f.containing_oneof.name
            if group in selected:raise ValueError("multiple members of "+group)
            selected.add(group)
        if f.label==3:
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
        if f.label==3:out[f.name]=[values(x) if f.type==11 else x for x in v]
        else:out[f.name]=values(v) if f.type==11 else v
    return out
def convert(version,name,value,data,big,packed,rmw_buffer):
    if big or rmw_buffer:raise ValueError("Kortex uses its native protobuf wire format")
    cls=message_class(version,name[len("kortex/proto/"):])
    if data is not None or isinstance(value,(bytes,bytearray,memoryview)):
        raw=bytes(data if data is not None else value)
        if len(raw)>MAX_FRAME:raise ValueError("Kortex frame too large")
        obj=cls.FromString(raw)
        return values(obj) if data is not None else raw
    obj=cls();assign(obj,value);size=obj.ByteSize()
    if size>MAX_FRAME:raise ValueError("Kortex frame too large")
    return obj.SerializeToString(deterministic=True)
