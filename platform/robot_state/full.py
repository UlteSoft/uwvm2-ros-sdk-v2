"""Bounded ROS 2 JointState and Digit LLAPI observation formats."""
from dataclasses import dataclass
from functools import lru_cache
from itertools import chain
from math import copysign, isfinite
from struct import Struct

ROS = Struct("<4sIiIHHHH")
DIGIT = Struct("<4sIHHI107d")
WIDTHS = (3, 4, 3, 3, 4, 3, 3, 3, 20, 20, 20, 10, 10)


@lru_cache(maxsize=129)
def _channel(n):
    return Struct(f"<{n}d")


def text_bytes(value, minimum, maximum):
    if not isinstance(value, str) or "\0" in value or len(value) > maximum:
        raise ValueError("invalid ROS text")
    data = value.encode("utf-8")
    if not minimum <= len(data) <= maximum:
        raise ValueError("invalid ROS text length")
    return data


@dataclass(frozen=True)
class RosJointState:
    sec: int
    nanosec: int
    frame_id: str
    name: tuple
    position: tuple = ()
    velocity: tuple = ()
    effort: tuple = ()

    @classmethod
    def from_ros(cls, msg):
        stamp = msg.header.stamp
        return cls(stamp.sec, stamp.nanosec, msg.header.frame_id, tuple(msg.name),
                   tuple(msg.position), tuple(msg.velocity), tuple(msg.effort))

    def to_ros(self):
        from sensor_msgs.msg import JointState
        msg = JointState(name=list(self.name), position=self.position, velocity=self.velocity, effort=self.effort)
        msg.header.stamp.sec, msg.header.stamp.nanosec = self.sec, self.nanosec
        msg.header.frame_id = self.frame_id
        return msg

    @classmethod
    def from_cdr(cls, data):
        from rclpy.serialization import deserialize_message
        from sensor_msgs.msg import JointState
        return cls.from_ros(deserialize_message(data, JointState))

    def to_cdr(self):
        from rclpy.serialization import serialize_message
        return serialize_message(self.to_ros())


class RosCodec:
    """Keep only the last exact layout per connection. Values are never cached."""
    def __init__(self):
        self.layout = None

    def pack(self, pid, sample, limit):
        n = len(sample.name)
        if (n > 128 or type(sample.sec) is not int or not -(1 << 31) <= sample.sec < 1 << 31
                or type(sample.nanosec) is not int or not 0 <= sample.nanosec < 10**9):
            raise ValueError("invalid ROS timestamp or count")
        names = tuple(sample.name)
        layout = self.layout
        if layout is None or sample.frame_id != layout[0] or names != layout[1]:
            frame = text_bytes(sample.frame_id, 0, 255)
            prefix = bytearray(frame)
            for item in names:
                name = text_bytes(item, 1, 95)
                prefix.append(len(name))
                prefix.extend(name)
            layout = (sample.frame_id, names, len(frame), bytes(prefix))
            self.layout = layout
        flags = 0
        arrays = []
        fmt = _channel(n)
        for bit, array in ((1, sample.position), (2, sample.velocity), (4, sample.effort)):
            if len(array):
                if len(array) != n or not all(map(isfinite, array)):
                    raise ValueError("invalid ROS channel")
                flags |= bit
                arrays.append(fmt.pack(*array))
        if ROS.size + len(layout[3]) + fmt.size * len(arrays) > limit:
            raise ValueError("oversized ROS state")
        head = ROS.pack(b"WRJ1", pid, sample.sec, sample.nanosec, n, flags, layout[2], 0)
        return b"".join((head, layout[3], *arrays))

    def unpack(self, pid, packet):
        if len(packet) < ROS.size:
            raise ValueError("short ROS header")
        magic, key, sec, ns, n, flags, size, reserved = ROS.unpack_from(packet)
        at = ROS.size + size
        if (magic != b"WRJ1" or key != pid or ns >= 10**9 or n > 128 or flags > 7 or (not n and flags)
                or reserved or size > 255 or at > len(packet)):
            raise ValueError("invalid ROS header")
        end_names = len(packet) - 8 * n * flags.bit_count()
        if end_names < at:
            raise ValueError("truncated ROS channels")
        layout = self.layout
        prefix = bytes(packet[ROS.size:end_names])
        if layout is not None and size == layout[2] and n == len(layout[1]) and prefix == layout[3]:
            frame, names = layout[:2]
        else:
            frame = prefix[:size].decode("utf-8")
            labels = []
            for _ in range(n):
                if at >= end_names or not 1 <= packet[at] <= 95:
                    raise ValueError("invalid ROS joint name")
                end = at + 1 + packet[at]
                if end > end_names:
                    raise ValueError("truncated ROS joint")
                labels.append(bytes(packet[at+1:end]).decode("utf-8"))
                at = end
            if "\0" in frame or any("\0" in name for name in labels) or at != end_names:
                raise ValueError("invalid ROS payload")
            names = tuple(labels)
            self.layout = (frame, names, size, prefix)
        at = end_names
        channel = _channel(n)
        arrays = []
        for bit in (1, 2, 4):
            values = ()
            if flags & bit:
                values = channel.unpack_from(packet, at)
                if not all(map(isfinite, values)):
                    raise ValueError("non-finite ROS channel")
                at += channel.size
            arrays.append(values)
        return RosJointState(sec, ns, frame, names, *arrays)


@dataclass(frozen=True)
class DigitObservation:
    """Native LLAPI order, seconds, SI units and w,x,y,z quaternions."""
    time: float
    error: bool
    battery_charge: int
    base_translation: tuple
    base_orientation: tuple
    base_linear_velocity: tuple
    base_angular_velocity: tuple
    imu_orientation: tuple
    imu_angular_velocity: tuple
    imu_linear_acceleration: tuple
    imu_magnetic_field: tuple
    motor_position: tuple
    motor_velocity: tuple
    motor_torque: tuple
    joint_position: tuple
    joint_velocity: tuple

    def pack(self, pid):
        fields = (self.base_translation, self.base_orientation, self.base_linear_velocity,
                  self.base_angular_velocity, self.imu_orientation, self.imu_angular_velocity,
                  self.imu_linear_acceleration, self.imu_magnetic_field, self.motor_position,
                  self.motor_velocity, self.motor_torque, self.joint_position, self.joint_velocity)
        if (type(self.error) is not bool or type(self.battery_charge) is not int
                or not 0 <= self.battery_charge <= 100 or tuple(map(len, fields)) != WIDTHS
                or not isfinite(self.time) or copysign(1, self.time) < 0
                or not all(map(isfinite, chain.from_iterable(fields)))):
            raise ValueError("invalid Digit observation")
        return DIGIT.pack(b"WDO1", pid, self.error, self.battery_charge, 0, self.time, *chain.from_iterable(fields))

    @classmethod
    def unpack(cls, pid, packet):
        if len(packet) != DIGIT.size:
            raise ValueError("invalid Digit payload length")
        magic, key, error, battery, reserved, time, *values = DIGIT.unpack(packet)
        if (magic != b"WDO1" or key != pid or error > 1 or battery > 100 or reserved
                or not isfinite(time) or copysign(1, time) < 0 or not all(map(isfinite, values))):
            raise ValueError("invalid Digit observation")
        start, fields = 0, []
        for n in WIDTHS:
            fields.append(tuple(values[start:start+n]))
            start += n
        return cls(time, bool(error), battery, *fields)
