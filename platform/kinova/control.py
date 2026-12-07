"""A commissioned ros2_control state or command interface claimed by the WrosDeployer site."""
import importlib, math, time
from kinova import HERE,Kinova,catalog
class Endpoint:
    def __init__(self,key,site=None):
        self.key=key;self.route=catalog(HERE/"routes.json")[key];self.info=self.route["native"]
        self.api=Kinova(self.route["version"]);self.typ=self.route["type"]
        self.claim=(site or importlib.import_module("uwros_kinova_site")).open_control_interface(key,self.route["sha256"],self.info["component"],self.info["interface"],self.info["direction"])
    def value(self,data):
        value=self.api._unframe(self.typ,data)["data"]
        if not math.isfinite(value):raise ValueError("non-finite ros2_control command")
        return value
    def arm_device_watchdog(self,data,deadline):
        return time.monotonic_ns()<deadline and self.claim.arm(self.value(data),deadline)
    def safe_stop(self):self.claim.stop()
    def transact(self,data,deadline):
        if time.monotonic_ns()>=deadline or not self.claim.authorize(self.key,deadline):raise PermissionError("inactive ros2_control claim")
        if self.route["role"]=="read":
            if data:raise ValueError("state read expects an empty request")
            result=b"\0"+self.api.encode(self.typ,{"data":self.claim.read(deadline)})
        else:
            self.claim.write(self.value(data),deadline);result=b""
        if time.monotonic_ns()>=deadline:raise TimeoutError("ros2_control deadline expired")
        return result
    def close(self):self.claim.close()
