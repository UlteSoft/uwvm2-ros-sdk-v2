"""Test-only lockstep ROS 2 publisher/subscriber for an isolated qualification graph."""
import json
import sys
import time
from contextlib import ExitStack

import rclpy
from robot_state import MAX_FRAME, RobotState
from robot_state.peer import Site
from sensor_msgs.msg import JointState


def relay():
    input_stream, output = sys.stdin.buffer, sys.stdout.buffer
    config = json.loads(input_stream.readline(1 << 16))
    api = RobotState(config["profile"])
    if api.kind != "ros2-joint-state" or config["topic"] != "/qualification/stream/joint_states":
        raise ValueError("expected a local ROS test profile")
    with ExitStack() as scope:
        rclpy.init(args=[])
        scope.callback(rclpy.shutdown)
        node = rclpy.create_node("wros_stream_publisher", enable_rosout=False, start_parameter_services=False)
        scope.callback(node.destroy_node)
        pub = node.create_publisher(JointState, config["topic"], 10)
        scope.callback(node.destroy_publisher, pub)
        site = Site(api, config, scope)
        # Sensor data uses best-effort QoS. A publisher can discover the
        # subscription before the reader has matched the new publisher.
        sub, = (s for s in site.node.subscriptions if s.topic_name == config["topic"])
        until = time.monotonic() + 10
        while pub.get_subscription_count() != 1 or sub.get_publisher_count() != 1:
            if time.monotonic() >= until:
                raise TimeoutError("ROS endpoints did not match in both directions")
            time.sleep(.01)
        output.write(b"READY\n")
        output.flush()
        while header := input_stream.read(4):
            n = int.from_bytes(header, "little")
            if len(header) != 4 or not 0 < n < MAX_FRAME:
                raise ValueError("invalid packet length")
            packet = input_stream.read(n)
            if len(packet) != n:
                raise EOFError("truncated packet")
            pub.publish(api.decode(packet).to_ros())
            response = site.read(time.monotonic_ns() + 5_000_000_000)
            if response != packet:
                raise ValueError("JointState mismatch after ROS delivery")
            output.write(response)
            output.flush()


if __name__ == "__main__":
    relay()
