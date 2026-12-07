"""Load only the site-pinned, strongly typed myCobotCpp adapter."""
import ctypes as c
import hashlib
from pathlib import Path
from native_backend import signature
from elephant import HERE,catalog
SCALAR={"int":c.c_int32,"unsigned":c.c_uint32,"double":c.c_double,"bool":c.c_uint8,"Joint":c.c_int32,"Axis":c.c_int32,"MyCobot":c.c_uint8}
ARRAY=("Coords","Angles")
class Device:
    def __init__(self,site,api):
        self.api=api;lib=Path(site["library"])
        if not lib.is_absolute() or hashlib.sha256(lib.read_bytes()).hexdigest()!=site["library_sha256"]:
            raise PermissionError("C++ adapter digest mismatch")
        self.lib=c.CDLL(str(lib));self.symbols={}
    def invoke(self,n,*args,**kwargs):
        name=n["method"];method="MyCobot/"+name;definition=self.api.native_method(method)
        bound=signature(self.api.version,method).bind(*args,**kwargs);bound.apply_defaults()
        types=[];values=[]
        for p in definition["parameters"]:
            t=p["cpp"];v=bound.arguments[p["name"]]
            if t in ARRAY:
                if len(v)!=6:raise ValueError("expected six axes")
                types.append(c.POINTER(c.c_double));values.append((c.c_double*6)(*v))
            else:types.append(SCALAR[t]);values.append(v)
        ret=definition["return_cpp"]
        if ret!="void":
            value=(c.c_double*6)() if ret in ARRAY else SCALAR[ret]()
            types.append(c.POINTER(c.c_double if ret in ARRAY else SCALAR[ret]))
            values.append(value if ret in ARRAY else c.byref(value))
        fn=self.symbols.get(name)
        if fn is None:
            fn=getattr(self.lib,"uw_elephant_"+name);fn.argtypes=types;fn.restype=c.c_int;self.symbols[name]=fn
        err=fn(*values)
        if err:raise OSError(err,"myCobotCpp "+name)
        if ret=="void":return None
        if ret in ARRAY:return list(value)
        return bool(value.value) if ret in ("MyCobot","bool") else value.value

