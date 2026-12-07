"""Build the optional site module against the exact SDK and Python used by the attachment."""
import argparse
import os
from pathlib import Path
import subprocess
import sysconfig
import pybind11

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for key in ("sdk-include","sdk-lib","output"):parser.add_argument("--"+key,required=True,type=Path)
    parser.add_argument("--component",choices=("aurora","fsav2","fsav3"),default="aurora")
    opt=parser.parse_args()
    name=opt.component
    source="aurora_native.cpp" if name=="aurora" else name+"_site.cpp"
    library="fourier_aurora_sdk" if name=="aurora" else name
    opt.output.mkdir(exist_ok=True,parents=True)
    suffix=sysconfig.get_config_var("EXT_SUFFIX")
    subprocess.run([os.environ.get("CXX","c++"),"-std=c++17","-O2","-shared","-fPIC",
        "-I"+sysconfig.get_paths()["include"],"-I"+pybind11.get_include(),"-I"+str(opt.sdk_include),
        str(Path(__file__).with_name(source)),"-L"+str(opt.sdk_lib),"-l"+library,
        "-pthread","-o",str(opt.output/("_u2ros_fourier_"+name+suffix))],check=True)
if __name__=="__main__":main()
