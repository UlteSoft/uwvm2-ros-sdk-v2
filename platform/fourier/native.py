"""Native Fourier endpoints on a single WrosDeployer-provisioned, revision-bound session."""
import datetime
import importlib
import inspect
import json
import math
import os
import select
import socket
import threading
import time
import weakref
from pathlib import Path
from fourier import HERE, Fourier, catalog


def remaining(deadline):
    seconds=(deadline-time.monotonic_ns())/1e9
    if seconds<=0:raise TimeoutError("Fourier deadline expired")
    return seconds


def canonical(value):
    return json.dumps(value,ensure_ascii=False,sort_keys=True,separators=(",",":"),allow_nan=False)


def parse(raw):
    def obj(pairs):
        result=dict(pairs)
        if len(result)!=len(pairs):raise ValueError("duplicate object field")
        return result
    value=json.loads(raw,object_pairs_hook=obj)
    canonical(value)
    return value


def precision():
    try:return importlib.import_module("_u2ros_fourier_aurora")
    except ModuleNotFoundError as exc:
        if exc.name!="_u2ros_fourier_aurora":raise
        return None


def plain(v):
    if v is None or isinstance(v,(str,bool,int,float)):return v
    if isinstance(v,(list,tuple)):return [plain(x) for x in v]
    if isinstance(v,dict):return {str(getattr(k,"name",k)):plain(x) for k,x in v.items()}
    if isinstance(v,(bytes,bytearray,memoryview)):return {"bytes":bytes(v).hex()}
    if isinstance(v,datetime.timedelta):return round(v.total_seconds()*1000)
    if isinstance(v,datetime.datetime):return round(v.timestamp()*1_000_000)*1000
    if hasattr(v,"tolist"):return plain(v.tolist())
    if hasattr(v,"value"):return plain(v.value)
    if hasattr(v,"code") and hasattr(v,"message"):return dict(code=v.code,message=v.message)
    if type(v).__module__.startswith("fourier_aurora_client."):
        fields={k:plain(getattr(v,k)) for k,p in vars(type(v)).items() if isinstance(p,property)}
        if fields:return fields
    raise TypeError("this native return type needs its pinned site conversion")


def value_layout(api,typ,obj,*,module=None,to_native=False,swig=False):
    """Map SDK-owned structures through declared fields. pybind and SWIG use different accessors."""
    schema=api.records[typ];cls=typ.rsplit("/",1)[-1]
    output=getattr(module,cls)() if to_native else {}
    for field,sub,n,_ in schema["fields"]:
        source=obj[field] if to_native else getattr(obj,field)
        if not to_native and swig:source=source()
        native=schema.get("binding_fields",{}).get(field,"")
        if native=="std::chrono::system_clock::time_point" and precision() is not None:
            if to_native:precision().set_time_ns(output,field=="send_time",source)
            else:output[field]=precision().time_ns(obj,field=="send_time")
            continue
        def item(v):
            if sub in api.records:return value_layout(api,sub,v,module=module,to_native=to_native,swig=swig)
            if to_native:
                if native=="std::chrono::system_clock::time_point":
                    if v%1000:raise ValueError("the Python SDK clock accepts whole microseconds; use a native adapter for finer timestamps")
                    return datetime.datetime.fromtimestamp(v//1_000_000_000,datetime.timezone.utc)+datetime.timedelta(microseconds=v%1_000_000_000//1000)
                if "chrono::milliseconds" in native:return datetime.timedelta(milliseconds=v)
                enum=native.removeprefix("std::vector<").removeprefix("std::optional<").rstrip(">")
                if enum in api.release.get("enums",{}):
                    if v not in api.release["enums"][enum][1].values():raise ValueError("unknown "+enum)
                    return getattr(module,enum)(v)
                return v
            return plain(v)
        if native.startswith('std::optional<'):
            target=(item(source[0]) if source else None) if to_native else ([] if source is None else [item(source)])
        else:target=[item(x) for x in source] if n else item(source)
        if not to_native:output[field]=target
        elif swig:getattr(output,field)(target)
        else:setattr(output,field,target)
    return output


def dexhand_value(api, module, type_name, value, to_vendor):
    """Translate the C++ return values and arguments exposed by this specific DexHand binding."""
    name = type_name.replace(" ", "")
    fields = api.release["dexhand_structs"].get(name)
    if fields is not None:
        if to_vendor:
            instance = getattr(module, name)()
            for field, field_type in fields.items():
                setattr(instance, field, dexhand_value(api, module, field_type, value[field], True))
            return instance
        return {field: dexhand_value(api, module, field_type, getattr(value, field), False)
                for field, field_type in fields.items()}
    if name in ("Ret", "HandType", "CtrlType"):
        if not to_vendor:
            return int(value.value)
        enum = getattr(module, name)
        if value not in {member.value for member in enum.__members__.values()}:
            raise ValueError("unknown DexHand " + name)
        return enum(value)
    if name.startswith("std::vector<std::vector<"):
        return [list(row["values"]) for row in value] if to_vendor else [{"values": list(row)} for row in value]
    if name.startswith(("std::vector<", "std::array<")):
        return list(value)
    return value


def finite_dexhand(value):
    if isinstance(value, dict):
        return all(finite_dexhand(item) for item in value.values())
    if isinstance(value, (tuple, list)):
        return all(finite_dexhand(item) for item in value)
    return not isinstance(value, float) or math.isfinite(value)


class Dds:
    def __init__(self,api,route,session):
        self.api=api;self.route=route;self.ready=threading.Condition();self.last=None
        nat=route["native"];self.module=importlib.import_module(nat["module"]);self.interface=session.device("DDSInterface")
        names=nat['classes'];cls=getattr(self.module,names[0]);pubsub=getattr(self.module,names[0]+"PubSubType")
        topic=(getattr(session,"namespace","").strip("/")+"/"+nat["topic"]).strip("/")
        qos=importlib.import_module("fourier_aurora_client.qos_profile")
        if route["role"]=="read":
            def receive(value):
                data=value_layout(api,route['response'],value,swig=True)
                with self.ready:self.last=data;self.ready.notify_all()
            self.handle=self.interface.create_subscriber(topic,pubsub(),cls(),receive,qos.SubscriberQosProfile.best_effort() if route['qos'].startswith('best-effort') else qos.SubscriberQosProfile.reliable())
        elif route["role"]=="publish":
            q=qos.PublisherQosProfile.best_effort() if route['qos'].startswith('best-effort') else qos.PublisherQosProfile.reliable()
            if 'pub_sub_type' in inspect.signature(self.interface.create_publisher).parameters:self.handle=self.interface.create_publisher(pubsub,topic,qos_profile=q)
            else:self.handle=self.interface.create_publisher(topic,pubsub(),q)
        else:self.handle=self.interface.create_client(pubsub,getattr(self.module,names[1]+"PubSubType"),topic)
    def transact(self,value,deadline):
        if self.route["role"]=="read":
            with self.ready:
                if not self.ready.wait_for(lambda:self.last is not None,remaining(deadline)):raise TimeoutError("no Fourier DDS sample")
                value=self.last;self.last=None;return value
        request=value_layout(self.api,self.route["request"],value,module=self.module,swig=True,to_native=True)
        if self.route["role"]=="publish":self.handle.publish(request);return None
        wait=max(1,int(remaining(deadline)*500))
        result=self.handle.send_request(request,wait_ms=wait,wait_for_server_ms=wait)
        if result is None:raise TimeoutError("Fourier DDS service did not respond")
        return value_layout(self.api,self.route["response"],result,swig=True)


class FsaChannel:
    """Serialize replies on a connected datagram socket. A timeout retires its correlation state."""
    registry=weakref.WeakKeyDictionary()
    registry_lock=threading.Lock()

    def __init__(self):
        self.lock=threading.Lock()
        self.retired=False

    @classmethod
    def for_socket(cls,stream):
        with cls.registry_lock:
            channel=cls.registry.get(stream)
            if channel is None:
                channel=cls()
                cls.registry[stream]=channel
            return channel

class Endpoint:
    def __init__(self,key,session=None):
        self.route=catalog(HERE/"routes.json")[key];n=self.n=self.route["native"]
        self.api=Fourier(self.route["version"])
        self.site=session if session is not None else importlib.import_module("uwros_fourier_site").open_session(self.route["sha256"],n["revision"])
        self.disarm=None;self.dds=None
        try:
            if self.site.revision!=n["revision"]:raise PermissionError("different device SDK release")
            binding=os.environ.get("FOURIER_SITE_BINDINGS")
            self.rule=json.loads(Path(binding).read_bytes()).get(key,{}) if binding else {}
            if self.rule and self.rule.get("contract_sha256")!=self.route["sha256"]:raise PermissionError("site route changed")
            approvals = self.rule.get("allowed_requests", [])
            if n.get("typed") == "dexhand":
                self.approved = {self.api.encode(self.route["request"], item) for item in approvals}
            else:
                self.approved = {canonical(item) for item in approvals}
            if self.rule.get("delivery")=="callback" and getattr(self.site,"events",None) is None:raise ValueError("missing commissioned Aurora event feed")
            if n["kind"]=="zenoh":
                self.zenoh=self.site.device("Zenoh")
                keyexpr=self.site.namespace.strip("/")+"/"+n["topic"]
                if self.route["role"]=="publish":self.zhandle=self.zenoh.declare_publisher(keyexpr)
                else:
                    self.ready=threading.Condition();self.last=None
                    def receive(sample):
                        payload=sample.payload
                        raw=payload.to_bytes() if hasattr(payload,"to_bytes") else bytes(payload)
                        if len(raw)>32*1024*1024:return
                        with self.ready:self.last=raw;self.ready.notify_all()
                    self.zhandle=self.zenoh.declare_subscriber(keyexpr,receive)
            elif n["kind"]=="event":
                self.feed=self.site.events
                if not callable(getattr(self.feed,n["method"],None)):raise AttributeError(n["callback"])
            elif n["kind"]=="dds":self.dds=Dds(self.api,self.route,self.site)
            elif n["kind"]=="lcm":
                self.lcm=self.site.device("LCM")
                if self.route["role"]=="read":
                    self.last=None
                    def incoming(channel,data):
                        if channel==n["channel"]:self.last=bytes(data)
                    self.subscription=self.lcm.subscribe(n["channel"],incoming)
            elif n["kind"]=="method" and n.get("typed")!="fast":
                self.device=self.site.device(n["owner"])
                if not hasattr(type(self.device),n["method"]) and not hasattr(self.device,n["method"]):raise AttributeError(n["method"])
        except BaseException:
            self.site.close();raise
    def close(self):
        try:
            if hasattr(self,"zhandle"):self.zhandle.undeclare()
            if hasattr(self,"subscription"):self.lcm.unsubscribe(self.subscription)
        finally:self.site.close()
    def safe_stop(self):self.site.stop(self.route["endpoint"])
    def _input(self,data):
        if self.route['request'] is None:
            if data:raise ValueError("read request must be empty")
            return None
        value=self.api._unframe(self.route['request'],data)
        if self.n.get("typed") == "dexhand":
            if not finite_dexhand(value):
                raise ValueError("non-finite DexHand input")
            destination = value.get("ip")
            if isinstance(destination, list):
                destination = destination[0] if destination else None
            exact = bool(self.approved) and self.api.encode(self.route["request"], value) in self.approved
            if destination is not None and not exact and destination not in self.rule.get("device_ips", []):
                raise PermissionError("DexHand device is outside this route")
            if self.route["motion"] and (destination is None or self.n["method"] == "set_hand_config") and not exact:
                raise PermissionError("this DexHand request requires exact site approval")
            return value
        if self.n['kind']=='method' and not self.n.get('typed'):
            args=parse(value["arguments"])
            if not isinstance(args,(list,dict)) or canonical(args) not in self.approved:raise PermissionError("unreviewed native arguments")
            return args
        if self.n['kind']=='zenoh':
            obj=parse(value['arguments'])
            if not isinstance(obj,dict) or canonical(obj) not in self.approved:raise PermissionError("unreviewed Fourier Zenoh command")
            return obj
        if self.n['kind']=='dynalink':
            payload=parse(value['arguments'])
            if not isinstance(payload,dict) or not payload or not payload.keys()<=self.n['fields'].keys():raise ValueError("unknown Dynalink field")
            for k,item in payload.items():
                expected=self.n['fields'][k]
                if 'array' in expected or 'list' in expected:
                    if not isinstance(item,list):raise ValueError(k)
                    if expected.startswith("array(") and "," in expected and len(item)!=expected.count(",")+1:raise ValueError(k+" dimensions")
                    items=item
                else:items=[item]
                for x in items:
                    ok=isinstance(x,bool) if 'bool' in expected else type(x) is int if 'int' in expected else type(x) in (float,int) and math.isfinite(x) if 'float' in expected or 'double' in expected else isinstance(x,str) if 'str' in expected else isinstance(x,dict) if expected=='dict' else False
                    if not ok:raise ValueError(k)
            return payload
        if self.n.get('typed')=='send':
            for entry in value.get('joint_cmd',[]):
                sizes={len(entry[k]) for k in ('position','velocity','effort') if entry.get(k)}
                if len(sizes)>1:raise ValueError("inconsistent joint dimensions")
            for entry in value.get('cartesian_cmd',[]):
                if any(len(entry[k]) not in (0,n) for k,n in [('pose',7),('twist',6),('wrench',6)]):raise ValueError("invalid Cartesian dimensions")
        return value
    def arm_device_watchdog(self,data,deadline):
        return self.site.arm(self.route['endpoint'],self._input(data),deadline)
    def _fast(self,raw,deadline):
        stream=self.site.device('connected-fsa-fast');stream.getpeername()
        if stream.family not in (socket.AF_INET,socket.AF_INET6) or stream.getsockopt(socket.SOL_SOCKET,socket.SO_TYPE)!=socket.SOCK_DGRAM:raise ValueError("a connected FSA datagram socket is required")
        channel=FsaChannel.for_socket(stream)
        if not channel.lock.acquire(timeout=remaining(deadline)):raise TimeoutError("FSA socket busy")
        sent=False
        try:
            if channel.retired:raise ConnectionError("replace the FSA socket after a missed reply")
            payload=raw[1:]
            while True:
                if not select.select([], [stream], [], remaining(deadline))[1]:raise TimeoutError("FSA send deadline")
                try:
                    if stream.send(payload,socket.MSG_DONTWAIT)!=len(payload):raise OSError("incomplete FSA datagram")
                    sent=True
                    break
                except BlockingIOError:continue
            if not self.n['reply']:return None
            cmd=self.api.decode(self.route['request'],payload)
            while select.select([stream],[],[],remaining(deadline))[0]:
                try:result=stream.recv(65535,socket.MSG_DONTWAIT)
                except BlockingIOError:continue
                if not result or result[0]!=self.n['opcode']:continue
                res=self.api.decode(self.route['response'],result)
                if 'cnt' in cmd and 'cnt' in res and res['cnt']!=cmd['cnt']:continue
                return res
            raise TimeoutError("FSA acknowledgement expired")
        except BaseException:
            if sent and self.n['reply']:channel.retired=True
            raise
        finally:channel.lock.release()
    def _method(self,value,deadline):
        n=self.n;name=n["method"];mode=n.get("typed")
        feed=getattr(self.site,"events",None)
        if feed is not None and self.rule.get("delivery")=="callback":
            if name not in ("get_aurora_state","get_motion_state","get_control_group_state","get_motor_configuration_state","get_estimator_data","get_error_codes","get_lease"):
                raise ValueError("the selected method has no Aurora callback")
            item=getattr(feed,name)(remaining(deadline))
            if name=="get_lease":return {"value":canonical(plain(item))}
            return {"operation":{"code":0,"message":""},"output":value_layout(self.api,"fourier_aurora/msg/"+n["class"],item)}
        if mode == "dexhand":
            module = getattr(self.site, "types", None)
            if module is None:
                module = importlib.import_module(type(self.device).__module__)
            arguments = []
            for parameter in n["parameters"]:
                argument = value[parameter["name"]]
                if n["optional_argument"]:
                    if not argument:
                        break
                    argument = argument[0]
                arguments.append(dexhand_value(self.api, module, parameter["type"], argument, True))
            returned = getattr(self.device, name)(*arguments)
            return {"value": dexhand_value(self.api, module, n["return_type"], returned, False)}
        if mode=="cpp":
            if any(isinstance(x,float) and not math.isfinite(x) for x in value.values()):raise ValueError("non-finite actuator input")
            return getattr(self.device,name)(**value)
        if mode=="send":
            obj=self.site.to_native(n,self.route['request'],value) if hasattr(self.site,'to_native') else value_layout(self.api,self.route['request'],value,module=self.site.types,to_native=True)
            result=getattr(self.device,name)(obj)
        elif mode=="get":
            operation,item=getattr(self.device,name)()
            if hasattr(self.site,'from_native'):return self.site.from_native(n,self.route['response'],(operation,item))
            return dict(operation=plain(operation),output=value_layout(self.api,'fourier_aurora/msg/'+n['class'],item))
        elif mode=="vector":
            v=getattr(self.device,name);return dict(values=plain(v if n.get('property') else v()))
        elif mode=="named":
            if (value.get('control_type') not in ('position','velocity','effort','current')
                    or not value.get('commands') or not all(math.isfinite(x) for x in value['commands'])):raise ValueError("invalid GRx joint control")
            result=getattr(self.device,name)(**value)
        else:
            args,kwargs=(value,{}) if isinstance(value,list) else (value.get('args',[]),value.get('kwargs',{}))
            if not isinstance(args,list) or not isinstance(kwargs,dict) or isinstance(value,dict) and not value.keys()<={'args','kwargs'}:raise ValueError("invalid SDK arguments")
            if hasattr(self.site,'arguments'):args,kwargs=self.site.arguments(n,args,kwargs)
            elif n["protocol"]=="aurora" and hasattr(self.site,"types"):
                if name in ("register_lease","replace_lease","get_joint_state","get_joint_command","configure"):
                    bound=inspect.signature(getattr(self.device,name)).bind(*args,**kwargs)
                    types=self.site.types
                    for k,v in list(bound.arguments.items()):
                        if k=="resources":v=[types.AuroraResource(x) for x in v]
                        elif k=="field":v=types.JointField(v)
                        elif k in ("option","options") and isinstance(v,dict):
                            cls=types.LeaseOption if k=="option" else types.ConnectionOptions
                            native=cls()
                            for field,item in v.items():
                                if not isinstance(vars(cls).get(field),property):raise ValueError("unknown SDK configuration field")
                                if field=="priority" and item is not None:item=types.LeasePriority(item)
                                if field=="enabled_endpoints":item=[types.Endpoint(x) for x in item]
                                if isinstance(getattr(native,field),datetime.timedelta):item=datetime.timedelta(milliseconds=item)
                                setattr(native,field,item)
                            v=native
                        bound.arguments[k]=v
                    args,kwargs=bound.args,bound.kwargs
            if name=="request_fsm_state" and n["protocol"]=="aurora" and (len(args)>1 or "force_switch" in kwargs):
                result=self.device._native.request_fsm_state(*args,**kwargs)
            elif name=="get_cartesian_command" and self.rule.get("cartesian_output")=="state_entry":
                result=precision().cartesian_command_compat(self.device._native,*args,**kwargs)
            elif n.get("property")=="set":
                if len(args)!=1 or kwargs:raise ValueError("a property assignment requires one value")
                setattr(self.device,name,args[0]);result=None
            elif n.get("property")=="get":
                if args or kwargs:raise ValueError("a property read has no arguments")
                result=getattr(self.device,name)
            else:result=getattr(self.device,name)(*args,**kwargs)
        if not self.route['response']:return None
        result=self.site.result(n,result) if hasattr(self.site,'result') else plain(result)
        return {'value':canonical(result)}
    def transact(self,data,deadline):
        remaining(deadline);value=self._input(data);kind=self.n["kind"]
        if self.dds is not None:answer=self.dds.transact(value,deadline)
        elif kind=="zenoh":
            import msgpack
            if self.route["role"]=="publish":self.zhandle.put(msgpack.packb(value,use_bin_type=True));answer=None
            else:
                with self.ready:
                    if not self.ready.wait_for(lambda:self.last is not None,remaining(deadline)):raise TimeoutError("no Fourier Zenoh sample")
                    raw=self.last;self.last=None
                answer={"value":canonical(plain(msgpack.unpackb(raw,raw=False)))}
        elif kind=="event":
            obj=getattr(self.feed,self.n['method'])(remaining(deadline))
            answer=value_layout(self.api,self.route['response'],obj)
        elif kind=="lcm":
            if self.route["role"]=="publish":self.lcm.publish(self.n["channel"],bytes(data[1:]));answer=None
            else:
                while self.last is None:self.lcm.handle_timeout(max(1,int(1000*remaining(deadline))))
                packet=self.last;self.last=None;answer=self.api.decode(self.route['response'],packet)
        elif kind=="dynalink":
            client=self.site.device('Dynalink')
            if self.n['side']=='server':answer={'value':canonical(plain(client.subscribe(self.n['topic'])))}
            else:client.publish(self.n['topic'],value);answer=None
        elif self.n.get('typed')=='fast':answer=self._fast(data,deadline)
        elif kind=='method':answer=self._method(value,deadline)
        else:raise ValueError("unknown Fourier transport")
        remaining(deadline)
        return b'\0'+self.api.encode(self.route['response'],answer) if self.route['response'] else b''
