"""Typed interface for operations owned by the site's supervisor, including credentials and E-stop state."""
import hashlib
import importlib
import time
from spot import MAX_FRAME,protobuf,stream_request

class OperatorEndpoint:
    """Each factory is installed locally and bound to a single exact release/operation digest."""
    def __init__(self,key,route,api,factories=None):
        if route["policy"]!="operator":raise ValueError("expected a site-owned Spot operation")
        if factories is None:
            try:factories=importlib.import_module("uwros_spot_operator").HANDLERS
            except ImportError as exc:raise PermissionError("no site operator registered") from exc
        factory=factories.get((key,route["sha256"]))
        if factory is None:raise PermissionError("site operator did not delegate this operation")
        self.handler=factory();self.route=route;self.api=api;self.armed=None;self.opened=False;self.finished=False
    def value(self,data):
        r=self.route
        if not data or data[0] or len(data)>MAX_FRAME:raise ValueError("invalid Spot operation frame")
        if r["transport"]!="grpc":return self.api._unframe(r["request"],data)
        if not r["stream"]:return protobuf(r["request"],r["version"]).FromString(bytes(data[1:]))
        if len(data)<2:raise ValueError("missing stream operation")
        op=data[1];item=stream_request(r,op)
        if (op==1)==self.opened or (op in (2,4) and self.finished):raise ValueError("invalid operator stream state")
        if not item and len(data)!=2:raise ValueError("unexpected stream body")
        return (op,protobuf(r["request"],r["version"]).FromString(bytes(data[2:])) if item else None)
    def arm_device_watchdog(self,data,deadline):
        if self.armed is not None or time.monotonic_ns()>=deadline:return False
        value=self.value(data)
        approval=self.handler.prepare(value,deadline)
        if approval is None:return False
        self.armed=(hashlib.sha256(data).digest(),deadline,approval,value)
        if time.monotonic_ns()>=deadline:self.safe_stop();return False
        return True
    def transact(self,data,deadline):
        grant=self.armed
        if grant is None or grant[:2]!=(hashlib.sha256(data).digest(),deadline) or time.monotonic_ns()>=deadline:
            raise PermissionError("operation lacks matching site approval")
        # Consume before calling the handler. A dropped reply cannot re-use an approval.
        self.armed=None
        try:
            reply=self.handler.execute(grant[2],grant[3],deadline)
            if time.monotonic_ns()>=deadline:raise TimeoutError("site operation expired")
            if self.route["stream"]:
                status,item=reply
                op=grant[3][0]
                if op==3 and status not in (1,2,3) or op!=3 and status not in (0,3):
                    raise ValueError("unexpected operator acknowledgement")
                if status==0:
                    if op==1:self.opened=True;self.finished=False
                    elif op==4:self.finished=True
                    elif op==5:self.opened=False
                if status==2:self.opened=False
                if status==1:return b"\0\1"+self.api.encode(self.route["response"],item)
                if status not in (0,2,3) or item is not None:raise ValueError("invalid operator stream result")
                return bytes((0,status))
            return b"\0"+self.api.encode(self.route["response"],reply)
        except BaseException:
            self.handler.cancel(grant[2]);raise
    def safe_stop(self):
        grant,self.armed=self.armed,None
        if grant is not None:self.handler.cancel(grant[2])
    def close(self):
        try:self.safe_stop()
        finally:self.handler.close()
