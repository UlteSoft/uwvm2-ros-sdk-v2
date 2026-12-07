"""Invoke one revision-bound Franka native endpoint owned by the WrosDeployer attachment."""
import importlib
import json
import math
import queue
import secrets
import threading
import time
from franka import HERE,Franka,catalog


def remaining(deadline):
    left=(deadline-time.monotonic_ns())/1e9
    if left<=0:raise TimeoutError("Franka native deadline expired")
    return left


def finite(value):
    if isinstance(value,float) and not math.isfinite(value):raise ValueError("nonfinite Franka command")
    if isinstance(value,dict):
        for item in value.values():finite(item)
    elif isinstance(value,(tuple,list)):
        for item in value:finite(item)


def classname(annotation):
    return annotation.replace("pylibfranka._pylibfranka.","").replace("franka::","").replace("::",".")


def member(obj,name):
    for part in name.split("."):obj=getattr(obj,part)
    return obj


class LocalValues:
    """Stateless value operations without a commissioned robot or host resources."""
    def __init__(self,version,revision):self.version=version;self.revision=revision
    def receiver(self,kind):raise PermissionError("Franka receiver requires a site binding")
    def retain(self,kind,value):raise PermissionError("Franka resource requires a site binding")
    def resolve(self,kind,value):raise PermissionError("Franka resource requires a site binding")
    def take(self,kind,value):raise PermissionError("Franka resource requires a site binding")
    def authorize_resource(self,*args):return False
    def close(self):pass


class Resources:
    """Create one table per commissioned robot and profile; keep it on the native side."""
    def __init__(self,limit=256):
        if not 1<=limit<=65536:raise ValueError("invalid Franka handle limit")
        self.limit=limit;self.table={};self.lock=threading.Lock()

    def retain(self,kind,value):
        with self.lock:
            if len(self.table)>=self.limit:raise RuntimeError("Franka resource limit reached")
            token=secrets.randbits(64)
            while token==0 or token in self.table:token=secrets.randbits(64)
            self.table[token]=(kind,value);return token

    def _lookup(self,kind,token):
        row=self.table.get(token)
        if row is None or row[0]!=kind:raise PermissionError("invalid Franka resource for this type")
        return row[1]

    def resolve(self,kind,token):
        with self.lock:return self._lookup(kind,token)

    def take(self,kind,token):
        with self.lock:
            value=self._lookup(kind,token);del self.table[token];return value

    def release(self,kind,token):
        self.take(kind,token)


class Session:
    """Bind a reviewed attachment to one robot, its resources, and its device watchdog."""
    def __init__(self,version,revision,receivers,resources,watchdog=None,allowed_resources=None):
        self.version=version;self.revision=revision;self.receivers=receivers
        self.resources=resources;self.watchdog=watchdog;self.allowed=allowed_resources or {}

    def receiver(self,kind):
        try:return self.receivers[kind]
        except KeyError:raise PermissionError("missing commissioned receiver "+kind)

    def authorize_resource(self,key,parameter,value):return value in self.allowed.get((key,parameter),())
    def retain(self,kind,value):return self.resources.retain(kind,value)
    def resolve(self,kind,token):return self.resources.resolve(kind,token)
    def take(self,kind,token):return self.resources.take(kind,token)
    def arm_device_watchdog(self,key,value,deadline):return bool(self.watchdog and self.watchdog.arm(key,value,deadline))
    def safe_stop(self,key):
        if self.watchdog:self.watchdog.stop(key)
    def close(self):pass


class Endpoint:
    def __init__(self,key,session=None):
        self.key=key;self.route=catalog(HERE/"routes.json")[key];self.meta=self.route["native"]
        self.api=Franka(self.route["version"]);self.protocol=self.meta["protocol"]
        revision=self.api.release["revision"];version=self.api.version
        if session is None:
            try:provider=importlib.import_module("uwros_franka_site")
            except ModuleNotFoundError as exc:
                if exc.name!="uwros_franka_site":raise
                session=LocalValues(version,revision)
            else:session=provider.open_session(version,revision,self.route["sha256"])
        if (session.version,session.revision)!=(version,revision):raise PermissionError("Franka session version mismatch")
        self.session=session
        try:
            if self.protocol=="libfranka":
                self.module=importlib.import_module("_u2ros_franka_cpp")
                if self.module.version!=self.api.release["version"] or self.module.revision!=revision:raise PermissionError("libfranka bridge revision mismatch")
            elif self.protocol=="pylibfranka":
                package=importlib.import_module("pylibfranka")
                if package.__version__.split("+")[0]!=self.api.release["version"]:raise PermissionError("pylibfranka version mismatch")
                self.module=importlib.import_module("pylibfranka._pylibfranka")
            elif self.protocol=="mobile":self.module=importlib.import_module(self.meta["module"])
            else:raise ValueError("unknown Franka transport")
        except BaseException:
            session.close();raise
        self.lock=threading.Lock();self.closed=False;self.busy=False;self.dead=False
        self.jobs=queue.Queue(maxsize=1);self.thread=None

    def arguments(self,data):
        t=self.route["request"]
        if t is None:
            if data:raise ValueError("Franka feedback requires an empty request")
            return {}
        value=self.api._unframe(t,data)
        if self.route["requires_interlock"]:finite(value)
        return value

    def arm_device_watchdog(self,data,deadline):
        value=self.arguments(data);remaining(deadline)
        arm=getattr(self.session,"arm_device_watchdog",None)
        return bool(arm and arm(self.key,value,deadline))

    def safe_stop(self):
        stop=getattr(self.session,"safe_stop",None)
        if stop:stop(self.key)

    def helper(self):
        module=importlib.import_module("_u2ros_franka_cpp")
        expected=catalog(HERE/"catalog.json")["releases"]["libfranka@"+self.api.release["version"]]["revision"]
        if module.revision!=expected:raise PermissionError("pylibfranka helper revision mismatch")
        return module

    def python_arg(self,typ,shape,n,value):
        if n:return [self.python_arg(typ,shape,0,x) for x in value]
        name=classname(typ)
        if shape.endswith("/Resource"):return self.session.resolve(name,value["token"])
        if name in self.api.release.get("enums",{}):
            if value not in self.api.release["enums"][name].values():raise ValueError("unknown "+name)
            return member(self.module,name)(value)
        if name=="Duration":return self.helper().python_value("Duration",self.session,value)
        if shape not in self.api.records:return value
        fields=self.api.records[shape]["fields"]
        if "Optional_" in shape:
            child=fields[0][1];v=value["value"]
            return self.python_arg(typ.rsplit(" | None",1)[0],child,0,v[0]) if v else None
        cls=member(self.module,name)
        if name in ("Torques","JointPositions","JointVelocities","CartesianPose","CartesianVelocities"):
            obj=cls(value[fields[0][0]])
        elif name=="AsyncPositionControlHandler.Configuration":
            speeds=value["maximum_joint_velocities"];tol=value["goal_tolerance"]
            return cls(speeds,tol)
        elif name=="AsyncPositionControlHandler.JointPositionTarget":return cls(value["joint_positions"])
        elif name=="Errors":
            if any(value.values()):return self.helper().python_value(name,self.session,value)
            return cls()
        else:
            try:obj=cls()
            except TypeError:obj=self.helper().python_blank(name)
        for f,k,count,_ in fields:
            prop=getattr(cls,f,None)
            if isinstance(prop,property) and prop.fset is not None:
                ann=(prop.fget.__doc__ or "").split(") -> ",1)[-1].splitlines()[0]
                setattr(obj,f,self.python_arg(ann,k,count,value[f]))
        return obj

    def python_result(self,typ,shape,n,value):
        if n:return [self.python_result(typ,shape,0,x) for x in value]
        if shape.endswith("/Resource"):return {"token":self.session.retain(classname(typ),value)}
        if shape=="franka_fci/msg/Duration":
            return {"milliseconds":self.helper().python_duration_ms(value)}
        if shape not in self.api.records:return int(value) if hasattr(value,"__members__") or classname(typ) in self.api.release.get("enums",{}) else value
        fields=self.api.records[shape]["fields"]
        if "Optional_" in shape:
            k=fields[0][1]
            if value is None:return {"value":[]}
            inner=self.api.records.get(k,{}).get("fields",[])
            if len(inner)==1 and inner[0][0]=="values":return {"value":[{"values":list(value)}]}
            return {"value":[self.python_result(typ.rsplit(" | None",1)[0],k,0,value)]}
        if shape.rsplit("/",1)[-1].startswith(("Tuple_","Pair_")):
            return {f:self.python_result(k.split("/")[-1],k,count,x) for (f,k,count,_),x in zip(fields,value)}
        out={}
        for f,k,count,_ in fields:
            prop=getattr(type(value),f,None)
            ann=(prop.fget.__doc__ or "").split(") -> ",1)[-1].splitlines()[0] if isinstance(prop,property) else k.rsplit("/",1)[-1]
            out[f]=self.python_result(ann,k,count,getattr(value,f))
        return out

    def invoke(self,args,deadline):
        m=self.meta;owner=m["owner"];method=m["method"];kind=m["kind"]
        short=owner.split("::")[-1]
        ctor=kind=="CXXConstructorDecl" or method=="__init__"
        if ctor and short in ("Robot","Gripper","VacuumGripper","Model","MobileModel","JointVelocityLimitsConfig"):
            for key,v in args.items():
                if isinstance(v,str) and not self.session.authorize_resource(self.key,key,v):raise PermissionError("uncommissioned Franka resource")
        if hasattr(self.session,"set_deadline"):self.session.set_deadline(deadline)
        if self.protocol=="libfranka":
            value=self.module.invoke(m["symbol"],self.session,args)
            return value if m.get("out") else ({} if value is None else {"value":value})
        if self.protocol=="mobile":
            client=self.session.receiver(owner)
            if not isinstance(client,member(self.module,owner)):raise TypeError("unexpected Franka mobile client")
            success,payload=getattr(client,method)(*[args[p["name"]] for p in m["parameters"]])
            return {"value":{"success":bool(success),"body_json":json.dumps(payload,ensure_ascii=False,allow_nan=False,separators=(",",":"))}}
        cls=member(self.module,owner);request=self.route["request"]
        fields=self.api.records[request]["fields"] if request else []
        argv=[self.python_arg(p["type"],k,n,args[f]) for p,(f,k,n,_) in zip(m["parameters"],fields)]
        if ctor:v=cls(*argv)
        elif kind=="static":v=getattr(cls,method)(*argv)
        else:
            receiver=self.session.receiver(owner)
            if not isinstance(receiver,cls):raise TypeError("unexpected pylibfranka receiver")
            if kind=="set":setattr(receiver,method,argv[0]);v=None
            elif kind=="get":v=getattr(receiver,method)
            else:v=getattr(receiver,method)(*argv)
        if m["result"]=="None":return {}
        _,k,n,_=self.api.records[self.route["response"]]["fields"][0]
        return {"value":self.python_result(m["result"],k,n,v)}

    def _process(self):
        try:
            while True:
                job=self.jobs.get()
                if job is None:return
                args,deadline,done,result=job
                try:result.append((True,self.invoke(args,deadline)))
                except BaseException as exc:result.append((False,exc))
                with self.lock:
                    self.busy=False
                    finished=self.closed
                done.set()
                if finished:return
        finally:self.session.close()

    def transact(self,data,deadline):
        args=self.arguments(data);remaining(deadline)
        done=threading.Event();result=[]
        with self.lock:
            if self.closed or self.busy or self.dead:raise RuntimeError("Franka session unavailable")
            if self.thread is None:
                self.thread=threading.Thread(target=self._process,daemon=True);self.thread.start()
            self.busy=True;self.jobs.put_nowait((args,deadline,done,result))
        if not done.wait(max(0,(deadline-time.monotonic_ns())/1e9)):
            with self.lock:self.dead=True
            self.safe_stop();raise TimeoutError("Franka native call exceeded deadline")
        remaining(deadline)
        ok,value=result[0]
        if not ok:raise value
        return b"\0"+self.api.encode(self.route["response"],value)

    def close(self):
        with self.lock:
            if self.closed:return
            self.closed=True
            if self.thread is None:self.session.close()
            elif not self.busy:self.jobs.put_nowait(None)
