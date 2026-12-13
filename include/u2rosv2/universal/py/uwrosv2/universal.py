"""Universal high-level u2rosv2 SDK: complete contract registry, LE wire codec, ROS 1, ROS 2 XCDRv1, SE(3) TF2, and 23 domain facades."""
import importlib
import struct

_S_U32_LE = struct.Struct("<I")
_S_U32_BE = struct.Struct(">I")
_S_I32_LE = struct.Struct("<i")
_S_I32_BE = struct.Struct(">i")
_S_U64_LE = struct.Struct("<Q")
_S_I64_LE = struct.Struct("<q")
_S_F64_LE = struct.Struct("<d")
_S_2Q_LE = struct.Struct("<2Q")
_S_2Q_BE = struct.Struct(">2Q")
_S_2Q_I64 = struct.Struct("<2Qq")
_S_6Q = struct.Struct("<6Q")
_S_4Q = struct.Struct("<4Q")
_S_2I64_LE = struct.Struct("<2q")
_S_2I64_BE = struct.Struct(">2q")
_S_I64_BE = struct.Struct(">q")
_S_TIME_LE = struct.Struct("<iI")
_S_TIME_BE = struct.Struct(">iI")
_S_HDR_ROS1 = struct.Struct("<IiII")
_S_HDR_CDR_LE = struct.Struct("<iII")
_S_HDR_CDR_BE = struct.Struct(">iII")
_S_POSE_LE = struct.Struct("<7d")
_S_POSE_BE = struct.Struct(">7d")
_S_TWIST_LE = struct.Struct("<6d")
_S_TWIST_BE = struct.Struct(">6d")
_S_BOOL_RESP = struct.Struct("<BI")
_S_CDR_BOOL_RESP_LE = struct.Struct("<B3xI")
_S_CDR_BOOL_RESP_BE = struct.Struct(">B3xI")

DOMAIN_COUNT = 38
OPERATION_COUNT = 163
STATUS_COUNT = 12
SCHEMA_COUNT = 87

DOMAINS = ('action', 'artifact', 'bridge', 'buffer', 'capability', 'clock', 'communication', 'context', 'control', 'device', 'diagnostic', 'driver', 'event', 'graph', 'guard', 'lifecycle', 'log', 'media', 'model', 'module_call', 'modules', 'node', 'parameter', 'permission', 'proposal', 'qos', 'recording', 'replay', 'request', 'resource', 'sensor', 'service', 'timer', 'topic', 'transform', 'types', 'vm', 'wait')
OPERATIONS = ('abi', 'action.cancel', 'action.cancel.set', 'action.describe', 'action.open', 'action.respond', 'action.submit', 'action.take', 'artifact.abort', 'artifact.append', 'artifact.begin', 'artifact.commit', 'artifact.describe', 'artifact.open', 'artifact.publish', 'artifact.read', 'artifact.receipt', 'artifact.remove', 'artifact.status', 'bridge.create', 'bridge.describe', 'bridge.start', 'bridge.stop', 'buffer.create', 'buffer.describe', 'buffer.read', 'buffer.seal', 'buffer.write', 'capability.close', 'capability.open', 'capability.revoke', 'clock.create', 'clock.read', 'clock.update', 'communication.open.cancel', 'communication.open.take', 'context.describe', 'context.open', 'context.shutdown', 'control.open', 'control.result', 'control.sample', 'control.stop', 'control.submit', 'device.describe', 'device.open', 'device.result', 'device.stop', 'device.submit', 'diagnostic.read', 'driver.connect', 'driver.describe', 'driver.disconnect', 'driver.result', 'driver.submit', 'event.stream.close', 'event.stream.open', 'event.stream.poll', 'graph.snapshot', 'graph.watch', 'guard.create', 'guard.take', 'guard.trigger', 'lifecycle.open', 'lifecycle.respond', 'lifecycle.state', 'lifecycle.submit', 'lifecycle.take', 'lifecycle.transitions', 'log.emit', 'media.close', 'media.open', 'media.submit', 'media.take', 'model.cancel', 'model.describe', 'model.open', 'model.submit', 'model.take', 'module.call.acknowledge', 'module.call.cancel', 'module.call.respond', 'module.call.result', 'module.call.submit', 'module.call.take', 'module.describe', 'module.exports', 'module.group', 'module.importers', 'module.imports', 'module.permission.report', 'node.describe', 'node.open', 'parameter.declare', 'parameter.describe', 'parameter.exists', 'parameter.get', 'parameter.list', 'parameter.open', 'parameter.respond', 'parameter.search', 'parameter.set', 'parameter.set.atomic', 'parameter.take', 'parameter.undeclare', 'permission.report', 'proposal.accept', 'proposal.capture', 'proposal.publish', 'proposal.read', 'qos.acknowledgements.wait', 'qos.describe', 'qos.liveliness.assert', 'recording.append', 'recording.checkpoint', 'recording.open', 'recording.stop', 'replay.open', 'replay.read', 'replay.seek', 'request.describe', 'request.release', 'resource.close', 'sensor.describe', 'sensor.open', 'sensor.take', 'service.abandon', 'service.acknowledge', 'service.available', 'service.describe', 'service.open', 'service.release', 'service.reserve', 'service.respond', 'service.submit', 'service.take', 'timer.cancel', 'timer.create', 'timer.reset', 'timer.take', 'topic.acknowledge', 'topic.describe', 'topic.open', 'topic.publish', 'topic.release', 'topic.reserve', 'topic.take', 'transform.available', 'transform.cancel', 'transform.clear', 'transform.lookup', 'transform.open', 'transform.publish', 'transform.submit', 'transform.take', 'transform.velocity', 'type.describe', 'vm.describe', 'wait.acknowledge', 'wait.add', 'wait.create', 'wait.poll', 'wait.remove')
SCHEMAS = ('action_cancel_item', 'action_cancel_response', 'action_cancel_selection', 'action_endpoint_state', 'action_event', 'action_goal_info', 'action_response', 'artifact_commit', 'artifact_member', 'bridge_binding', 'bridge_description', 'bridge_request', 'buffer_layout', 'buffer_ref', 'capacity', 'command', 'communication_creation_receipt', 'component_binding', 'component_description', 'component_request', 'control_opening', 'control_source', 'controller_ref', 'cycle_sample', 'delivery', 'delivery_reservation', 'device_description', 'diagnostic_counter', 'diagnostic_page', 'endpoint_info', 'endpoint_qos_profile', 'endpoint_request', 'event_record', 'execution_evidence', 'goal', 'inference', 'lifecycle_state', 'log_location', 'log_receipt', 'log_stamp', 'media_delivery', 'media_frame', 'media_plane', 'message', 'metadata', 'numeric_range', 'object_info', 'object_ref', 'observation', 'page', 'parameter_decision', 'parameter_descriptor', 'parameter_event', 'parameter_item', 'parameter_transaction', 'parameter_value', 'permission_page', 'permission_row', 'profile', 'proposal', 'proposal_capture_source', 'proposal_captured_buffer', 'provider_feature', 'qos_info', 'quaternion', 'ready_record', 'receipt', 'recording_buffer_item', 'recording_item', 'recording_message', 'recording_object', 'recording_receipt', 'replay_item', 'request_key', 'reservation_ref', 'resource_ref', 'sensor_state', 'source_ref', 'stamp', 'transform', 'transform_query', 'transition', 'vector', 'velocity', 'velocity_query', 'version_ref', 'watchdog_description')
_DOMAIN_SET = frozenset(DOMAINS)
_OP_SET = frozenset(OPERATIONS)
_SCHEMA_SET = frozenset(SCHEMAS)
STATUS_NAMES = {0: 'success', 5: 'io', 9: 'bad_handle', 11: 'again', 12: 'no_memory', 13: 'denied', 17: 'conflict', 22: 'invalid', 90: 'too_large', 95: 'unsupported', 110: 'timeout', 125: 'cancelled'}
DOMAIN_OPS: dict[str, tuple[str, ...]] = {
    'action': ('action.cancel', 'action.cancel.set', 'action.describe', 'action.open', 'action.respond', 'action.submit', 'action.take'),
    'artifact': ('artifact.abort', 'artifact.append', 'artifact.begin', 'artifact.commit', 'artifact.describe', 'artifact.open', 'artifact.publish', 'artifact.read', 'artifact.receipt', 'artifact.remove', 'artifact.status'),
    'bridge': ('bridge.create', 'bridge.describe', 'bridge.start', 'bridge.stop'),
    'buffer': ('buffer.create', 'buffer.describe', 'buffer.read', 'buffer.seal', 'buffer.write'),
    'capability': ('abi', 'capability.close', 'capability.open', 'capability.revoke'),
    'clock': ('clock.create', 'clock.read', 'clock.update'),
    'communication': ('communication.open.cancel', 'communication.open.take'),
    'context': ('context.describe', 'context.open', 'context.shutdown'),
    'control': ('control.open', 'control.result', 'control.sample', 'control.stop', 'control.submit'),
    'device': ('device.describe', 'device.open', 'device.result', 'device.stop', 'device.submit'),
    'diagnostic': ('diagnostic.read',),
    'driver': ('driver.connect', 'driver.describe', 'driver.disconnect', 'driver.result', 'driver.submit'),
    'event': ('event.stream.close', 'event.stream.open', 'event.stream.poll'),
    'graph': ('graph.snapshot', 'graph.watch'),
    'guard': ('guard.create', 'guard.take', 'guard.trigger'),
    'lifecycle': ('lifecycle.open', 'lifecycle.respond', 'lifecycle.state', 'lifecycle.submit', 'lifecycle.take', 'lifecycle.transitions'),
    'log': ('log.emit',),
    'media': ('media.close', 'media.open', 'media.submit', 'media.take'),
    'model': ('model.cancel', 'model.describe', 'model.open', 'model.submit', 'model.take'),
    'module_call': ('module.call.acknowledge', 'module.call.cancel', 'module.call.respond', 'module.call.result', 'module.call.submit', 'module.call.take'),
    'modules': ('module.describe', 'module.exports', 'module.group', 'module.importers', 'module.imports', 'module.permission.report'),
    'node': ('node.describe', 'node.open'),
    'parameter': ('parameter.declare', 'parameter.describe', 'parameter.exists', 'parameter.get', 'parameter.list', 'parameter.open', 'parameter.respond', 'parameter.search', 'parameter.set', 'parameter.set.atomic', 'parameter.take', 'parameter.undeclare'),
    'permission': ('permission.report',),
    'proposal': ('proposal.accept', 'proposal.capture', 'proposal.publish', 'proposal.read'),
    'qos': ('qos.acknowledgements.wait', 'qos.describe', 'qos.liveliness.assert'),
    'recording': ('recording.append', 'recording.checkpoint', 'recording.open', 'recording.stop'),
    'replay': ('replay.open', 'replay.read', 'replay.seek'),
    'request': ('request.describe', 'request.release'),
    'resource': ('resource.close',),
    'sensor': ('sensor.describe', 'sensor.open', 'sensor.take'),
    'service': ('service.abandon', 'service.acknowledge', 'service.available', 'service.describe', 'service.open', 'service.release', 'service.reserve', 'service.respond', 'service.submit', 'service.take'),
    'timer': ('timer.cancel', 'timer.create', 'timer.reset', 'timer.take'),
    'topic': ('topic.acknowledge', 'topic.describe', 'topic.open', 'topic.publish', 'topic.release', 'topic.reserve', 'topic.take'),
    'transform': ('transform.available', 'transform.cancel', 'transform.clear', 'transform.lookup', 'transform.open', 'transform.publish', 'transform.submit', 'transform.take', 'transform.velocity'),
    'types': ('type.describe',),
    'vm': ('vm.describe',),
    'wait': ('wait.acknowledge', 'wait.add', 'wait.create', 'wait.poll', 'wait.remove')
}
SCHEMA_FIELD_COUNTS: dict[str, int] = {'action_cancel_item': 5, 'action_cancel_response': 1, 'action_cancel_selection': 1, 'action_endpoint_state': 9, 'action_event': 4, 'action_goal_info': 9, 'action_response': 5, 'artifact_commit': 5, 'artifact_member': 3, 'bridge_binding': 3, 'bridge_description': 8, 'bridge_request': 2, 'buffer_layout': 7, 'buffer_ref': 2, 'capacity': 3, 'command': 9, 'communication_creation_receipt': 6, 'component_binding': 2, 'component_description': 10, 'component_request': 4, 'control_opening': 4, 'control_source': 3, 'controller_ref': 2, 'cycle_sample': 8, 'delivery': 4, 'delivery_reservation': 6, 'device_description': 13, 'diagnostic_counter': 4, 'diagnostic_page': 3, 'endpoint_info': 7, 'endpoint_qos_profile': 2, 'endpoint_request': 7, 'event_record': 7, 'execution_evidence': 5, 'goal': 2, 'inference': 7, 'lifecycle_state': 3, 'log_location': 3, 'log_receipt': 6, 'log_stamp': 3, 'media_delivery': 5, 'media_frame': 8, 'media_plane': 4, 'message': 3, 'metadata': 7, 'numeric_range': 2, 'object_info': 7, 'object_ref': 3, 'observation': 5, 'page': 3, 'parameter_decision': 3, 'parameter_descriptor': 7, 'parameter_event': 6, 'parameter_item': 2, 'parameter_transaction': 4, 'parameter_value': 13, 'permission_page': 5, 'permission_row': 4, 'profile': 2, 'proposal': 5, 'proposal_capture_source': 4, 'proposal_captured_buffer': 2, 'provider_feature': 3, 'qos_info': 3, 'quaternion': 4, 'ready_record': 4, 'receipt': 5, 'recording_buffer_item': 8, 'recording_item': 4, 'recording_message': 5, 'recording_object': 4, 'recording_receipt': 6, 'replay_item': 4, 'request_key': 2, 'reservation_ref': 4, 'resource_ref': 2, 'sensor_state': 26, 'source_ref': 2, 'stamp': 3, 'transform': 6, 'transform_query': 5, 'transition': 4, 'vector': 3, 'velocity': 4, 'velocity_query': 7, 'version_ref': 3, 'watchdog_description': 7}


def has_domain(name: str) -> bool:
    return name in _DOMAIN_SET


def has_operation(name: str) -> bool:
    return name in _OP_SET


def has_schema(name: str) -> bool:
    return name in _SCHEMA_SET


def status_name(code: int) -> str:
    return STATUS_NAMES.get(code, "unknown")


def domain_op_count(name: str) -> int:
    return len(DOMAIN_OPS.get(name, ()))


def domain_operations(name: str) -> tuple[str, ...]:
    return DOMAIN_OPS.get(name, ())


def schema_field_count(name: str) -> int:
    return SCHEMA_FIELD_COUNTS.get(name, 0)


def _domain_module(domain: str):
    pkg = __package__ or "uwrosv2"
    mod = domain.replace("-", "_")
    return importlib.import_module("." + mod, pkg)


class _DomainsNamespace:
    """Categorized access to all 38 universal u2rosv2 domain modules."""
    @property
    def action(self):
        return _domain_module('action')
    @property
    def artifact(self):
        return _domain_module('artifact')
    @property
    def bridge(self):
        return _domain_module('bridge')
    @property
    def buffer(self):
        return _domain_module('buffer')
    @property
    def capability(self):
        return _domain_module('capability')
    @property
    def clock(self):
        return _domain_module('clock')
    @property
    def communication(self):
        return _domain_module('communication')
    @property
    def context(self):
        return _domain_module('context')
    @property
    def control(self):
        return _domain_module('control')
    @property
    def device(self):
        return _domain_module('device')
    @property
    def diagnostic(self):
        return _domain_module('diagnostic')
    @property
    def driver(self):
        return _domain_module('driver')
    @property
    def event(self):
        return _domain_module('event')
    @property
    def graph(self):
        return _domain_module('graph')
    @property
    def guard(self):
        return _domain_module('guard')
    @property
    def lifecycle(self):
        return _domain_module('lifecycle')
    @property
    def log(self):
        return _domain_module('log')
    @property
    def media(self):
        return _domain_module('media')
    @property
    def model(self):
        return _domain_module('model')
    @property
    def module_call(self):
        return _domain_module('module_call')
    @property
    def modules(self):
        return _domain_module('modules')
    @property
    def node(self):
        return _domain_module('node')
    @property
    def parameter(self):
        return _domain_module('parameter')
    @property
    def permission(self):
        return _domain_module('permission')
    @property
    def proposal(self):
        return _domain_module('proposal')
    @property
    def qos(self):
        return _domain_module('qos')
    @property
    def recording(self):
        return _domain_module('recording')
    @property
    def replay(self):
        return _domain_module('replay')
    @property
    def request(self):
        return _domain_module('request')
    @property
    def resource(self):
        return _domain_module('resource')
    @property
    def sensor(self):
        return _domain_module('sensor')
    @property
    def service(self):
        return _domain_module('service')
    @property
    def timer(self):
        return _domain_module('timer')
    @property
    def topic(self):
        return _domain_module('topic')
    @property
    def transform(self):
        return _domain_module('transform')
    @property
    def types(self):
        return _domain_module('types')
    @property
    def vm(self):
        return _domain_module('vm')
    @property
    def wait(self):
        return _domain_module('wait')

    def __getattr__(self, name: str):
        cand = name.replace("_", "-")
        if has_domain(name):
            return _domain_module(name)
        if has_domain(cand):
            return _domain_module(cand)
        raise AttributeError(f"unknown domain: {name!r}")


Domains = _DomainsNamespace()


class CapabilityOwner:
    """Scoped owner for an opened capability handle."""

    def __init__(self, cap: int = 0) -> None:
        self.cap = int(cap)

    @property
    def is_open(self) -> bool:
        return self.cap != 0

    def release(self) -> int:
        c = self.cap
        self.cap = 0
        return c

    def close(self) -> int:
        c = self.cap
        self.cap = 0
        if c == 0:
            return 0
        return _domain_module("capability").close_record(c)

    def __enter__(self) -> "CapabilityOwner":
        return self

    def __exit__(self, _exc_type, _exc, _tb) -> None:
        self.close()


class RequestKey:
    def __init__(self, session: int = 0, sequence: int = 0) -> None:
        self.session = int(session)
        self.sequence = int(sequence)

    def encode(self) -> bytes:
        return struct.pack("<2Q", self.session, self.sequence)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "RequestKey":
        if len(buf) != 16:
            raise ValueError("bad RequestKey length")
        return cls(*struct.unpack("<2Q", buf))

    unpack = decode


class Stamp:
    def __init__(self, clock: int = 0, epoch: int = 0, nanoseconds: int = 0) -> None:
        self.clock = int(clock)
        self.epoch = int(epoch)
        self.nanoseconds = int(nanoseconds)

    def encode(self) -> bytes:
        return struct.pack("<2Qq", self.clock, self.epoch, self.nanoseconds)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "Stamp":
        if len(buf) != 24:
            raise ValueError("bad Stamp length")
        return cls(*struct.unpack("<2Qq", buf))

    unpack = decode


class CreationReceipt:
    def __init__(
        self,
        key: int = 0,
        request: int = 0,
        state: int = 0,
        status: int = 0,
        effect: int = 0,
        cleanup_debt: int = 0,
    ) -> None:
        self.key = int(key)
        self.request = int(request)
        self.state = int(state)
        self.status = int(status)
        self.effect = int(effect)
        self.cleanup_debt = 1 if cleanup_debt else 0

    def encode(self) -> bytes:
        return struct.pack(
            "<6Q",
            self.key,
            self.request,
            self.state,
            self.status,
            self.effect,
            1 if self.cleanup_debt else 0,
        )

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "CreationReceipt":
        if len(buf) != 48:
            raise ValueError("bad CreationReceipt length")
        return cls(*struct.unpack("<6Q", buf))

    unpack = decode


class ReservationRef:
    def __init__(self, endpoint: int = 0, generation: int = 0, sequence: int = 0, nonce: int = 0) -> None:
        self.endpoint = int(endpoint)
        self.generation = int(generation)
        self.sequence = int(sequence)
        self.nonce = int(nonce)

    def encode(self) -> bytes:
        return struct.pack("<4Q", self.endpoint, self.generation, self.sequence, self.nonce)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "ReservationRef":
        if len(buf) != 32:
            raise ValueError("bad ReservationRef length")
        return cls(*struct.unpack("<4Q", buf))

    unpack = decode


class ReadyRecord:
    def __init__(self, source: int = 0, token: int = 0, events: int = 0, sequence: int = 0) -> None:
        self.source = int(source)
        self.token = int(token)
        self.events = int(events)
        self.sequence = int(sequence)

    def encode(self) -> bytes:
        return struct.pack("<4Q", self.source, self.token, self.events, self.sequence)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "ReadyRecord":
        if len(buf) != 32:
            raise ValueError("bad ReadyRecord length")
        return cls(*struct.unpack("<4Q", buf))

    unpack = decode


class WireWriter:
    def __init__(self) -> None:
        self._buf = bytearray()

    def write_u32(self, v: int) -> None:
        self._buf.extend(_S_U32_LE.pack(v))

    def write_i32(self, v: int) -> None:
        self._buf.extend(_S_I32_LE.pack(v))

    def write_u64(self, v: int) -> None:
        self._buf.extend(_S_U64_LE.pack(v))

    def write_i64(self, v: int) -> None:
        self._buf.extend(_S_I64_LE.pack(v))

    def write_f64(self, v: float) -> None:
        self._buf.extend(_S_F64_LE.pack(v))

    def write_blob(self, b: bytes) -> None:
        self.write_u64(len(b))
        self._buf.extend(b)

    def write_text(self, s: str) -> None:
        self.write_blob(s.encode("utf-8"))

    def bytes(self) -> bytes:
        return bytes(self._buf)


class WireReader:
    def __init__(self, data: bytes) -> None:
        self._mv = memoryview(data)
        self._pos = 0

    def read_u32(self) -> int:
        if len(self._mv) - self._pos < 4:
            raise ValueError("truncated u32")
        v = _S_U32_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 4
        return v

    def read_i32(self) -> int:
        if len(self._mv) - self._pos < 4:
            raise ValueError("truncated i32")
        v = _S_I32_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 4
        return v

    def read_u64(self) -> int:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated u64")
        v = _S_U64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_i64(self) -> int:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated i64")
        v = _S_I64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_f64(self) -> float:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated f64")
        v = _S_F64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_blob(self) -> bytes:
        saved = self._pos
        n = self.read_u64()
        if n > len(self._mv) - self._pos:
            self._pos = saved
            raise ValueError("truncated blob")
        b = bytes(self._mv[self._pos:self._pos + n])
        self._pos += n
        return b

    def read_text(self) -> str:
        saved = self._pos
        try:
            return self.read_blob().decode("utf-8")
        except Exception:
            self._pos = saved
            raise

    @property
    def complete(self) -> bool:
        return self._pos == len(self._mv)


def tf2_compose(a_pos, a_quat, b_pos, b_quat):
    px, py, pz = float(b_pos[0]), float(b_pos[1]), float(b_pos[2])
    ax, ay, az, aw = float(a_quat[0]), float(a_quat[1]), float(a_quat[2]), float(a_quat[3])
    cx = ay * pz - az * py + aw * px
    cy = az * px - ax * pz + aw * py
    cz = ax * py - ay * px + aw * pz
    bx, by, bz, bw = float(b_quat[0]), float(b_quat[1]), float(b_quat[2]), float(b_quat[3])
    return (
        (float(a_pos[0]) + px + 2.0 * (ay * cz - az * cy),
         float(a_pos[1]) + py + 2.0 * (az * cx - ax * cz),
         float(a_pos[2]) + pz + 2.0 * (ax * cy - ay * cx)),
        (aw * bx + ax * bw + ay * bz - az * by,
         aw * by - ax * bz + ay * bw + az * bx,
         aw * bz + ax * by - ay * bx + az * bw,
         aw * bw - ax * bx - ay * by - az * bz),
    )


class Ros1Codec:
    @staticmethod
    def encode_string(s: str) -> bytes:
        b = s.encode("utf-8")
        return _S_U32_LE.pack(len(b)) + b

    @staticmethod
    def decode_string(buf: bytes) -> str:
        if len(buf) < 4:
            raise ValueError("truncated ROS1 String")
        (n,) = _S_U32_LE.unpack_from(buf, 0)
        if n != len(buf) - 4:
            raise ValueError("length mismatch")
        return bytes(buf[4:]).decode("utf-8")

    @staticmethod
    def encode_time(sec: int, nsec: int) -> bytes:
        return _S_TIME_LE.pack(sec, nsec)

    @staticmethod
    def decode_time(buf: bytes):
        if len(buf) != 8:
            raise ValueError("bad Time size")
        return _S_TIME_LE.unpack(buf)

    @staticmethod
    def encode_header(seq: int, sec: int, nsec: int, frame_id: str) -> bytes:
        f = frame_id.encode("utf-8")
        return _S_HDR_ROS1.pack(seq, sec, nsec, len(f)) + f

    @staticmethod
    def decode_header(buf: bytes):
        if len(buf) < 16:
            raise ValueError("truncated Header")
        seq, sec, nsec, n = _S_HDR_ROS1.unpack_from(buf, 0)
        if n != len(buf) - 16:
            raise ValueError("length mismatch")
        return seq, sec, nsec, bytes(buf[16:]).decode("utf-8")

    @staticmethod
    def encode_pose(pos, quat) -> bytes:
        return _S_POSE_LE.pack(pos[0], pos[1], pos[2], quat[0], quat[1], quat[2], quat[3])

    @staticmethod
    def decode_pose(buf: bytes):
        if len(buf) != 56:
            raise ValueError("bad Pose size")
        v = _S_POSE_LE.unpack(buf)
        return v[:3], v[3:]

    @staticmethod
    def encode_twist(lin, ang) -> bytes:
        return _S_TWIST_LE.pack(lin[0], lin[1], lin[2], ang[0], ang[1], ang[2])

    @staticmethod
    def decode_twist(buf: bytes):
        if len(buf) != 48:
            raise ValueError("bad Twist size")
        v = _S_TWIST_LE.unpack(buf)
        return v[:3], v[3:]

    @staticmethod
    def encode_set_bool_req(data: bool) -> bytes:
        return b"\x01" if data else b"\x00"

    @staticmethod
    def decode_set_bool_req(buf: bytes) -> bool:
        if len(buf) != 1 or buf[0] > 1:
            raise ValueError("bad SetBoolReq")
        return buf[0] != 0

    @staticmethod
    def encode_set_bool_resp(success: bool, message: str) -> bytes:
        m = message.encode("utf-8")
        return _S_BOOL_RESP.pack(1 if success else 0, len(m)) + m

    @staticmethod
    def decode_set_bool_resp(buf: bytes):
        if len(buf) < 5 or buf[0] > 1:
            raise ValueError("bad SetBoolResp")
        ok, n = _S_BOOL_RESP.unpack_from(buf, 0)
        if n != len(buf) - 5:
            raise ValueError("length mismatch")
        return ok != 0, bytes(buf[5:]).decode("utf-8")

    @staticmethod
    def encode_add_two_ints_req(a: int, b: int) -> bytes:
        return _S_2I64_LE.pack(a, b)

    @staticmethod
    def decode_add_two_ints_req(buf: bytes):
        if len(buf) != 16:
            raise ValueError("bad AddTwoIntsReq")
        return _S_2I64_LE.unpack(buf)

    @staticmethod
    def encode_add_two_ints_resp(s: int) -> bytes:
        return _S_I64_LE.pack(s)

    @staticmethod
    def decode_add_two_ints_resp(buf: bytes) -> int:
        if len(buf) != 8:
            raise ValueError("bad AddTwoIntsResp")
        return _S_I64_LE.unpack(buf)[0]


class Cdr1Codec:
    @staticmethod
    def _hdr(buf: bytes) -> bool:
        if len(buf) < 4 or buf[0] != 0 or buf[1] > 1 or buf[2] != 0 or buf[3] > 3:
            raise ValueError("invalid XCDRv1 encapsulation header")
        return buf[1] == 0

    @staticmethod
    def _hdr_fixed(buf: bytes) -> bool:
        if len(buf) < 4 or buf[0] != 0 or buf[1] > 1 or buf[2] != 0 or buf[3] != 0:
            raise ValueError("invalid fixed XCDRv1 encapsulation header")
        return buf[1] == 0

    @staticmethod
    def _check_tail(tail: int, end: int, total: int) -> None:
        left = total - end
        exp_tail = (4 - ((end - 4) & 3)) & 3
        if left > 3 or tail != left or (tail != 0 and tail != exp_tail):
            raise ValueError("bad XCDRv1 trailing alignment padding")

    @staticmethod
    def _enc(be: bool) -> bytes:
        return b"\x00\x00\x00\x00" if be else b"\x00\x01\x00\x00"

    @classmethod
    def encode_string(cls, s: str, *, big_endian: bool = False) -> bytes:
        b = s.encode("utf-8")
        if b"\x00" in b:
            raise ValueError("interior NUL forbidden in XCDRv1 string")
        return cls._enc(big_endian) + (_S_U32_BE if big_endian else _S_U32_LE).pack(len(b) + 1) + b + b"\x00"

    @classmethod
    def decode_string(cls, buf: bytes) -> str:
        be = cls._hdr(buf)
        if len(buf) < 9:
            raise ValueError("truncated XCDRv1 String")
        (n,) = (_S_U32_BE if be else _S_U32_LE).unpack_from(buf, 4)
        end = 8 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 String")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[8:end - 1])
        if b"\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 String")
        return raw.decode("utf-8")

    @classmethod
    def encode_time(cls, sec: int, nsec: int, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_TIME_BE if big_endian else _S_TIME_LE).pack(sec, nsec)

    @classmethod
    def decode_time(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 12:
            raise ValueError("bad XCDRv1 Time")
        return (_S_TIME_BE if be else _S_TIME_LE).unpack_from(buf, 4)

    @classmethod
    def encode_header(cls, sec: int, nsec: int, frame_id: str, *, big_endian: bool = False) -> bytes:
        f = frame_id.encode("utf-8")
        if b"\x00" in f:
            raise ValueError("interior NUL forbidden in XCDRv1 Header frame_id")
        return cls._enc(big_endian) + (_S_HDR_CDR_BE if big_endian else _S_HDR_CDR_LE).pack(sec, nsec, len(f) + 1) + f + b"\x00"

    @classmethod
    def decode_header(cls, buf: bytes):
        be = cls._hdr(buf)
        if len(buf) < 17:
            raise ValueError("truncated XCDRv1 Header")
        sec, nsec, n = (_S_HDR_CDR_BE if be else _S_HDR_CDR_LE).unpack_from(buf, 4)
        end = 16 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 Header")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[16:end - 1])
        if b"\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 Header")
        return sec, nsec, raw.decode("utf-8")

    @classmethod
    def encode_pose(cls, pos, quat, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_POSE_BE if big_endian else _S_POSE_LE).pack(pos[0], pos[1], pos[2], quat[0], quat[1], quat[2], quat[3])

    @classmethod
    def decode_pose(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 60:
            raise ValueError("bad XCDRv1 Pose")
        v = (_S_POSE_BE if be else _S_POSE_LE).unpack_from(buf, 4)
        return v[:3], v[3:]

    @classmethod
    def encode_twist(cls, lin, ang, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_TWIST_BE if big_endian else _S_TWIST_LE).pack(lin[0], lin[1], lin[2], ang[0], ang[1], ang[2])

    @classmethod
    def decode_twist(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 52:
            raise ValueError("bad XCDRv1 Twist")
        v = (_S_TWIST_BE if be else _S_TWIST_LE).unpack_from(buf, 4)
        return v[:3], v[3:]

    @classmethod
    def encode_set_bool_req(cls, data: bool, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (b"\x01\x00\x00\x00" if data else b"\x00\x00\x00\x00")

    @classmethod
    def decode_set_bool_req(cls, buf: bytes) -> bool:
        cls._hdr(buf)
        ok = (len(buf) == 5 and buf[3] == 0) or (len(buf) == 8 and buf[3] in (0, 3) and buf[5] == 0 and buf[6] == 0 and buf[7] == 0)
        if not ok or buf[4] > 1:
            raise ValueError("bad XCDRv1 SetBoolReq")
        return buf[4] != 0

    @classmethod
    def encode_set_bool_resp(cls, success: bool, message: str, *, big_endian: bool = False) -> bytes:
        m = message.encode("utf-8")
        if b"\x00" in m:
            raise ValueError("interior NUL forbidden in XCDRv1 SetBoolResp")
        return cls._enc(big_endian) + (_S_CDR_BOOL_RESP_BE if big_endian else _S_CDR_BOOL_RESP_LE).pack(1 if success else 0, len(m) + 1) + m + b"\x00"

    @classmethod
    def decode_set_bool_resp(cls, buf: bytes):
        be = cls._hdr(buf)
        if len(buf) < 13 or buf[4] > 1 or buf[5] != 0 or buf[6] != 0 or buf[7] != 0:
            raise ValueError("bad XCDRv1 SetBoolResp")
        (n,) = (_S_U32_BE if be else _S_U32_LE).unpack_from(buf, 8)
        end = 12 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 SetBoolResp")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[12:end - 1])
        if b"\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 SetBoolResp")
        return buf[4] != 0, raw.decode("utf-8")

    @classmethod
    def encode_add_two_ints_req(cls, a: int, b: int, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_2I64_BE if big_endian else _S_2I64_LE).pack(a, b)

    @classmethod
    def decode_add_two_ints_req(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 20:
            raise ValueError("bad XCDRv1 AddTwoIntsReq")
        return (_S_2I64_BE if be else _S_2I64_LE).unpack_from(buf, 4)


class Context:
    """ROS 2 context lifecycle (context.open / context.describe / context.shutdown)."""
    DOMAIN = 'context'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('context').open_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('context').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def shutdown(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('context').shutdown_record(self.cap, req, capacity=capacity, memory=memory)

class Node:
    """ROS node registration and namespace identity (node.open / node.describe)."""
    DOMAIN = 'node'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('node').open_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('node').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def graph_snapshot(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('graph').snapshot_record(self.cap, req, capacity=capacity, memory=memory)

    def permission_report(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('permission').report_record(self.cap, req, capacity=capacity, memory=memory)

class Publisher:
    """Zero-copy topic publication with backpressure (topic.open / topic.publish)."""
    DOMAIN = 'topic'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').open_record(self.cap, req, capacity=capacity, memory=memory)

    def publish(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').publish_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def liveliness_assert(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('qos').liveliness_assert_record(self.cap, req, capacity=capacity, memory=memory)

class Subscriber:
    """Lease-based topic subscription and acknowledgement (topic.take / reserve / acknowledge / release)."""
    DOMAIN = 'topic'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').open_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').take_record(self.cap, req, capacity=capacity, memory=memory)

    def reserve(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').reserve_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledge(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').acknowledge_record(self.cap, req, capacity=capacity, memory=memory)

    def release(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').release_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('topic').describe_record(self.cap, req, capacity=capacity, memory=memory)

class Service:
    """Service client/server request-response flow (service.submit / take / respond / reserve)."""
    DOMAIN = 'service'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').open_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').take_record(self.cap, req, capacity=capacity, memory=memory)

    def respond(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').respond_record(self.cap, req, capacity=capacity, memory=memory)

    def reserve(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').reserve_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledge(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').acknowledge_record(self.cap, req, capacity=capacity, memory=memory)

    def release(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').release_record(self.cap, req, capacity=capacity, memory=memory)

    def abandon(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').abandon_record(self.cap, req, capacity=capacity, memory=memory)

    def available(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').available_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('service').describe_record(self.cap, req, capacity=capacity, memory=memory)

class Action:
    """Preemptible long-running action goal/feedback/result client & server."""
    DOMAIN = 'action'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').open_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').take_record(self.cap, req, capacity=capacity, memory=memory)

    def respond(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').respond_record(self.cap, req, capacity=capacity, memory=memory)

    def cancel(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').cancel_record(self.cap, req, capacity=capacity, memory=memory)

    def cancel_set(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').cancel_set_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('action').describe_record(self.cap, req, capacity=capacity, memory=memory)

class Parameter:
    """Typed & atomic ROS 2 parameter server client."""
    DOMAIN = 'parameter'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').open_record(self.cap, req, capacity=capacity, memory=memory)

    def declare(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').declare_record(self.cap, req, capacity=capacity, memory=memory)

    def undeclare(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').undeclare_record(self.cap, req, capacity=capacity, memory=memory)

    def exists(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').exists_record(self.cap, req, capacity=capacity, memory=memory)

    def get(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').get_record(self.cap, req, capacity=capacity, memory=memory)

    def set(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').set_record(self.cap, req, capacity=capacity, memory=memory)

    def set_atomic(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').set_atomic_record(self.cap, req, capacity=capacity, memory=memory)

    def list(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').list_record(self.cap, req, capacity=capacity, memory=memory)

    def search(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').search_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').take_record(self.cap, req, capacity=capacity, memory=memory)

    def respond(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').respond_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('parameter').describe_record(self.cap, req, capacity=capacity, memory=memory)

class TransformBuffer:
    """SE(3) transform buffer, velocity queries, and pure-guest tf2_compose."""
    DOMAIN = 'transform'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').open_record(self.cap, req, capacity=capacity, memory=memory)

    def publish(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').publish_record(self.cap, req, capacity=capacity, memory=memory)

    def lookup(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').lookup_record(self.cap, req, capacity=capacity, memory=memory)

    def velocity(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').velocity_record(self.cap, req, capacity=capacity, memory=memory)

    def available(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').available_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').take_record(self.cap, req, capacity=capacity, memory=memory)

    def cancel(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').cancel_record(self.cap, req, capacity=capacity, memory=memory)

    def clear(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('transform').clear_record(self.cap, req, capacity=capacity, memory=memory)

class Lifecycle:
    """Managed lifecycle node state transitions and transition queries."""
    DOMAIN = 'lifecycle'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').open_record(self.cap, req, capacity=capacity, memory=memory)

    def state(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').state_record(self.cap, req, capacity=capacity, memory=memory)

    def transitions(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').transitions_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').take_record(self.cap, req, capacity=capacity, memory=memory)

    def respond(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('lifecycle').respond_record(self.cap, req, capacity=capacity, memory=memory)

class Clock:
    """Steady / System / ROS time source handle."""
    DOMAIN = 'clock'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def create(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('clock').create_record(self.cap, req, capacity=capacity, memory=memory)

    def read(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('clock').read_record(self.cap, req, capacity=capacity, memory=memory)

    def update(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('clock').update_record(self.cap, req, capacity=capacity, memory=memory)

class Timer:
    """Periodic deadline timer management."""
    DOMAIN = 'timer'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def create(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('timer').create_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('timer').take_record(self.cap, req, capacity=capacity, memory=memory)

    def reset(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('timer').reset_record(self.cap, req, capacity=capacity, memory=memory)

    def cancel(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('timer').cancel_record(self.cap, req, capacity=capacity, memory=memory)

class Rate:
    """Deterministic loop rate and WaitSet scheduling helpers."""
    DOMAIN = 'wait'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def create(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').create_record(self.cap, req, capacity=capacity, memory=memory)

    def add(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').add_record(self.cap, req, capacity=capacity, memory=memory)

    def poll(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').poll_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledge(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').acknowledge_record(self.cap, req, capacity=capacity, memory=memory)

class WaitSet:
    """Multi-handle event polling & acknowledgement wait set."""
    DOMAIN = 'wait'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def create(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').create_record(self.cap, req, capacity=capacity, memory=memory)

    def add(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').add_record(self.cap, req, capacity=capacity, memory=memory)

    def remove(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').remove_record(self.cap, req, capacity=capacity, memory=memory)

    def poll(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').poll_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledge(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('wait').acknowledge_record(self.cap, req, capacity=capacity, memory=memory)

class QoS:
    """QoS profile, liveliness assertion, and acknowledgement waiting."""
    DOMAIN = 'qos'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('qos').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def liveliness_assert(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('qos').liveliness_assert_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledgements_wait(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('qos').acknowledgements_wait_record(self.cap, req, capacity=capacity, memory=memory)

class Logger:
    """Structured diagnostic logging (log.emit / diagnostic.read)."""
    DOMAIN = 'log'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def emit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('log').emit_record(self.cap, req, capacity=capacity, memory=memory)

    def diagnostic_read(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('diagnostic').read_record(self.cap, req, capacity=capacity, memory=memory)

class Control:
    """Closed-loop controller submit/sample/result/stop."""
    DOMAIN = 'control'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('control').open_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('control').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def sample(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('control').sample_record(self.cap, req, capacity=capacity, memory=memory)

    def result(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('control').result_record(self.cap, req, capacity=capacity, memory=memory)

    def stop(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('control').stop_record(self.cap, req, capacity=capacity, memory=memory)

class Sensor:
    """Real-time sensor stream acquisition (sensor.open / describe / take)."""
    DOMAIN = 'sensor'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('sensor').open_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('sensor').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('sensor').take_record(self.cap, req, capacity=capacity, memory=memory)

class Device:
    """Hardware device session handle (device.open / submit / result / stop)."""
    DOMAIN = 'device'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('device').open_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('device').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('device').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def result(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('device').result_record(self.cap, req, capacity=capacity, memory=memory)

    def stop(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('device').stop_record(self.cap, req, capacity=capacity, memory=memory)

class Driver:
    """Managed vendor driver connection and command/feedback exchange."""
    DOMAIN = 'driver'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def connect(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('driver').connect_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('driver').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('driver').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def result(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('driver').result_record(self.cap, req, capacity=capacity, memory=memory)

    def disconnect(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('driver').disconnect_record(self.cap, req, capacity=capacity, memory=memory)

class Artifact:
    """Chunked immutable binary artifact begin/append/commit/read."""
    DOMAIN = 'artifact'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').open_record(self.cap, req, capacity=capacity, memory=memory)

    def begin(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').begin_record(self.cap, req, capacity=capacity, memory=memory)

    def append(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').append_record(self.cap, req, capacity=capacity, memory=memory)

    def commit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').commit_record(self.cap, req, capacity=capacity, memory=memory)

    def publish(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').publish_record(self.cap, req, capacity=capacity, memory=memory)

    def read(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').read_record(self.cap, req, capacity=capacity, memory=memory)

    def receipt(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').receipt_record(self.cap, req, capacity=capacity, memory=memory)

    def status(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').status_record(self.cap, req, capacity=capacity, memory=memory)

    def describe(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').describe_record(self.cap, req, capacity=capacity, memory=memory)

    def abort(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').abort_record(self.cap, req, capacity=capacity, memory=memory)

    def remove(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('artifact').remove_record(self.cap, req, capacity=capacity, memory=memory)

class Recording:
    """Flight/telemetry bag recording (recording.open / append / checkpoint / stop)."""
    DOMAIN = 'recording'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('recording').open_record(self.cap, req, capacity=capacity, memory=memory)

    def append(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('recording').append_record(self.cap, req, capacity=capacity, memory=memory)

    def checkpoint(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('recording').checkpoint_record(self.cap, req, capacity=capacity, memory=memory)

    def stop(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('recording').stop_record(self.cap, req, capacity=capacity, memory=memory)

class Replay:
    """Deterministic recorded stream replay & seek."""
    DOMAIN = 'replay'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def open(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('replay').open_record(self.cap, req, capacity=capacity, memory=memory)

    def read(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('replay').read_record(self.cap, req, capacity=capacity, memory=memory)

    def seek(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('replay').seek_record(self.cap, req, capacity=capacity, memory=memory)

class ModuleCall:
    """Cross-module typed IPC call submit/take/respond/result."""
    DOMAIN = 'module_call'

    def __init__(self, cap: int = 0, handle: int = 0) -> None:
        self.cap = cap
        self.handle = handle
        self.generation = 0
        self.seq = 0

    def next_seq(self) -> int:
        self.seq += 1
        return self.seq

    def submit(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').submit_record(self.cap, req, capacity=capacity, memory=memory)

    def take(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').take_record(self.cap, req, capacity=capacity, memory=memory)

    def respond(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').respond_record(self.cap, req, capacity=capacity, memory=memory)

    def result(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').result_record(self.cap, req, capacity=capacity, memory=memory)

    def acknowledge(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').acknowledge_record(self.cap, req, capacity=capacity, memory=memory)

    def cancel(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):
        return _domain_module('module_call').cancel_record(self.cap, req, capacity=capacity, memory=memory)
