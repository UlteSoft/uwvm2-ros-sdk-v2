"""Read-only MELFA and KHI telemetry under the WROS ROS 2 module."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
_spec = importlib.util.spec_from_file_location("wros_ros2_wire", HERE.parents[1] / "agilex/agilex.py")
wire = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(wire)
ROUTES = json.loads((HERE / "routes.json").read_bytes())


class IndustrialROS2(wire.AgileX):
    """Use a selected release and its generated CDR1 record descriptions."""

    def __init__(self, version):
        if version not in ("melfa-ros2@1.0.0", "khi-ros2@1.0.0"):
            raise ValueError("select a specific industrial ROS 2 profile")
        super().__init__(version, HERE / "catalog.json")
        self._routes = ROUTES

    def read(self, topic, submit, *, token, packet_bytes=4096, frame_bytes=0):
        key = self.version + ":read:" + topic
        return self.exchange(key, None, submit, token=token, packet_bytes=packet_bytes,
                             frame_bytes=frame_bytes)


def verify_layout(api, name, load):
    """Check installed rosidl fields before opening a subscription to a real node."""
    cls = load(name)
    names = list(cls.get_fields_and_field_types())
    fields = api.records[name]["fields"]
    if names != [f[0] for f in fields] or len(cls.SLOT_TYPES) != len(fields):
        raise ValueError(f"installed fields differ for {name}")
    for slot, (field, expected, count, _) in zip(cls.SLOT_TYPES, fields):
        if count == -1:
            if type(slot).__name__ != "UnboundedSequence":
                raise ValueError(f"expected unbounded sequence at {name}.{field}")
            slot = slot.value_type
        if hasattr(slot, "namespaces"):
            actual = "/".join((*slot.namespaces, slot.name))
        elif type(slot).__name__ == "UnboundedString":
            actual = "string"
        else:
            actual = getattr(slot, "typename", None)
            actual = {"boolean": "bool", "float": "float32"}.get(actual, actual)
        if actual != expected:
            raise ValueError(f"installed type differs at {name}.{field}")
        if actual in api.records:
            verify_layout(api, actual, load)
    return cls
