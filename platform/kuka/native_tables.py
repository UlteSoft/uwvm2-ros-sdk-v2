"""Emit bounded native wire layouts and lookup indexes into the VM's sealed KUKA module."""
def emit_native(scene,rows,native,fnv):
    fields=[];defs=[];ids=[];modes=[];slices={}
    for profile,data in sorted(native.items()):
        names=sorted(data['messages']);index={n:len(defs)+i for i,n in enumerate(names)}
        for n in names:
            msg=sorted(data['messages'][n],key=lambda f:f[1])
            layout=tuple((f[1],index[f[4]] if f[2]==11 else 0,f[2],f[3],f[5],f[6]) for f in msg)
            assert len(layout)<64 and all(f[-1]<32 for f in layout)
            if layout not in slices:slices[layout]=len(fields);fields.extend(layout)
            defs.append((slices[layout],len(layout)))
            ids.append((fnv(profile),fnv('kuka/proto/'+n),index[n]))
        for n,w in data['wire'].items():modes.append((fnv(profile),fnv(n),1 if w['crc32'] else 0,index[w['message']],w['limit'],w['identifier']))
    for profile,row in rows.items():
        for e in row['endpoints']:
            v=e.get('native',{})
            if v.get('protocol')=='rsi':
                kind=2+['standard','gpio','external'].index(v['layout'])*2+(v['symbol']=='Command')
                modes.append((fnv(profile),fnv(e['type']),kind,0,1023,0))
    def table(t,n,items):
        return 'inline constexpr '+t+' '+n+'[]={\n'+''.join('{'+','.join(str(x)+'u' for x in row)+'},\n' for row in items)+'};\n'
    (scene/'platform_kuka_native.inc').write_text(table('field','members',fields)+table('definition','definitions',defs)+table('entry','messages',sorted(ids))+table('wire_entry','wire_modes',sorted(modes)))
