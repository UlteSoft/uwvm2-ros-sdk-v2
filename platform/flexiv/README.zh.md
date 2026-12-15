# flexiv 平台接口与全语言封装

`flexiv_msgs/Digital`。从 flexiv_msgs/Digital 元素读取引脚号及其布尔状态。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_pin`、`read_state`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.flexiv.v1`（默认版本 `v131328`，默认 Profile `4005340290`）
- 厂商领域 SDK 规格：`Flexiv Rizon RDK C++ / ROS 2 SDK` / 协议 `Flexiv RDK TCP/UDP + ROS2 XCDR1`（7 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint1`，执行器 `joint1`，驱动 `actuator`，`nq=7 nv=7 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`FlexivOperationalModeCmd`, `FlexivRtJointTorqueCmd`, `FlexivCartesianImpedanceCmd`, `FlexivRobotStatesTelemetry`
- 4 个子系统客户端门面：`FlexivModeLifecycleClient.enable_and_set_rdk_mode`, `FlexivRtTorqueMotionClient.stream_joint_torque_command`, `FlexivCartesianGripperClient.set_cartesian_stiffness_and_gripper`, `FlexivRobotStatesClient.decode_robot_states_and_digital_io`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`80` 个 WireType、`38` 个 Profile、`80` 个官方记录、`34` 个官方常量、`4915` 条路由（反馈 `977` / 命令 `3938`）、`0` 个 RT 算子、`55` 个原生方法（示例：`Gripper.getGripperStates`, `Gripper.grasp`, `Gripper.move`, `Gripper.stop`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/flexiv/observation.h>` 与 `<uwrosv2/flexiv/robot.h>`（前缀 `uwrosv2_flexiv_`）
- C++98–C++26：`<uwrosv2/flexiv/observation.hpp>` 与 `<uwrosv2/flexiv/robot.hpp>`（命名空间 `uwrosv2::flexiv`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/flexiv/observation` 与 `uwrosv2/platform/flexiv/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform flexiv` 与目标语言后，将 `examples/flexiv/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [flexiv_msgs/msg/Digital.msg](https://github.com/flexivrobotics/flexiv_ros2/blob/5188d2a4473e556a88ee0cfbe858e84ddd6979b8/flexiv_msgs/msg/Digital.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
