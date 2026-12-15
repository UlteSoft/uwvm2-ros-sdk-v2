# Mitsubishi MELFA and Kawasaki KHI telemetry

Each VM selects one profile of `uwvm_ros_v2.platform_extension.ros2.v1`. The default stays `jazzy@2.0.0`. The 1.0.0 versions below refer to vendor message packages. These profiles expose reads only. They have no I/O writes, power, reset or motion commands.

| Profile and message package | Fixed topic prefix | Topic suffixes |
| --- | --- | --- |
| `melfa-ros2@1.0.0` · [melfa_msgs](https://github.com/MitsubishiElectric/melfa_ros2_driver/tree/72a0430e2190f4e7ef243e4bc91ca0afbd01ced6) | `/gpio_controller/` | `controller_type`, `io_control_mode`, `hand_io_state`, `plc_link_io_state`, `safety_io_state`, `io_unit_state`, `misc1_io_state`, `misc2_io_state`, `misc3_io_state` |
| `khi-ros2@1.0.0` · [khi_msgs](https://github.com/Kawasaki-Robotics/khi_ros2/tree/32a34658cd80343bfe7b7fb82cabce3bfd2b4381) | `/khi_controller0/khi_publisher/` | `actual_current`, `error_info` |

## Site deployment

1. Source the ROS 2 environment with rclpy and the corresponding vendor message package. Confirm exact topic names and the intended ROS domain and publisher. Enable `actual_current:=true` in the Kawasaki bringup to receive current samples. The peer checks field order and types before it subscribes.
2. Set `ros2-version` on the deployment's `<vm>`. Bind one topic per `<attachment>` using `ros2-route`, `contract-sha256`, `ros2-peer-uid` and `ros2-frame-bytes`. See [routes.json](industrial/routes.json) for keys and digests. Build `tools/ros_scene/industrial_ros2_driver.cpp` in the VM repository. Grant only the attachment's `ros2.read` operation.
3. Provide a connected Unix stream socket between the driver and [ros_peer.py](industrial/ros_peer.py). Run the peer with `--connected-fd FD --peer-uid DRIVER_UID --route KEY --frame-bytes N`. This UID identifies the driver. The manifest's `ros2-peer-uid` identifies the site peer. Use `--listen-fd FD` instead of the connected FD to accept one connection.
4. Submit an empty request with `feedback.submit` and collect with `feedback.take`. A successful response starts with a zero byte followed by little-endian CDR1. For paged requests match the attachment's frame limit. A read waits up to its deadline for a sample.

Import the Python adapter from `platform/ros2/industrial`. Here `submit` is a request/reply function bound to an approved attachment for `melfa-ros2@1.0.0:read:/gpio_controller/controller_type`.

```python
from industrial import IndustrialROS2

api = IndustrialROS2("melfa-ros2@1.0.0")
state = api.read("/gpio_controller/controller_type", submit, token=1, packet_bytes=4096)
print(state["controller_type"])
```

Local qualification used vendor message packages and test publishers on a Jazzy UDP loopback graph. Physical controllers remain untested. Safety I/O telemetry is for observation only and must never serve as an interlock.
