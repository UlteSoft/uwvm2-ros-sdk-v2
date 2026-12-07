"""Unpack the standard WACC status suffix and preserve the firmware's raw microsecond clock."""
import struct
P0=struct.Struct("<fffh4B4I")
P1=struct.Struct("<fffh4BIIQI")
FIELDS=("ax","ay","az","a0","d0","d1","d2","d3","single_tap_count","state","timestamp","debug")
def unpack_status(protocol,payload,*,prefix_bytes=0):
    if protocol not in ("p0","p1","p2","p3"):raise ValueError("unknown WACC protocol")
    data=memoryview(payload).cast("B");layout=P0 if protocol=="p0" else P1
    if type(prefix_bytes) is not int or prefix_bytes<0 or len(data)-prefix_bytes!=layout.size:raise ValueError("WACC status length differs from the selected firmware protocol")
    return dict(zip(FIELDS,layout.unpack_from(data,prefix_bytes)))
