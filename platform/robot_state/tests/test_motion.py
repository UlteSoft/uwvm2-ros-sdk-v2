"""WRS1 layout oracle independent of the cached struct and channel order."""
import math
import struct
import unittest

from robot_state.state import ROUTES, JointState, RobotState


class TestMotion(unittest.TestCase):
    def test_model_wire(self):
        models = 0
        for profile in ROUTES:
            api = RobotState(profile)
            if api.kind != "mujoco":
                continue
            models += 1
            names = api.expected
            count = len(names)
            stamp = (1 << 64) - 1
            pos = tuple(i + 0.25 for i in range(count))
            vel = tuple(-i - 0.5 for i in range(count))
            effort = tuple(i / 8 for i in range(count))
            for flags in range(4):
                channels = pos, vel if flags & 1 else (), effort if flags & 2 else ()
                reference = bytearray(struct.pack("<4sIQHH", b"WRS1", api.route["id"], stamp, count, flags))
                for i, name in enumerate(names):
                    reference.append(len(name))
                    reference.extend(name.encode("ascii"))
                    for values in channels:
                        if values:
                            reference.extend(struct.pack("<d", values[i]))
                sample = JointState(stamp, names, *channels)
                self.assertEqual(api.encode(sample), reference)
                self.assertEqual(api.encode(JointState(stamp, names[::-1], *(x[::-1] for x in channels))), reference)
                self.assertEqual(api.decode(bytes(reference)), sample)
                if flags == 1:
                    self.assertEqual(api._motion(stamp, pos, vel), reference)
        self.assertEqual(models, 70)

    def test_invalid_motion(self):
        api = next(RobotState(k) for k in ROUTES if ROUTES[k]["source"] == "mujoco")
        values = (1.0,) * len(api.expected)
        def reject(stamp, pos, vel):
            with self.assertRaises(ValueError):
                api._motion(stamp, pos, vel)
            with self.assertRaises(ValueError):
                api.encode(JointState(stamp, api.expected, pos, vel))
        for stamp in (-1, 1 << 64, True, 3.0):
            reject(stamp, values, values)
        for bad in (math.nan, math.inf, -math.inf):
            xs = (bad,) + values[1:]
            reject(0, values, xs)
            reject(0, xs, values)
        reject(0, values + values, values)
        reject(0, values[:-1], values)
        reject(0, values, values + values)
        with self.assertRaises(ValueError):
            api._motion(0, values, ())
        with self.assertRaises(ValueError):
            api.encode(JointState(0, ("unknown",) + api.expected[1:], values, values))
