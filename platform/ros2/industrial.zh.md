# 三菱 MELFA 与川崎 KHI 状态接入

在 `uwvm_ros_v2.platform_extension.ros2.v1` 下，每个 VM 选择一个配置。默认配置仍为 `jazzy@2.0.0`。下表的 1.0.0 来自厂商消息包版本。两个配置仅读取状态，不提供写 I/O、上电、复位或运动命令。

| 配置与消息包 | 固定主题前缀 | 主题后缀 |
| --- | --- | --- |
| `melfa-ros2@1.0.0` · [melfa_msgs](https://github.com/MitsubishiElectric/melfa_ros2_driver/tree/72a0430e2190f4e7ef243e4bc91ca0afbd01ced6) | `/gpio_controller/` | `controller_type`、`io_control_mode`、`hand_io_state`、`plc_link_io_state`、`safety_io_state`、`io_unit_state`、`misc1_io_state`、`misc2_io_state`、`misc3_io_state` |
| `khi-ros2@1.0.0` · [khi_msgs](https://github.com/Kawasaki-Robotics/khi_ros2/tree/32a34658cd80343bfe7b7fb82cabce3bfd2b4381) | `/khi_controller0/khi_publisher/` | `actual_current`、`error_info` |

## 现场部署

1. 在现场主机加载 ROS 2、rclpy 和对应的消息包。确认实际主题名与上表一致，川崎电流采集需要在厂商启动配置中启用 `actual_current:=true`。对端订阅前会核对消息字段顺序和类型。为避免跨现场误接，请核实 ROS 域和发布端。
2. 在部署清单的 `<vm>` 上指定 `ros2-version`。每个 `<attachment>` 绑定一个主题，填写 `ros2-route`、`contract-sha256`、`ros2-peer-uid` 和 `ros2-frame-bytes`。精确路由与摘要见 [routes.json](industrial/routes.json)。驱动源码为 VM 仓库中的 `tools/ros_scene/industrial_ros2_driver.cpp`。只授权所选附件的 `ros2.read`。
3. 现场服务为驱动和 [ros_peer.py](industrial/ros_peer.py) 提供已连接的 Unix 流套接字。对端参数为 `--connected-fd FD --peer-uid DRIVER_UID --route KEY --frame-bytes N`。这里填写驱动的 UID，清单中的 `ros2-peer-uid` 填现场对端的 UID。也可用 `--listen-fd FD` 接受一次连接。
4. Wasm 通过 `feedback.submit` 提交空请求，再用 `feedback.take` 读取结果。成功应答是一个零字节和小端 CDR1 消息。使用分页时让驱动和客户端的帧上限一致。没有新样本时读取受截止时间限制。

从 `platform/ros2/industrial` 导入 Python 封装。下例的 `submit` 是绑定到已授权附件的请求应答函数。对应的完整路由为 `melfa-ros2@1.0.0:read:/gpio_controller/controller_type`。

```python
from industrial import IndustrialROS2

api = IndustrialROS2("melfa-ros2@1.0.0")
state = api.read("/gpio_controller/controller_type", submit, token=1, packet_bytes=4096)
print(state["controller_type"])
```

本地验证使用厂商消息包、Jazzy UDP 回环和测试发布端。尚未在真实控制器上验收。安全 I/O 主题仅供观测，不能承担安全联锁功能。
