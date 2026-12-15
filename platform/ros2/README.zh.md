# ROS 2

默认使用 Jazzy。可另选三菱 MELFA 的九个状态主题或川崎 KHI 的两个状态主题。 [三菱与川崎只读状态接入](industrial.zh.md)

## 平台接口与多语言封装

`builtin_interfaces/Duration`。读取 ROS 2 时长的有符号秒与无符号纳秒。例如 -2 秒加 300000000 纳秒表示 -1.7 秒。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_sec`、`read_nanosec`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.ros2.v1`（默认版本 `v131072`，默认 Profile `1436092777`）
- 厂商领域 SDK 规格：`ROS 2 Jazzy rclcpp / Lifecycle & QoS SDK` / 协议 `DDS XCDR1 + rclcpp`（8 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint1`，执行器 `act1`，驱动 `actuator`，`nq=13 nv=13 nu=8`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`Ros2LifecycleTransitionCmd`, `Ros2QosPublishCmd`, `Ros2ActionGoalCmd`, `Ros2ExecutorTelemetry`
- 4 个子系统客户端门面：`Ros2LifecycleNodeClient.trigger_lifecycle_transition`, `Ros2QosPublisherClient.publish_with_qos_profile`, `Ros2ActionServiceClient.send_goal_or_cancel_action`, `Ros2ExecutorTelemetryClient.read_duration_and_qos_metrics`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`6` 个 WireType、`4` 个 Profile、`21` 个官方记录、`13` 个官方常量、`17` 条路由（反馈 `13` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`rclcpp::Node::create_publisher`, `rclcpp::Node::create_subscription`, `rclcpp::Node::create_client`, `rclcpp::Node::create_service`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/ros2/observation.h>` 与 `<uwrosv2/ros2/robot.h>`（前缀 `uwrosv2_ros2_`）
- C++98–C++26：`<uwrosv2/ros2/observation.hpp>` 与 `<uwrosv2/ros2/robot.hpp>`（命名空间 `uwrosv2::ros2`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/ros2/observation` 与 `uwrosv2/platform/ros2/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform ros2` 与目标语言后，将 `examples/ros2/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [builtin_interfaces/msg/Duration.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Duration.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
