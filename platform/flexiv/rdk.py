"""Call one deployed, digest-bound RDK method on an already provisioned site session."""
from functools import lru_cache
import importlib
import json
import math
import os
import time
from pathlib import Path
from flexiv import Flexiv, HERE, catalog
from rdk_values import Values


@lru_cache(maxsize=4)
def binding_file(name, inode, changed, size):
    return json.loads(Path(name).read_bytes())


def canonical(value):
    return json.dumps(value, sort_keys=True, ensure_ascii=False, separators=(",", ":"), allow_nan=False)


def arguments(text):
    def pairs(items):
        obj = dict(items)
        if len(items) != len(obj):
            raise ValueError("duplicate RDK argument key")
        return obj

    value = json.loads(text, object_pairs_hook=pairs)
    if not isinstance(value, list):
        raise ValueError("RDK arguments must be a JSON array")
    canonical(value)
    return value


def public_value(value):
    if value is None or isinstance(value, (str, bool, int, float)):
        return value
    if isinstance(value, (list, tuple)):
        return [public_value(v) for v in value]
    if isinstance(value, dict):
        return {str(getattr(k, "name", k)): public_value(v) for k, v in value.items()}
    if hasattr(value, "tolist"):
        return public_value(value.tolist())
    if hasattr(value, "name") and hasattr(value, "value"):
        return value.name
    raise TypeError("the site session must use its pinned RDK result adapter for this type")


def vector(values, size=None):
    if (not isinstance(values, (list, tuple)) or not 1 <= len(values) <= 64 or
            size is not None and len(values) != size or not all(math.isfinite(v) for v in values)):
        raise ValueError("invalid RDK command vector")
    return values


def command_args(kind, command):
    if kind == "JointPosition":
        q = vector(command["positions"])
        return q, vector(command["velocities"], len(q)), vector(command["accelerations"], len(q))
    if kind == "JointTorque":
        args = [vector(command["torques"]), command["enable_gravity_comp"], command["enable_soft_limits"]]
        if "friction_comp_scale" in command:
            scale = command["friction_comp_scale"]
            if not math.isfinite(scale) or not 0 <= scale <= 100:
                raise ValueError("friction compensation must be within 0..100 percent")
            args.append(scale)
        return args
    pose = vector(command["pose"], 7)
    if not math.isclose(sum(x*x for x in pose[3:]), 1., rel_tol=1e-3, abs_tol=1e-3):
        raise ValueError("Flexiv poses require a unit quaternion in w,x,y,z order")
    wrench = vector(command.get("max_wrench", command.get("wrench")), 6)
    return [pose, wrench] + [vector(command[k], 6) for k in ("velocity", "acceleration") if k in command]


class Endpoint:
    def __init__(self, key, session=None):
        self.route = catalog(HERE / "routes.json")[key]
        if self.route["transport"] != "flexiv-rdk":
            raise ValueError("a native RDK route is required")
        self.api = Flexiv(self.route["version"])
        self.native = self.route["native"]
        self.entry = session if session is not None else importlib.import_module("uwros_flexiv_site").open_session(
            self.route["sha256"], self.native["revision"])
        try:
            if self.entry.revision != self.native["revision"]:
                raise PermissionError("installed RDK differs from the selected interface revision")
            self.device = self.entry.device(self.native.get("owner", "Robot"))
            self.rt = None
            if self.native["kind"] in ("JointPosition", "JointTorque", "Cartesian") and hasattr(self.entry, "rt_handle"):
                self.rt = importlib.import_module("_flexiv_rdk_rt")
                if self.rt.revision() != self.native["revision"]:
                    raise PermissionError("native adapter does not match the pinned RDK")
                self.handle = self.entry.rt_handle()
            else:
                self.call = getattr(self.device, self.native["method"])
            self.allowed = set()
            self.values = Values(self.native["revision"], self.entry.rdk)
            if self.native["kind"] == "Method":
                configured = os.environ.get("FLEXIV_SITE_BINDINGS")
                rule = {}
                if configured:
                    st = os.stat(configured)
                    rule = binding_file(configured, st.st_ino, st.st_mtime_ns, st.st_size).get(key, {})
                if rule.get("contract_sha256") != self.route["sha256"]:
                    raise PermissionError("RDK method requires an exact site binding")
                self.allowed = {canonical(v) for v in rule.get("allowed_requests", []) if isinstance(v, list)}
        except BaseException:
            self.entry.close()
            raise

    def _checked(self, value):
        kind = self.native["kind"]
        if kind == "Method":
            args = arguments(value["arguments"])
            if canonical(args) not in self.allowed:
                raise PermissionError("unreviewed RDK method arguments")
            return args
        if kind == "States":
            return None
        grouped = self.native["grouped"]
        rows = value["commands"] if grouped else [value]
        groups = [r["group"] for r in rows]
        extended = "EXT_AXIS" in self.values.schema["enums"].get("JointGroup", [])
        accepted = ((3, 4) if kind == "Cartesian" else (3, 4, 5)) if extended else (2, 3, 4)
        if (not rows or len(groups) != len(set(groups)) or
                (any(n not in accepted for n in groups) if grouped else groups != [0]) or
                (2 in groups and len(groups) > 1)):
            raise ValueError("invalid or overlapping RDK command groups")
        return [(r["group"], command_args(kind, r)) for r in rows]

    def arm_device_watchdog(self, data, deadline):
        value = self.api._unframe(self.route["request"], data)
        self._checked(value)
        return self.entry.arm(self.route["endpoint"], value, deadline)

    def safe_stop(self):
        self.entry.stop(self.route["endpoint"])

    def transact(self, data, deadline):
        if deadline <= time.monotonic_ns():
            raise TimeoutError("expired Flexiv RDK call")
        kind = self.native["kind"]
        if kind == "States":
            if data:
                raise ValueError("state requests must be empty")
            if self.native["method"] == "getRobotStates":
                states = self.entry.rdk.RobotStates()
                self.call(states)
            else:
                states = self.call()
            def state(group, value):
                return {"group": group, **{k: public_value(getattr(value, k)) for k in self.native["fields"]}}
            if self.native["grouped"]:
                result = {"groups": [state(int(getattr(g,"value",g)), s) for g, s in states.items()]}
            else:
                result = state(0, states)
        else:
            arg = self.api._unframe(self.route["request"], data)
            values = self._checked(arg)
            if kind == "Method":
                owner, method = self.native["owner"], self.native["method"]
                if hasattr(self.entry, "arguments"):
                    typed, outputs = self.entry.arguments(owner, method, values), {}
                else:
                    typed, outputs = self.values.prepare(owner, method, values)
                answer = self.call(*typed)
                if outputs:
                    answer = next(iter(outputs.values())) if answer is None and len(outputs) == 1 else {"return": answer, "outputs": outputs}
                result = self.entry.result(owner, method, answer) if hasattr(self.entry, "result") else self.values.result(answer)
                result = {"value": canonical(result)}
            elif self.rt is not None:
                self.rt.stream(self.handle, {"JointPosition": 1, "JointTorque": 2, "Cartesian": 3}[kind], values, deadline)
            elif self.native["grouped"]:
                sdk = self.entry.rdk
                ctor = getattr(sdk, {"JointPosition": "RtJointPositionCmd", "JointTorque": "RtJointTorqueCmd", "Cartesian": "RtCartesianCmd"}[kind])
                self.call({sdk.JointGroup(g): ctor(*args) for g, args in values})
            else:
                self.call(*values[0][1])
        if time.monotonic_ns() >= deadline:
            raise TimeoutError("Flexiv RDK response expired")
        return b"\0"+self.api.encode(self.route["response"],result) if self.route["response"] else b""

    def close(self):
        self.entry.close()
