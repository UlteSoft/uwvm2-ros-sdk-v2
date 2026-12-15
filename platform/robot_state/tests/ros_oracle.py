"""Compare all JointState fields against installed ROS 2 generated bindings."""
import json
import statistics
import time
import sys

from rclpy.serialization import deserialize_message, serialize_message
from sensor_msgs.msg import JointState
from robot_state import RobotState, RosJointState, ROUTES


def bench(operations):
    timing = {k: [] for k in operations}
    for i in range(22):
        for name in list(operations)[::1 if i % 2 else -1]:
            function = operations[name]
            before = time.perf_counter_ns()
            for _ in range(500):
                function()
            if i:
                timing[name].append((time.perf_counter_ns() - before) / 500)
    return {k: dict(median=statistics.median(samples), p95=sorted(samples)[19]) for k, samples in timing.items()}


def verify(api):
    cases = 0
    for n in (0, 1, 28, 128):
        for flags in range(8 if n else 1):
            msg = JointState()
            msg.header.stamp.sec = -2147483648 if flags % 2 else 2147483647
            msg.header.stamp.nanosec = 999999999 if flags else 0
            msg.header.frame_id = "基座/🌏" if n else ""
            msg.name = ["轴/" + str(i) for i in reversed(range(n))]
            for bit, key in enumerate(("position", "velocity", "effort")):
                if flags & (1 << bit):
                    setattr(msg, key, [float(i) + bit * .125 for i in range(n)])
            reference = deserialize_message(serialize_message(msg), JointState)
            sample = RosJointState.from_ros(reference)
            frame = api.encode(sample)
            decoded = api.decode(frame)
            rebuilt = decoded.to_ros()
            assert RosJointState.from_cdr(decoded.to_cdr()) == sample == decoded
            assert rebuilt == reference == msg
            assert deserialize_message(serialize_message(rebuilt), JointState) == msg
            cases += 1
    return cases


def compare(n):
    api = RobotState("boston-dynamics-atlas-site-full@1.0.0")
    msg = JointState()
    msg.header.frame_id = "base"
    msg.name = [f"joint_{i}" for i in reversed(range(n))]
    msg.position = msg.velocity = msg.effort = [i + .125 for i in range(n)]
    cdr = serialize_message(msg)
    sample = RosJointState.from_ros(msg)
    wire = api.encode(sample)
    assert api.decode(wire).to_ros() == deserialize_message(cdr, JointState)
    return bench(dict(ros_cdr_encode=lambda: serialize_message(msg),
                      ros_cdr_decode=lambda: deserialize_message(cdr, JointState),
                      sdk_encode=lambda: api.encode(sample),
                      sdk_decode=lambda: api.decode(wire),
                      from_msg_and_encode=lambda: api.encode(RosJointState.from_ros(msg)),
                      decode_and_to_msg=lambda: api.decode(wire).to_ros()))


if __name__ == "__main__":
    tests = {tag: verify(RobotState(tag)) for tag, v in ROUTES.items() if v["source"] == "ros2-joint-state"}
    print(json.dumps(dict(cases=tests, ns={n: compare(n) for n in (10, 20, 28, 128)} if "--bench" in sys.argv else {})))
