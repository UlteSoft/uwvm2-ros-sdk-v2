# deep_robotics 平台接口与全语言封装

`drdds/ImuDataValue`。读取 drdds/ImuData 内层 ImuDataValue 的姿态与惯性测量分量。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_roll`、`read_yaw`、`read_omega_z`、`read_acc_z`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.deep_robotics.v1`（默认版本 `v65792`，默认 Profile `247606524`）
- 厂商领域 SDK 规格：`Deep Robotics Lite3 / X30 Quadruped SDK` / 协议 `UDP Motion SDK + ROS2 DDS`（12 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`Lite3.xml`（关节 `FL_HipX_joint`，执行器 `FL_HipX_joint_ctrl`，驱动 `actuator`，`nq=19 nv=18 nu=12`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`DeepRoboticsGaitModeCmd`, `DeepRoboticsJointTorqueCmd`, `DeepRoboticsPayloadIoCmd`, `DeepRoboticsStateTelemetry`
- 4 个子系统客户端门面：`DeepRoboticsGaitModeClient.set_locomotion_gait`, `DeepRoboticsJointTorqueClient.send_leg_joint_command`, `DeepRoboticsPayloadIoClient.configure_payload_rails`, `DeepRoboticsStateTelemetryClient.decode_imu_and_contact`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`44` 个 WireType、`21` 个 Profile、`44` 个官方记录、`14` 个官方常量、`435` 条路由（反馈 `197` / 命令 `238`）、`0` 个 RT 算子、`16` 个原生方法（示例：`Sender::SendCmd`, `Sender::RobotCtl`, `Sender::AllJointBackZero`, `Receiver::GetRobotData`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/deep_robotics/observation.h>` 与 `<uwrosv2/deep_robotics/robot.h>`（前缀 `uwrosv2_deep_robotics_`）
- C++98–C++26：`<uwrosv2/deep_robotics/observation.hpp>` 与 `<uwrosv2/deep_robotics/robot.hpp>`（命名空间 `uwrosv2::deep_robotics`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/deep_robotics/observation` 与 `uwrosv2/platform/deep_robotics/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform deep_robotics` 与目标语言后，将 `examples/deep_robotics/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [src/drdds/msg/ImuDataValue.msg](https://github.com/DeepRoboticsLab/sdk_deploy/blob/9ea6ee94bfe90c9a36f5799d39f8dc1d821128db/src/drdds/msg/ImuDataValue.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
