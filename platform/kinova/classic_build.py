"""Generate a typed Python C++ site module against a particular released Kinova vendor header."""
import argparse,hashlib,json,re
from pathlib import Path
def emit(spec,tag,header):
    if hashlib.sha256(header.read_bytes()).hexdigest()!=spec["source_sha256"]:raise ValueError("wrong vendor header")
    for name,digest in spec['headers'].items():
        if hashlib.sha256((header.parent/name).read_bytes()).hexdigest()!=digest:raise ValueError("wrong Kinova SDK include "+name)
    out=['#include "'+header.name+'"','#include "classic_bridge.hpp"','namespace kinova_site {']
    enum={}
    for row in [v for fs in spec['structs'].values() for _,v in fs]+[a for fn in spec['functions'].values() for a in [fn['result'],*fn['arguments']]]:
        if row.get('enum'):enum[row['cpp']]=row['values']
    for name,values in sorted(enum.items()):
        out.append('template<> struct record<'+name+'>{static bool valid(int v){switch(v){'+''.join('case '+str(v)+':' for v in sorted(set(values)))+'return true;default:return false;}}};')
    for name in spec['structs']:
        out.append('template<> struct record<'+name+'>{static void read(py::dict const&, '+name+'&);static py::dict write('+name+' const&);};')
    for name,fields in spec['structs'].items():
        out.append('void record<'+name+'>::read(py::dict const& d,'+name+'& x){')
        for f,_ in fields:out.append('kinova_site::read(d["'+f+'"],x.'+f+');')
        out.append('}\npy::dict record<'+name+'>::write('+name+' const& x){py::dict d;')
        for f,_ in fields:out.append('d["'+f+'"]=kinova_site::write(x.'+f+');')
        out.append('return d;}')
    out.append('static py::dict invoke(library const& lib,std::string const& symbol,py::dict args){')
    for name,fn in spec['functions'].items():
        out.append('if(symbol=="'+name+'"){py::dict result;')
        call=[]
        for i,a in enumerate(fn['arguments']):
            n=a['name'];v='a'+str(i);t=a['cpp'];key='args["'+n+'"]'
            if a.get('asset'):
                out.append('std::string '+v+'="/proc/self/fd/"+std::to_string(py::cast<int>('+key+'));');call.append(v+'.data()');continue
            if a.get('vector'):t='std::vector<'+t+'>'
            out.append(t+' '+v+('['+str(a['array'])+']' if a.get('array') else '')+'{};kinova_site::read('+key+','+v+');')
            call.append(v+'.data()' if a.get('pointer') and a.get('vector') else '&'+v if a.get('pointer') and not a.get('array') else v)
        for i,a in enumerate(fn['arguments']):
            if 'count_argument' in a or (a.get('array') and a['cpp']=='RS485_Message'):
                idx=a.get('count_argument',1);limit='a'+str(i)+'.size()' if a.get('vector') else str(a['array'])+'u'
                out.append('if(a'+str(idx)+'<0 || static_cast<std::size_t>(a'+str(idx)+')>'+limit+')throw std::invalid_argument("RS485 transfer count exceeds supplied storage");')
        invoke='lib.function<decltype(&::'+name+')>("'+name+'")('+','.join(call)+')'
        if fn['result']['wire']=='void':out.append('{py::gil_scoped_release release;'+invoke+';}')
        else:out.append('auto ret=[&](){py::gil_scoped_release release;return '+invoke+';}();result["return_value"]=kinova_site::write(ret);')
        for i,a in enumerate(fn['arguments']):
            if (a.get('array') or a.get('pointer') or a.get('reference')) and not a.get('asset') and not a.get('const'):
                out.append('result["'+a['name']+'"]=kinova_site::write(a'+str(i)+');')
        out.append('return result;}')
    out+=['throw std::invalid_argument("unregistered Kinova symbol");}','}',f'PYBIND11_MODULE({tag},m){{using namespace kinova_site; py::class_<library>(m,"Library",py::module_local()).def(py::init<int>()).def("has_symbol",&library::has_symbol);m.attr("header_sha256")="{spec["source_sha256"]}";m.attr("inputs_sha256")="{spec["inputs_sha256"]}";m.def("invoke",&invoke);}}']
    return '\n'.join(out)+'\n'
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('ref');p.add_argument('layer');p.add_argument('header',type=Path);p.add_argument('output',type=Path)
    a=p.parse_args();s=json.loads(Path(__file__).with_name('classic_api.json').read_bytes())[a.ref][a.layer]
    a.output.write_text(emit(s,'kinova_classic_'+s['source_sha256'][:8]+'_'+s['inputs_sha256'][:8],a.header))
