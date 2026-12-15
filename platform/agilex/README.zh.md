# agilex 平台接口与全语言封装

`scout_msgs/ScoutBmsStatus`。读取 Scout 电池管理系统的荷电状态、电压、电流和首个报警字节。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_soc`、`read_battery_voltage`、`read_battery_current`、`read_alarm_status_1`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.agilex.v1`（默认版本 `v771`，默认 Profile `3566125322`）
- 厂商领域 SDK 规格：`AgileX Scout/Hunter Chassis + Piper 6-DOF Arm SDK` / 协议 `SocketCAN + ROS1/ROS2 Bridge`（6 DOF @ 200 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint1`，执行器 `joint1`，驱动 `actuator`，`nq=8 nv=8 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`AgilexChassisModeCmd`, `AgilexTwistArmCmd`, `AgilexPiperGripperCmd`, `AgilexPlatformTelemetry`
- 4 个子系统客户端门面：`AgilexChassisModeClient.enable_can_control_mode`, `AgilexMobilityArmClient.send_motion_twist_or_joint`, `AgilexPiperGripperClient.set_gripper_and_lights`, `AgilexPlatformTelemetryClient.decode_bms_and_motion`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`20` 个 WireType、`14` 个 Profile、`20` 个官方记录、`14` 个官方常量、`89` 条路由（反馈 `66` / 命令 `23`）、`0` 个 RT 算子、`16` 个原生方法（示例：`ScoutBase::Connect`, `ScoutBase::EnableCommandedMode`, `ScoutBase::SetMotionCommand`, `ScoutBase::SetLightCommand`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/agilex/observation.h>` 与 `<uwrosv2/agilex/robot.h>`（前缀 `uwrosv2_agilex_`）
- C++98–C++26：`<uwrosv2/agilex/observation.hpp>` 与 `<uwrosv2/agilex/robot.hpp>`（命名空间 `uwrosv2::agilex`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/agilex/observation` 与 `uwrosv2/platform/agilex/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform agilex` 与目标语言后，将 `examples/agilex/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [scout_msgs/msg/ScoutBmsStatus.msg](https://github.com/agilexrobotics/scout_ros/blob/01e07881cdc566c3a657e288c59a75577992d13e/scout_msgs/msg/ScoutBmsStatus.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
