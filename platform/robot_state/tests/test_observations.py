"""Cross-layout and adversarial tests independent of ROS 2 and simulator packages."""
from dataclasses import replace
import math
import struct
import unittest

from robot_state import DigitObservation, JointState, RobotState, RosJointState, MAX_FRAME, ROUTES


class ObservationTests(unittest.TestCase):
    def test_wrs_canonical_and_dynamic(self):
        for tag, row in ROUTES.items():
            if row["source"] not in ("ros2", "digit-llapi", "mujoco"):
                continue
            api = RobotState(tag)
            for names in ((api.expected,) if api.expected else (("a", "b"), ("c", "d"), ("arm",))):
                n = len(names)
                values = tuple(i + .125 for i in range(n))
                for mask in range(4):
                    data = JointState(123, names, values, values if mask & 1 else (), values if mask & 2 else ())
                    raw = api.encode(data)
                    self.assertEqual(api.decode(raw), data)
                    reverse = JointState(123, names[::-1], values[::-1], data.velocity[::-1], data.effort[::-1])
                    self.assertEqual(api.encode(reverse), raw)
                    with self.assertRaises(ValueError):
                        api.decode(raw[:-8] + struct.pack("<d", math.nan))
                    with self.assertRaises(ValueError):
                        api.decode(raw[:21] + b"!" + raw[22:])
                    with self.assertRaises(ValueError):
                        api.encode(replace(data, effort=(math.inf,) * n))

    def test_ros_optional_channels(self):
        for tag, row in ROUTES.items():
            if row["source"] != "ros2-joint-state":
                continue
            sender, receiver = RobotState(tag), RobotState(tag)
            for n in (0, 1, 2, 128):
                for mask in range(8 if n else 1):
                    names = tuple("关节" + str(i) for i in reversed(range(n)))
                    values = tuple(i + .25 for i in range(n))
                    data = RosJointState(-(1 << 31), 999999999, "基座", names,
                                         *(values if mask & bit else () for bit in (1, 2, 4)))
                    packet = sender.encode(data)
                    self.assertEqual(receiver.decode(packet), data)
                    self.assertEqual(receiver.decode(packet), data)
                    self.assertEqual(sender.encode(data), packet)
                    with self.assertRaises(ValueError):
                        receiver.decode(packet + b"x")
                    if mask:
                        with self.assertRaises(ValueError):
                            receiver.decode(packet[:-8] + struct.pack("<d", math.inf))

    def test_ros_invalid_frame(self):
        api = RobotState("tesla-optimus-site-full@1.0.0")
        data = RosJointState(-1, 99, "base", ("a",), (), (1.,))
        for bad in [dict(sec=2**31), dict(sec=-2**31 - 1), dict(nanosec=10**9),
                    dict(position=(2., 3.)), dict(frame_id="a\0"), dict(frame_id="é" * 128),
                    dict(name=("a" * 96,)), dict(name=("",)), dict(effort=(math.nan,))]:
            with self.assertRaises(ValueError):
                api.encode(replace(data, **bad))
        packet = api.encode(data)
        for i in range(len(packet)):
            with self.assertRaises(ValueError):
                api.decode(packet[:i])
        for i, value in [(4, b"\0" * 4), (12, struct.pack("<I", 10**9)), (16, b"\x81"),
                         (18, b"\x08"), (20, b"\x03"), (22, b"\1"), (24, b"\0"),
                         (24, b"\xf4\x90\x80\x80"), (24, b"\xed\xa0\x80"), (29, b"\xff")]:
            with self.assertRaises(ValueError):
                api.decode(packet[:i] + value + packet[i+len(value):])
        values = (0.,) * 128
        huge = RosJointState(0, 0, "x" * 255, ("x" * 95,) * 128, values, values, values)
        with self.assertRaises(ValueError):
            api.encode(huge)
        exact = replace(huge, frame_id="", name=("x" * 91,) + huge.name[1:])
        self.assertEqual(len(api.encode(exact)), MAX_FRAME - 1)
        self.assertEqual(api.decode(api.encode(exact)), exact)

    def test_digit_layout(self):
        api = RobotState("agility-digit-observation@1.0.0")
        frame = struct.pack("<4sIHHI107d", b"WDO1", api.route["id"], 1, 76, 0,
                            *(i + .125 for i in range(107)))
        obs = api.decode(frame)
        self.assertIsInstance(obs, DigitObservation)
        self.assertEqual(obs.base_orientation, (4.125, 5.125, 6.125, 7.125))
        self.assertEqual(obs.imu_orientation[0], 14.125)
        self.assertEqual(obs.imu_magnetic_field[-1], 26.125)
        self.assertEqual(obs.motor_torque[-1], 86.125)
        self.assertEqual(obs.joint_velocity[-1], 106.125)
        self.assertEqual(api.encode(obs), frame)
        for i in range(107):
            off = 16 + 8 * i
            with self.assertRaises(ValueError):
                api.decode(frame[:off] + struct.pack("<d", math.nan) + frame[off+8:])
        for i, x in [(8, 2), (10, 101), (12, 1), (23, 255)]:
            with self.assertRaises(ValueError):
                api.decode(frame[:i] + bytes([x]) + frame[i+1:])
        for bad in [dict(time=-0.), dict(error=1), dict(battery_charge=-1), dict(joint_velocity=(0.,))]:
            with self.assertRaises(ValueError):
                api.encode(replace(obs, **bad))
        with self.assertRaises(ValueError):
            RobotState("agility-digit-llapi@1.0.0").decode(frame)
