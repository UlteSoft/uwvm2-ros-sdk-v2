"""Released Kortex SDK clients reached through a reviewed, socket-activated WrosDeployer attachment."""
from collections import deque
from functools import lru_cache
import importlib
from importlib import metadata
import threading,time
from kinova import HERE,MAX_FRAME,Kinova,catalog

def signature(version,operation):
    row=catalog(HERE/"native_api.json")[version.split("@",1)[1]]
    return dict(row["methods"][operation])
def remaining(deadline):
    ns=deadline-time.monotonic_ns()
    if ns<=0:raise TimeoutError("Kortex deadline expired")
    return ns/1e9
@lru_cache(maxsize=11)
def released_version(version):
    row=catalog(HERE/"native_api.json")[version.split("@",1)[1]]
    wheel=row["wheel"];filename=wheel.get("archive_member",wheel["url"]).rsplit("/",1)[-1]
    if metadata.version("kortex_api")!=filename.split("-")[1]:raise ValueError("installed Kortex SDK differs from selected release")
    return row
def vendor_class(name):
    from google.protobuf import symbol_database
    return symbol_database.Default().GetSymbol(name)
class ServiceClients:
    """Cache clients for a commissioned router, namespace and authorization principal."""
    def __init__(self):
        self._lock=threading.Lock();self._clients={}
    def get(self,service,factory):
        with self._lock:
            if service not in self._clients:self._clients[service]=factory()
            return self._clients[service]
class Endpoint:
    def __init__(self,key,site=None):
        self.route=catalog(HERE/"routes.json")[key];self.api=Kinova(self.route["version"])
        self.info=self.route["native"];self.service=self.info["service"];self.method=self.info["method"]
        self.key=key;self.mode=self.info["mode"];self.row=released_version(self.api.version)
        client=self.row["clients"][self.service];module=importlib.import_module(client["module"])
        self.options=importlib.import_module("kortex_api.RouterClient").RouterClientSendOptions
        self.lease=(site or importlib.import_module("uwros_kinova_site")).open_session(key,self.route["sha256"])
        try:
            self.device=self.lease.device_id
            if type(self.device) is not int or not 0<=self.device<=255:raise ValueError("device_id must fit the Kortex frame")
            cls=getattr(module,client["class"])
            self.client=self.lease.clients.get(self.service,lambda:cls(self.lease.router,self.lease.namespace) if client["is_alive"] else cls(self.lease.router))
            if self.client.serviceId!=client["id"] or self.client.serviceVersion!=client["interface_version"]:raise ValueError("Kortex service identity mismatch")
            self.spec=self.row["methods"].get(self.service+"/"+self.method)
            self.queue=deque();self.condition=threading.Condition();self.lost=False;self.handle=None;self.closed=False
        except BaseException:
            self.lease.close();raise
    def options_for(self,deadline):
        opt=self.options();opt.timeout_ms=max(1,int(remaining(deadline)*1000));return opt
    def received(self,msg):
        if msg.DESCRIPTOR.full_name!=self.spec["notification"]:raise ValueError("Kortex notification type mismatch")
        data=msg.SerializeToString()
        with self.condition:
            if self.closed:return
            if self.queue or len(data)>MAX_FRAME:self.lost=True
            self.queue.clear()
            if len(data)<=MAX_FRAME:self.queue.append(data)
            self.condition.notify()
    def arm_device_watchdog(self,data,deadline):
        remaining(deadline)
        if not self.route["requires_interlock"]:return True
        raw=self.unwrap(data)
        return self.lease.arm(self.key,raw,deadline)
    def safe_stop(self):self.lease.stop(self.key)
    def unwrap(self,data):
        if not data or data[0] or len(data)-1>MAX_FRAME:raise ValueError("invalid Kortex frame")
        return data[1:]
    def transact(self,data,deadline):
        remaining(deadline)
        if not self.lease.authorize(self.key,deadline):raise PermissionError("site denied Kortex operation")
        call=getattr(self.client,self.method)
        if self.mode=="event":
            if data:raise ValueError("event reads take no argument")
            if self.handle is None:
                self.handle=call(self.received,vendor_class(self.spec["request"])(),deviceId=self.device,options=self.options_for(deadline))
            with self.condition:
                while not self.queue and not self.lost:self.condition.wait(remaining(deadline))
                if self.lost:self.lost=False;raise BufferError("Kortex notification exceeded receiver capacity")
                remaining(deadline);return b"\0"+self.queue.popleft()
        raw=self.unwrap(data)
        if self.mode=="alive":
            self.api.decode(self.route["request"],raw)
            result=call(timeoutMs=self.options_for(deadline).timeout_ms)
            remaining(deadline);return b"\0"+self.api.encode(self.route["response"],{"alive":bool(result)})
        obj=vendor_class(self.spec["request"]).FromString(raw)
        if not self.spec["parameter"] and raw:raise ValueError("this Kortex method has an empty request")
        if self.method=="Unsubscribe" and not self.lease.owns_notification(self.service,self.device,obj.identifier):raise PermissionError("unowned notification handle")
        args=[]
        if self.spec["notification"]:args.append(self.lease.notification_callback(self.key,self.spec["notification"]))
        if self.spec["parameter"]:args.append(obj)
        result=call(*args,deviceId=self.device,options=self.options_for(deadline))
        remaining(deadline)
        if not self.spec["has_return"]:return b"\0"
        if result.DESCRIPTOR.full_name!=self.spec["response"]:raise ValueError("Kortex response type mismatch")
        response=result.SerializeToString()
        if len(response)>MAX_FRAME:raise ValueError("Kortex response too large")
        return b"\0"+response
    def close(self):
        with self.condition:self.closed=True
        try:
            if self.handle is not None:
                unsub=getattr(self.client,"Unsubscribe",None)
                if unsub:unsub(self.handle,deviceId=self.device,options=self.options_for(time.monotonic_ns()+1_000_000_000))
        finally:self.lease.close()
