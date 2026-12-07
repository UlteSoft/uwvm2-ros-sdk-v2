"""Use the installed vendor Fast DDS channel from the trusted robot-side service."""
import ctypes as c
import os
from pathlib import Path

class VendorChannel:
    def __init__(self,route,*,_fixture=False):
        # Only the lab library implements a reversed data direction. The shipped library rejects it.
        path=os.environ.get("BOOSTER_DDS_LIBRARY") or str(Path(__file__).with_name("libbooster_channel.so"))
        self.lib=c.CDLL(path)
        self.lib.booster_open.argtypes=[c.c_char_p,c.c_char_p,c.c_uint,c.c_char_p,c.c_int]
        self.lib.booster_open.restype=c.c_void_p
        self.lib.booster_close.argtypes=[c.c_void_p];self.lib.booster_close.restype=None
        self.lib.booster_exchange.argtypes=[c.c_void_p,c.c_void_p,c.c_size_t,c.c_int64,c.POINTER(c.c_void_p),c.POINTER(c.c_size_t)]
        domain=int(os.environ.get("ROS_DOMAIN_ID","0"))
        if not 0<=domain<=232:raise ValueError("invalid DDS domain")
        self.handle=self.lib.booster_open(route["endpoint"].encode(),os.environ.get("BOOSTER_ROBOT_NAME","").encode(),
                                          domain,os.environ.get("BOOSTER_DDS_INTERFACE","").encode(),_fixture)
        if not self.handle:raise OSError("could not open the registered Booster DDS channel")
    def exchange(self,wire,deadline):
        data=c.c_void_p();size=c.c_size_t()
        error=self.lib.booster_exchange(self.handle,wire,len(wire),deadline,c.byref(data),c.byref(size))
        if error:raise OSError(error,os.strerror(error))
        return c.string_at(data,size.value) if size.value else b""
    def close(self):
        if self.handle:self.lib.booster_close(self.handle);self.handle=None

class VendorRpc:
    """A service handle permanently bound to the route's SDK channel and method."""
    def __init__(self, route):
        path = os.environ.get("BOOSTER_DDS_LIBRARY") or str(Path(__file__).with_name("libbooster_channel.so"))
        self.lib = c.CDLL(path)
        self.lib.booster_rpc_open.argtypes = [c.c_char_p,c.c_char_p,c.c_int64,c.c_uint,c.c_char_p]
        self.lib.booster_rpc_open.restype = c.c_void_p
        self.lib.booster_rpc_send.argtypes = [c.c_void_p,c.c_char_p,c.c_size_t,c.c_int64,c.POINTER(c.c_int64),
                                               c.POINTER(c.c_void_p),c.POINTER(c.c_size_t)]
        self.lib.booster_rpc_close.argtypes = [c.c_void_p]
        self.lib.booster_rpc_close.restype = None
        domain = int(os.environ.get("ROS_DOMAIN_ID","0"))
        if not 0 <= domain <= 232: raise ValueError("invalid DDS domain")
        self.handle = self.lib.booster_rpc_open(route["endpoint"].encode(),os.environ.get("BOOSTER_ROBOT_NAME","").encode(),
                                                route["method"],domain,os.environ.get("BOOSTER_DDS_INTERFACE","").encode())
        if not self.handle: raise OSError("could not open the registered Booster RPC channel")
    def call(self, body, deadline):
        payload = body.encode("utf-8")
        status, data, size = c.c_int64(), c.c_void_p(), c.c_size_t()
        error = self.lib.booster_rpc_send(self.handle,payload,len(payload),deadline,c.byref(status),c.byref(data),c.byref(size))
        if error: raise OSError(error,os.strerror(error))
        body = c.string_at(data,size.value).decode("utf-8") if size.value else ""
        return {"msg":{"status":status.value,"body":body}}
    def close(self):
        if self.handle:
            self.lib.booster_rpc_close(self.handle)
            self.handle = None
