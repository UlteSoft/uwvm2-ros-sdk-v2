"""Build the site-side C++ binding against the selected, checksum-verified libfranka headers."""
import argparse,hashlib,json,os,re,shlex,subprocess,sysconfig
from pathlib import Path
here=Path(__file__).resolve().parent
def cpp_source(version):
    data=json.loads((here/"native_types.json").read_bytes())[version]
    api=data["api"];routes=api["methods"];records=api["records"];enums=api["enums"]
    headers=sorted(k for k in data["headers"] if k.startswith("franka/") or k=="robot_model_base.h")
    lines=['#define FRANKA_BRIDGE_REVISION '+json.dumps(data["revision"]),'#include <string>',*['#include <'+h+'>' for h in headers],'#include "native_bridge.hpp"','namespace franka_bridge {']
    named=set(records)|set(enums)|set(api["aliases"])|set(api["constants"])|{"franka::RobotModelBase","franka::Network","franka::ActiveMotionGenerator"}
    if "franka/robot_model_base.h" in data["headers"] and "franka::RobotModelBase" not in records:named.discard("franka::RobotModelBase")
    def qualify(s,owner):
        def replace(match):
            word=match[0]
            if word.startswith(("franka::","research_interface::","std::")):return word
            for prefix in (owner,owner.rpartition("::")[0],"franka"):
                candidate=prefix+"::"+word
                if candidate in named:return candidate
            return word
        return re.sub(r"\b(?:[A-Za-z_]\w*::)*[A-Za-z_]\w*",replace,s)
    if any("Network &" in m["signature"] for m in routes) and "franka::Network" not in records:
        lines+=['template<> struct Identity<franka::Network>{static const char* name(){return "franka::Network";}};']
    for name in records:
        lines+=['template<> struct Identity<'+name+'> {static const char* name(){return "'+name+'";}};']
    for name,values in enums.items():
        lines+=['template<> inline bool EnumCodec<'+name+'>::valid(std::int32_t n){return '+' || '.join('n=='+str(x) for x in sorted(set(values.values())))+';}']
    if any("research_interface::robot::Move::ControllerMode" in m["signature"] for m in routes):
        lines+=['template<> inline bool EnumCodec<research_interface::robot::Move::ControllerMode>::valid(std::int32_t n){return n>=0 && n<=2;}']
    values={name:v for name,v in records.items() if (v["fields"] or name=="franka::Duration") and not name.endswith("Exception")}
    for name in values:
        lines+=['template<> struct Codec<'+name+'> {static Owner<'+name+'> read(Context&,Object); static Object write(Context&,Owner<'+name+'>);};']
    for name,rec in values.items():
        fields=list(rec["fields"])
        if any(base.endswith("Finishable") for base in rec.get("bases",[])):fields.append(["motion_finished","bool"])
        inputs=[f'*franka_bridge::read<Bare<{qualify(t,name)}>>(c,o["{f}"])' for f,t in fields]
        short=name.split("::")[-1];read=[]
        if short=="Duration":read=['return std::make_shared<'+name+'>(py::cast<uint64_t>(o["milliseconds"]));']
        elif short=="Errors":
            if fields:read=['return std::make_shared<'+name+'>(std::array<bool,'+str(len(fields))+'>{'+','.join('(py::cast<py::dict>(o).contains("'+f+'") && '+v+')' for (f,_),v in zip(fields,inputs))+'});']
            else:read=['return std::make_shared<'+name+'>();']
        else:
            command=short in ("JointPositions","JointVelocities","Torques","CartesianPose","CartesianVelocities")
            read+=['auto v=std::make_shared<'+name+'>('+ (inputs[0] if command else '') +');']
            read +=['v->'+f+'='+val+';' for (f,_),val in list(zip(fields,inputs))[int(command):]]
            read+=['return v;']
        lines+=['inline Owner<'+name+'> Codec<'+name+'>::read(Context& c,Object o){'+''.join(read)+'}']
        write=['o["'+f+'"]=franka_bridge::write(c,v->'+f+');' for f,t in fields]
        if short=="Duration":write=['o["milliseconds"]=py::int_(v->toMSec());']
        lines+=['inline Object Codec<'+name+'>::write(Context& c,Owner<'+name+'> v){py::dict o;'+''.join(write)+'return o;}']
    methods=[]
    for idx,m in enumerate(routes):
        name=m["name"];owner=m["owner"];kind=m["kind"];sig=m["signature"]
        ctor=kind=="CXXConstructorDecl"
        rt=owner if ctor else qualify(sig.rsplit(" -> ",1)[-1] if sig.startswith("auto ") else sig[:sig.index("(")].strip(),owner)
        params=m["parameters"];types=[qualify(p["type"],owner) for p in params]
        if any("initializer_list" in t for t in types):
            first='a['+json.dumps(params[0]["name"])+']'
            if len(types)==1:body='return with_list<'+owner+'>(c,'+first+');'
            else:
                count=16 if owner.endswith("CartesianPose") else 6
                body='auto x=py::cast<std::array<double,'+str(count)+'>>('+first+');auto y=py::cast<std::array<double,2>>(a['+json.dumps(params[1]["name"])+']);return Codec<'+owner+'>::write(c,std::make_shared<'+owner+'>(std::initializer_list<double>{'+','.join('x['+str(i)+']' for i in range(count))+'},std::initializer_list<double>{y[0],y[1]}));'
        else:
            setup=[];args=[]
            for i,(p,typ) in enumerate(zip(params,types)):
                var='p'+str(i);item='a['+json.dumps(p["name"])+']'
                if typ.startswith("std::unique_ptr<"):
                    setup+=['auto '+var+'=checked<'+typ+'>(c.attr("take")(Identity<'+typ+'>::name(),'+item+'["token"]));if(!*'+var+')throw std::invalid_argument("consumed Franka resource");'];args+=['std::move(*'+var+')']
                elif typ in ("std::string *","std::string*"):
                    setup+=['auto '+var+'=py::cast<std::string>('+item+');'];args+=['&'+var]
                elif "std::ostream" in typ or "std::basic_ostream" in typ:
                    setup+=['std::ostringstream '+var+';'+var+'<<py::cast<std::string>('+item+');'];args+=[var]
                else:setup+=['auto '+var+'=franka_bridge::read<Bare<'+typ+'>>(c,'+item+');'];args+=['*'+var]
            member=kind in ("CXXMethodDecl","CXXConversionDecl") and not m["static"]
            if member:setup+=['auto self=receiver<'+owner+'>(c,'+json.dumps(owner)+');']
            if ctor:call='std::make_shared<'+owner+'>('+','.join(args)+')'
            elif kind=="CXXConversionDecl":call='static_cast<'+rt+'>(*self)'
            else:
                const=(" const" if re.search(r"\) const(?:\s|$)",sig) else "")
                typ=rt+' ('+(owner+'::*' if member else '*')+')('+','.join(types)+')'+(const if member else '')
                target='static_cast<'+typ+'>(&'+owner+'::'+name+')'
                call='std::invoke('+','.join([target]+(['*self'] if member else [])+args)+')'
            if not ctor and kind!="CXXConversionDecl":
                call="([&]() -> decltype(auto){py::gil_scoped_release unlock;return "+call+";}())"
            out_fields=[(i,p) for i,p in enumerate(params) if p["type"] in ("std::string *","Frame &")]
            if out_fields:
                ret="py::dict result;result[\"value\"]=franka_bridge::write(c,"+call+");"
                for i,p in out_fields:
                    expr="p"+str(i) if "*" in p["type"] else "*p"+str(i)
                    ret+="result["+json.dumps(p["name"])+"]=franka_bridge::write(c,"+expr+");"
                ret+="return result;"
            elif ctor:ret='return Codec<'+owner+'>::write(c,'+call+');'
            elif rt=='void':ret=call+';return py::none();'
            elif 'std::ostream' in rt or 'std::basic_ostream' in rt:ret=call+';return py::str(p0.str());'
            elif rt.startswith('std::unique_ptr<'):ret='return unique_result(c,'+call+');'
            elif '&' in rt:ret='return franka_bridge::write(c,'+call+');'
            else:ret='return Codec<Bare<'+rt+'>>::write(c,std::make_shared<Bare<'+rt+'>>('+call+'));'
            body=''.join(setup)+ret
        methods.append((m["mangled"],"invoke_"+str(idx)))
        lines+=['static Object invoke_'+str(idx)+'(Context& c,py::dict a){'+body+'}']
    lines+=['} // namespace franka_bridge','PYBIND11_MODULE(_u2ros_franka_cpp,m){','using namespace franka_bridge;', 'm.attr("revision")=FRANKA_BRIDGE_REVISION;','m.attr("version")='+json.dumps(version)+';','using Invoke=Object(*)(Context&,py::dict);','static const std::unordered_map<std::string,Invoke> methods={'+','.join('{'+json.dumps(k)+',&'+fn+'}' for k,fn in methods)+'};','m.def("invoke",[](const std::string& symbol,Context c,py::dict input){return methods.at(symbol)(c,input);});','m.def("symbols",[](){std::vector<std::string> names;for(const auto& item:methods)names.push_back(item.first);return names;});']
    # Materialize otherwise non-constructible Python value classes from the wheel's ABI.
    lines+=['m.def("python_value",[](const std::string& name,Context c,Object o)->Object{']
    for name in values:
        if name not in ("franka::RobotState","franka::Duration","franka::Errors","franka::GripperState"):continue
        lines+=['if(name=='+json.dumps(name.split("::")[-1])+') return py::cast(*franka_bridge::read<'+name+'>(c,o));']
    lines+=['throw std::invalid_argument("unsupported Python value");});',
            'm.def("python_duration_ms",[](py::object v){return py::cast<const franka::Duration&>(v).toMSec();});',
            'm.def("python_blank",[](const std::string& name)->Object{']
    for name in ("franka::RobotState","franka::GripperState","franka::Errors"):
        if name in values:lines+=['if(name=='+json.dumps(name.split("::")[-1])+')return py::cast('+name+'{});']
    lines+=['throw std::invalid_argument("unknown native Python value class");});','}']
    return data,"\n".join(lines)+"\n"
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--version",required=True);p.add_argument("--include",type=Path,action="append",required=True);p.add_argument("--library",type=Path);p.add_argument("--output",type=Path,required=True);p.add_argument("--generate-only",action="store_true");p.add_argument("--syntax-only",action="store_true");args=p.parse_args()
    version=args.version.removeprefix("libfranka@");data,source=cpp_source(version)
    includes=[p.resolve() for p in args.include]
    for rel,want in data["headers"].items():
        f=next((base/rel for base in includes if (base/rel).is_file()),None)
        if not f or hashlib.sha256(f.read_bytes()).hexdigest()!=want:raise ValueError("header revision mismatch: "+rel)
    args.output.mkdir(parents=True,exist_ok=True);tu=args.output/"franka_bridge.cpp";tu.write_text(source)
    if args.generate_only:return
    import pybind11
    cmd=[os.environ.get("CXX","c++"),"-std=c++17","-fPIC","-fvisibility=hidden","-I"+str(here),"-I"+pybind11.get_include(),"-I"+sysconfig.get_path("include"),*["-I"+str(p) for p in includes],*shlex.split(os.environ.get("CXXFLAGS","")),str(tu)]
    if args.syntax_only:cmd+=["-fsyntax-only"]
    else:
        if not args.library or not args.library.is_file():p.error("--library must name the commissioned libfranka binary")
        lib=args.library.resolve();cmd+=["-O2","-shared",str(lib),"-Wl,-rpath,"+str(lib.parent),"-o",str(args.output/("_u2ros_franka_cpp"+sysconfig.get_config_var("EXT_SUFFIX")))]
    subprocess.run(cmd,check=True)
if __name__=="__main__":main()
