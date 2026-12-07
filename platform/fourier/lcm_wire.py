"""Fourier's big-endian LCM messages and fixed-opcode FSA datagrams."""
import math
import struct

MAX_FRAME=32*1024*1024

def convert(record, value, data, packed):
    fmt=record["packet"]; family=fmt["family"]; reading=data is not None
    prefix=fmt["id"].to_bytes(1 if family==0 else 8,"big")
    endian="<" if packed else ">"
    if reading:
        view=memoryview(data).cast("B")
        if len(view)>MAX_FRAME:raise ValueError("Fourier frame exceeds VM capacity")
        if not packed:
            if view[:len(prefix)]!=prefix:raise ValueError("wrong Fourier type or opcode")
            view=view[len(prefix):]
        if family:
            if len(view)<12:raise ValueError("truncated LCM header")
            count=struct.unpack_from(endian+"i",view,8)[0]
    else:
        if set(value)!={f[0] for f in record['fields']}:raise ValueError("unexpected Fourier fields")
        if family:count=value["motorNum"]
    if family and (not isinstance(count,int) or count<0 or count>(MAX_FRAME-21)//(8*(2 if family==1 else 5))):raise ValueError("invalid LCM motor count")
    forms=[]
    for i,(name,kind,n,_) in enumerate(record["fields"]):
        letter=fmt['format'][i] if not family else {"int64":"q","int32":"i","int8":"b","float64":"d"}[kind]
        forms.append((name,struct.Struct(endian+(str(count if n<0 else n) if n else "")+letter),n,letter))
    total=sum(f.size for _,f,_,_ in forms)
    if total+len(prefix)>MAX_FRAME or reading and len(view)!=total:raise ValueError("wrong Fourier packet size")
    result={} if reading else bytearray(total);offset=0
    for name,form,n,letter in forms:
        if reading:
            vals=form.unpack_from(view,offset);result[name]=list(vals) if n else vals[0]
        else:
            vals=value[name] if n else (value[name],)
            try:form.pack_into(result,offset,*vals)
            except (struct.error,TypeError,OverflowError) as exc:raise ValueError("invalid "+name) from exc
        if fmt['command'] and letter in ('d','f') and not all(math.isfinite(x) for x in vals):raise ValueError("non-finite Fourier command")
        offset+=form.size
    return result if reading else (b"" if packed else prefix)+bytes(result)
