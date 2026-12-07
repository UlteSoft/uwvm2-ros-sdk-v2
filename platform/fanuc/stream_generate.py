"""Compile the vendor's packed structures into fixed conversion plans for the VM and host SDK."""
import json,struct
from pathlib import Path
WIDTH={'uint8':1,'uint16':2,'int32':4,'uint32':4,'float32':4,'float64':8}
def generate(here,scene,releases,fnv):
    path=here/'stream_layouts.json';source=json.loads(path.read_bytes());runs=[];layouts={};rows=[]
    for profile,packets in sorted(source.items()):
        records=releases[profile]['records']
        def fields(name):
            for _,kind,count,_ in records[name]['fields']:
                if kind in WIDTH:yield (WIDTH[kind],count or 1,kind.startswith('float'))
                else:
                    for _ in range(count or 1):yield from fields(kind)
        for name,item in packets.items():
            merged=[]
            for w,n,f in fields(name):
                if merged and (w,f)==(merged[-1][0],merged[-1][2]):merged[-1][1]+=n
                else:merged.append([w,n,f])
            layout=tuple(map(tuple,merged));size=sum(w*n for w,n,_ in merged);item.update(size=size,fields=merged)
            if layout not in layouts:layouts[layout]=len(runs);runs.extend(merged)
            codes=item['opcodes'];rows.append((fnv(profile),fnv(name),size,layouts[layout],len(merged),codes[0],codes[-1],name.endswith('/CommandPacket')))
    def cpp(v):return str(v).lower() if isinstance(v,bool) else str(v)+'u'
    def arr(rows):return ',\n'.join('{'+','.join(map(cpp,r))+'}' for r in rows)
    (scene/'platform_fanuc_stream.inc').write_text('inline constexpr field_run stream_runs[]{\n'+arr(runs)+'\n};\ninline constexpr packet_layout stream_packets[]{\n'+arr(sorted(rows))+'\n};\n');path.write_text(json.dumps(source,separators=(',',':'),sort_keys=True)+'\n')
