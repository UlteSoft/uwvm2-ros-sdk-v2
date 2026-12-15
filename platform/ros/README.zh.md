# ros 平台接口与全语言封装

`geometry_msgs/Quaternion`。按 ROS 的 x、y、z、w 顺序读取四元数分量，支持 ROS 1 紧凑正文与含封装头的 ROS 2 CDR1 正文。

输入为32 字节的 ROS 1 四元数或含 CDR1 封装头的 ROS 2 四元数。只读字段访问器为 `read_x`、`read_y`、`read_z`、`read_w`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.ros.v1`（默认版本 `v131072`，默认 Profile `2483816442`）
- 厂商领域 SDK 规格：`ROS 1 <-> ROS 2 Cross-Generation Common Bridge SDK` / 协议 `ROS1 TCPROS + ROS2 XCDR1 + TF2`（8 DOF @ 200 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `right_j0`，执行器 `a0`，驱动 `actuator`，`nq=7 nv=7 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`RosBridgeRouteModeCmd`, `RosTf2TransformFrameCmd`, `RosRelayTopicCmd`, `RosBridgeTelemetry`
- 4 个子系统客户端门面：`RosBridgeLifecycleClient.configure_bridge_direction`, `RosTf2TransformClient.broadcast_transform_quaternion`, `RosRelayChannelClient.transcode_and_relay_topic`, `RosBridgeTelemetryClient.decode_bridge_health`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`16` 个官方记录、`13` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`BridgeFactory::create_bridge`, `BridgeFactory::convert_ros1_to_ros2`, `BridgeFactory::convert_ros2_to_ros1`, `TransformBroadcaster::sendTransform`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/ros/observation.h>` 与 `<uwrosv2/ros/robot.h>`（前缀 `uwrosv2_ros_`）
- C++98–C++26：`<uwrosv2/ros/observation.hpp>` 与 `<uwrosv2/ros/robot.hpp>`（命名空间 `uwrosv2::ros`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/ros/observation` 与 `uwrosv2/platform/ros/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform ros` 与目标语言后，将 `examples/ros/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros/common_msgs/blob/092bc230c8153dd4cfee0c84c9796cc7e6b09fdb/geometry_msgs/msg/Quaternion.msg)
- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Quaternion.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
