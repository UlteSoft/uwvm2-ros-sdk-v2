"""Generate implementation-independent checks for language bindings from the Python SDK.

The TSV columns are unsigned profile ID, hex body, then zero or more
field/index/octet/expected tuples. NaN denotes a rejected read. Test budgets
and synthetic timestamps only belong here, never in a deployment.
"""
import argparse
from dataclasses import replace
import math
from pathlib import Path
import struct
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "platform"))
from robot_state import RobotState, JointState, RosJointState, DigitObservation, ROUTES


def labels(test, value, i=0, *, frame=False):
    size = 7 if frame else 5
    data = value.encode()
    test.append((size, i, 0, len(data)))
    for j, x in enumerate(data):
        test.append((size + 1, i, j, x))
    test.append((size + 1, i, len(data), math.nan))


def checks(observation):
    test = []
    if isinstance(observation, DigitObservation):
        test.extend([(0, 0, 0, 3), (13, 0, 0, observation.time), (14, 0, 0, int(observation.error)),
                     (15, 0, 0, observation.battery_charge)])
        for f, values in enumerate(list(vars(observation).values())[3:], 16):
            test.extend((f, i, 0, v) for i, v in enumerate(values))
            test.append((f, len(values), 0, math.nan))
    else:
        if isinstance(observation, RosJointState):
            names = observation.name
            test.extend([(0, 0, 0, 2), (9, 0, 0, observation.sec), (10, 0, 0, observation.nanosec)])
            labels(test, observation.frame_id, frame=True)
        else:
            names = observation.names
            stamp = observation.stamp_ns
            test.extend([(0, 0, 0, 1), (11, 0, 0, stamp & 0xffffffff), (12, 0, 0, stamp >> 32)])
        test.append((1, 0, 0, len(names)))
        for i, label in enumerate(names):
            labels(test, label, i)
        for k, channel in enumerate((observation.position, observation.velocity, observation.effort), 2):
            test.extend((k, i, 0, v) for i, v in enumerate(channel))
            test.append((k, len(channel), 0, math.nan))
    return test + [(29, 0, 0, math.nan), (0, 1, 0, math.nan), (0, 0, 1, math.nan)]


def corpus(samples):
    for name, route in sorted(ROUTES.items()):
        api = RobotState(name)
        raw = (samples / (route["name"] + ".bin")).read_bytes()
        yield api, raw
        if api.kind == "ros2-joint-state":
            for mask in range(8):
                channels = [(-1.25, 2.5) if mask & bit else () for bit in (1, 2, 4)]
                yield api, api.encode(RosJointState(-123, 999999999, "基座", ("q1", "右肩"), *channels))
            yield api, api.encode(RosJointState(0, 0, "", ()))
        elif api.kind == "digit-observation":
            yield api, api.encode(replace(api.decode(raw), time=3.75, error=True, battery_charge=57))
        elif not api.expected:
            for v in ((), (1.25,)):
                for e in ((), (-3.5,)):
                    yield api, api.encode(JointState(2**64-1, ("A",), (8.25,), v, e))


def vectors(samples):
    reject = [(0, 0, 0, math.nan), (2, 0, 0, math.nan)]
    for api, raw in corpus(samples):
        profile = api.route["id"]
        decoded = api.decode(raw)
        yield profile, raw, checks(decoded)
        yield profile ^ 1, raw, reject
        for bad in (raw[:-1], raw + b"\0", b"BAD!" + raw[4:]):
            yield profile, bad, reject
        if raw[:4] == b"WRJ1":
            yield profile, raw[:12] + struct.pack("<I", 10**9) + raw[16:], reject
            yield profile, raw[:22] + b"\1" + raw[23:], reject
            if decoded.frame_id:
                yield profile, raw[:24] + b"\xff" + raw[25:], reject
            if not (decoded.position or decoded.velocity or decoded.effort):
                continue
        elif raw[:4] == b"WDO1":
            yield profile, raw[:16] + struct.pack("<d", -0.0) + raw[24:], reject
            yield profile, raw[:10] + b"\x65" + raw[11:], reject
        else:
            yield profile, raw[:20] + b"\0" + raw[21:], reject
        yield profile, raw[:-8] + struct.pack("<d", math.inf), reject
        yield profile, raw[:-8] + struct.pack("<d", math.nan), reject


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("samples", type=Path)
    args = parser.parse_args()
    for profile, packet, fields in vectors(args.samples):
        print(profile, packet.hex(), *(",".join(map(str, test)) for test in fields), sep="\t")
