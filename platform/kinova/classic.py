"""Typed JACO/MICO SDK calls through a WrosDeployer-owned, commissioned native library."""
from contextlib import ExitStack
import hashlib,importlib,os,stat,time
from kinova import HERE,Kinova,catalog

class Endpoint:
    def __init__(self,key,site=None):
        self.key=key;self.route=catalog(HERE/"routes.json")[key];self.api=Kinova(self.route["version"])
        native=self.route["native"];self.name=native["symbol"]
        spec=catalog(HERE/"classic_api.json")[self.api.release["source_ref"]][native["layer"]]
        self.spec=spec["functions"][self.name]
        self._assets=tuple(a["name"] for a in self.spec["arguments"] if a.get("asset"))
        self.lease=(site or importlib.import_module("uwros_kinova_site")).open_classic(key,self.route["sha256"],native["layer"],native["header_sha256"])
        if (self.lease.module.header_sha256,self.lease.module.inputs_sha256)!=(native["header_sha256"],spec["inputs_sha256"]):
            self.lease.close();raise ValueError("classic Kinova SDK header does not match this route")
    def request(self,data):
        return self.api._unframe(self.route["request"],data)
    def arm_device_watchdog(self,data,deadline):
        return time.monotonic_ns()<deadline and self.lease.arm(self.key,self.request(data),deadline)
    def safe_stop(self):self.lease.stop(self.key)
    def _invoke(self, args, deadline):
        library = self.lease.library
        if library.has_symbol(self.name):
            if time.monotonic_ns() >= deadline:
                raise TimeoutError("classic Kinova SDK deadline expired before invocation")
            return self.lease.module.invoke(library, self.name, args)
        adapter = self.lease.header_adapter(self.key, self.route["sha256"])
        if adapter is None:
            raise NotImplementedError("the installed vendor ELF needs a commissioned adapter for " + self.name)
        if time.monotonic_ns() >= deadline:
            raise TimeoutError("classic Kinova SDK deadline expired before invocation")
        return adapter(args, deadline)

    def _with_assets(self, args, deadline):
        with ExitStack() as stack:
            for name in self._assets:
                digest = bytes(args[name])
                asset = stack.enter_context(self.lease.open_verified_asset(digest))
                if not stat.S_ISREG(os.fstat(asset.fileno()).st_mode):
                    raise ValueError("a commissioned firmware artifact must be a regular file")
                dst = hashlib.sha256()
                asset.seek(0)
                for block in iter(lambda: asset.read(1 << 20), b""):
                    if time.monotonic_ns() >= deadline:
                        raise TimeoutError("firmware verification deadline")
                    dst.update(block)
                if dst.digest() != digest:
                    raise ValueError("firmware digest mismatch")
                asset.seek(0)
                args[name] = asset.fileno()
            return self._invoke(args, deadline)

    def transact(self, data, deadline):
        args = self.request(data)
        if time.monotonic_ns() >= deadline or not self.lease.authorize(self.key, args, deadline):
            raise PermissionError("inactive classic Kinova SDK grant")
        result = self._with_assets(args, deadline) if self._assets else self._invoke(args, deadline)
        if time.monotonic_ns() >= deadline:
            raise TimeoutError("classic Kinova SDK deadline expired")
        return b"\0" + self.api.encode(self.route["response"], result)

    def close(self):self.lease.close()
