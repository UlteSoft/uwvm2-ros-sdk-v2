"""Build the native Flexiv site adapter against a selected, hash-verified RDK include tree."""
import argparse,hashlib,os,subprocess,sysconfig,tempfile
from pathlib import Path
from flexiv import Flexiv,HERE,catalog

def config(version,include):
    api=Flexiv(version);native=catalog(HERE/'rdk_api.json')[api.version];rev=native['revision']
    headers=catalog(HERE/'rdk_header_digests.json')[rev]
    for path,digest in headers.items():
        if hashlib.sha256((include/path).read_bytes()).hexdigest()!=digest:raise ValueError('RDK header differs from the selected revision: '+path)
    h=next(s for s in headers if s.rsplit('/',1)[-1].lower()=='robot.hpp')
    r={e['kind']:e for e in native['methods'].values() if e['kind'] in ('Cartesian','JointPosition','JointTorque')}
    fields=lambda t:{f[0] for f in api.records['flexiv_rdk/msg/'+t+'Command']['fields']}
    toggles={'EXT_AXIS':'EXT_AXIS' in catalog(HERE/'rdk_types.json')[rev]['enums'].get('JointGroup',[]),'GROUPED':native['grouped'],'FRICTION':'friction_comp_scale' in fields('JointTorque'),'VELOCITY':'velocity' in fields('Cartesian'),'ACCELERATION':'acceleration' in fields('Cartesian'),'LEGACY_VECTOR':'std::vector<double>' in r['Cartesian']['signature']}
    return ('#pragma once\n#include <cstdint>\n#include <memory>\n#include <vector>\n#include <array>\n#include <'+h+'>\nusing FlexivRdkRobot='+('flexiv::rdk::Robot' if '/rdk/' in h else 'flexiv::Robot')+';\n#define FLEXIV_RDK_REVISION "'+rev+'"\n'+''.join('#define FLEXIV_RDK_'+k+' '+str(int(v))+'\n' for k,v in toggles.items())+''.join('#define FLEXIV_RDK_'+k+' '+r[t]['method']+'\n' for k,t in [('POSITION','JointPosition'),('TORQUE','JointTorque'),('CARTESIAN','Cartesian')]))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--version',required=True);p.add_argument('--include',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--library',type=Path)
    p.add_argument('--emit-config',action='store_true');a=p.parse_args()
    header=config(a.version,a.include);a.output.parent.mkdir(parents=True,exist_ok=True)
    if a.emit_config:a.output.write_text(header);return
    if not a.library or not a.library.is_file():p.error('provide the RDK native library for this deployment')
    with tempfile.TemporaryDirectory(dir=a.output.parent) as td:
        path=Path(td);(path/'flexiv_rdk_config.hpp').write_text(header)
        out=path/'module.so';lib=a.library.resolve()
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++20','-O2','-fPIC','-shared','-I'+str(path),'-I'+str(a.include),'-I'+sysconfig.get_paths()['include'],HERE/'rdk_rt_module.cpp',lib,'-Wl,-rpath,'+str(lib.parent),'-o',out],check=True)
        os.replace(out,a.output)
if __name__=='__main__':main()
