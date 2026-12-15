# ros1 平台接口与全语言封装

`std_msgs/Time`。按两个无符号 32 位整数字段读取 ROS 1 时间的秒和纳秒分量。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_data_sec`、`read_data_nsec`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.ros1.v1`（默认版本 `v69376`，默认 Profile `2787983830`）
- 厂商领域 SDK 规格：`ROS 1 Noetic roscpp NodeHandle SDK` / 协议 `ROS 1 Compact Binary / TCPROS`（8 DOF @ 200 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `shoulder_pan_joint`，执行器 `shoulder_pan`，驱动 `actuator`，`nq=6 nv=6 nu=6`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`Ros1NodeLifecycleCmd`, `Ros1TopicPublishCmd`, `Ros1ServiceGoalCmd`, `Ros1MasterGraphTelemetry`
- 4 个子系统客户端门面：`Ros1NodeHandleClient.init_node_handle_and_rate`, `Ros1TopicPublisherClient.publish_ros1_message`, `Ros1ServiceActionClient.call_service_or_action_goal`, `Ros1GraphTelemetryClient.decode_ros1_time_and_stats`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`20` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`ros::init`, `ros::NodeHandle::advertise`, `ros::NodeHandle::subscribe`, `ros::NodeHandle::serviceClient`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/ros1/observation.h>` 与 `<uwrosv2/ros1/robot.h>`（前缀 `uwrosv2_ros1_`）
- C++98–C++26：`<uwrosv2/ros1/observation.hpp>` 与 `<uwrosv2/ros1/robot.hpp>`（命名空间 `uwrosv2::ros1`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/ros1/observation` 与 `uwrosv2/platform/ros1/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform ros1` 与目标语言后，将 `examples/ros1/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [msg/Time.msg](https://github.com/ros/std_msgs/blob/34198520757d1aab358118a0ef294fe2609fde33/msg/Time.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
