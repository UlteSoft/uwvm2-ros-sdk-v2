"""Spot robot-side peer. Target selection, credentials and service registration belong to the site."""
import math
import os
import queue
import threading
import time
from contextlib import ExitStack
from pathlib import Path
from spot import MAX_FRAME, protobuf, stream_request

_END=object()

def remaining(deadline):
    t=(deadline-time.monotonic_ns())/1e9
    if t<=0:raise TimeoutError("Spot attachment request expired")
    return t

class GrpcEndpoint:
    def __init__(self,route,channel=None):
        if route["transport"] != "grpc" or route["policy"] == "operator":
            raise PermissionError("operator interface")
        self.route = route
        self.session = None
        with ExitStack() as resources:
            if channel is None:
                import bosdyn.client
                from bosdyn.client.directory import DirectoryClient
                sdk = bosdyn.client.create_standard_sdk("u2ros-wrosdeployer")
                robot = sdk.create_robot(os.environ["SPOT_ADDRESS"])
                # The context stops refresh threads and shutdown closes TLS channels.
                resources.callback(robot.shutdown)
                resources.enter_context(robot)
                token = Path(os.environ["SPOT_TOKEN_FILE"]).read_text().strip()
                robot.authenticate_with_token(token, timeout=None)
                directory = robot.ensure_client(DirectoryClient.default_service_name)
                service_type = route["endpoint"].split("/")[1]
                site_name = os.getenv("SPOT_SERVICE_NAME")
                matches = [entry for entry in directory.list(timeout=None)
                           if entry.type == service_type and (not site_name or entry.name == site_name)]
                if len(matches) != 1:
                    raise ValueError("expected exactly one matching Spot directory entry")
                channel = robot.ensure_secure_channel(matches[0].authority)
            self.channel = channel
            factories = (channel.unary_unary, channel.stream_unary, channel.unary_stream, channel.stream_stream)
            request = protobuf(route["request"],route["version"])
            response = protobuf(route["response"],route["version"])
            self.parse = request.FromString
            self.rpc = factories[route["stream"]](route["endpoint"],
                request_serializer=lambda value: value.SerializeToString(),
                response_deserializer=response.FromString)
            self.resources = resources.pop_all()

    def request(self,body):
        if not body or body[0] or len(body)>MAX_FRAME:raise ValueError("invalid Spot frame")
        if not self.route["stream"]:return 0,self.parse(bytes(body[1:]))
        if len(body)<2:raise ValueError("missing stream operation")
        op=body[1]
        if stream_request(self.route,op):return op,self.parse(bytes(body[2:]))
        if len(body)!=2:raise ValueError("unexpected control payload")
        return op,None

    def _close_session(self):
        s=self.session
        if s is None:return
        self.session=None
        s["stop"].set();s["call"].cancel()
        t=s["worker"]
        if t is not None:t.join(timeout=.5)

    def _open(self,msg):
        if self.session is not None:raise ValueError("stream already open")
        flags=self.route["stream"];writes=queue.Queue(1);reads=queue.Queue(1);stop=threading.Event()
        def requests():
            while not stop.is_set():
                try:value=writes.get(timeout=.05)
                except queue.Empty:continue
                if value is _END:return
                yield value
        # Stream lifetime is a site decision. close() cancels active RPCs.
        raw=os.environ.get("SPOT_STREAM_SECONDS")
        lifetime=None if raw is None else float(raw)
        if lifetime is not None and (not math.isfinite(lifetime) or lifetime<=0):
            raise ValueError("invalid site stream lifetime")
        if flags==1:call=self.rpc.future(requests(),timeout=lifetime)
        else:call=self.rpc(requests() if flags&1 else msg,timeout=lifetime)
        def offer(value):
            while not stop.is_set():
                try:reads.put(value,timeout=.05);return True
                except queue.Full:pass
            return False
        def receive():
            try:
                for item in (call if flags&2 else (call.result(),)):
                    if item.ByteSize()>MAX_FRAME-2:raise ValueError("Spot stream item too large")
                    if not offer(item):return
                offer(_END)
            except Exception as exc:offer(exc)
        t=threading.Thread(target=receive,name="u2ros-spot-stream",daemon=True)
        self.session=dict(call=call,stop=stop,writes=writes,reads=reads,worker=t,finished=False)
        t.start()

    def transact(self,body,deadline):
        wait=remaining(deadline);op,msg=self.request(body)
        if not op:
            value=self.rpc(msg,timeout=None if deadline==(1<<63)-1 else wait)
            if value.ByteSize()>MAX_FRAME-1:raise ValueError("Spot response too large")
            return b"\0"+value.SerializeToString()
        if op==1:self._open(msg);return b"\0\0"
        s=self.session
        if s is None:raise ValueError("no active stream")
        if op==5:self._close_session();return b"\0\0"
        if op in (2,4):
            if s["finished"]:raise ValueError("stream input is closed")
            try:s["writes"].put(msg if op==2 else _END,timeout=min(wait/2,.1))
            except queue.Full:return b"\0\3"
            if op==4:s["finished"]=True
            return b"\0\0"
        try:item=s["reads"].get(timeout=min(wait/2,.1))
        except queue.Empty:return b"\0\3"
        if item is _END:self._close_session();return b"\0\2"
        if isinstance(item,Exception):self._close_session();raise item
        return b"\0\1"+item.SerializeToString()

    def close(self):
        self._close_session()
        self.resources.close()
