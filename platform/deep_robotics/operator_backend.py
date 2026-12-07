"""A site-managed DeepRobotics operation consumes a single approval for an exact typed request."""
import hashlib
import importlib
import time

class OperatorEndpoint:
    def __init__(self,key,route,api,factories=None,schemas=None):
        if route["policy"]!="operator":raise PermissionError("not a site-managed DeepRobotics operation")
        if factories is None:
            site=importlib.import_module("uwros_deep_robotics_operator")
            factories=site.HANDLERS
            schemas=getattr(site,"SCHEMAS",{})
        identity=(key,route["sha256"])
        factory=factories.get(identity)
        if factory is None:raise PermissionError("no approved DeepRobotics handler for this route")
        self.native=None
        if route.get("site_message"):
            from site_types import SiteMessage
            self.native=SiteMessage(route,(schemas or {}).get(identity))
        if route.get("site_only"):
            from site_types import SiteService
            self.native=SiteService(route,(schemas or {}).get(identity))
        self.handler=factory();self.route=route;self.api=api;self.armed=None
    def arm_device_watchdog(self,data,deadline):
        if self.armed is not None or time.monotonic_ns()>=deadline:return False
        value=self.api._unframe(self.route["request"],data)
        if self.native:value=self.native.request(value)
        permit=self.handler.prepare(value,deadline)
        if permit is None:return False
        if time.monotonic_ns()>=deadline:
            self.handler.cancel(permit);return False
        self.armed=(hashlib.sha256(data).digest(),deadline,permit,value)
        return True
    def transact(self,data,deadline):
        grant,self.armed=self.armed,None
        if grant is None:raise PermissionError("a single-use site approval is required")
        digest,expiry,permit,value=grant
        if digest!=hashlib.sha256(data).digest() or expiry!=deadline or time.monotonic_ns()>=deadline:
            self.handler.cancel(permit)
            raise PermissionError("the approved DeepRobotics request or deadline differs")
        try:
            out=self.handler.execute(permit,value,deadline)
            if time.monotonic_ns()>=deadline:raise TimeoutError("DeepRobotics site reply expired")
            if self.route["response"] is None:
                if out is not None:raise TypeError("expected an empty DeepRobotics acknowledgement")
                return b""
            if self.native:out=self.native.response(out)
            return b"\0"+self.api.encode(self.route["response"],out)
        except BaseException:
            self.handler.cancel(permit);raise
    def safe_stop(self):
        grant,self.armed=self.armed,None
        if grant is not None:self.handler.cancel(grant[2])
    def close(self):
        try:self.safe_stop()
        finally:self.handler.close()

