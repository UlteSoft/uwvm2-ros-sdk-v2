# Franka

C、C++、Rust 和 Go（标准 Go 与 TinyGo）可编解码 137 个 ROS 2 XCDRv1 记录，覆盖 Franka 机械臂、夹爪、脊柱及其标准依赖。 [CDR 消息与服务记录](cdr.zh.md)

## 平台接口与多语言封装

`franka_msgs/Elbow`。读取肘部五个数组中任一分量，并校验完整记录。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_position`、`read_desired_position`、`read_commanded_position`、`read_commanded_velocity`、`read_commanded_acceleration`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.franka.v1`（默认版本 `v198145`，默认 Profile `2696821091`）
- 厂商领域 SDK 规格：`Franka Robotics libfranka + franka_ros2` / 协议 `FCI UDP 1kHz + ROS2 XCDR1 + RT Host Validation`（7 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint1`，执行器 `actuator1`，驱动 `actuator`，`nq=9 nv=9 nu=8`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`FrankaModeCmd`, `FrankaJointMotionCmd`, `FrankaGripperGraspCmd`, `FrankaModelTelemetry`
- 4 个子系统客户端门面：`FrankaModeRecoveryClient.recover_and_set_collision`, `FrankaArmMotionClient.send_rt_joint_command`, `FrankaGripperClient.execute_grasp_action`, `FrankaModelTelemetryClient.decode_robot_state_and_elbow`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`172` 个 WireType、`121` 个 Profile、`200` 个官方记录、`89` 个官方常量、`13431` 条路由（反馈 `2039` / 命令 `11392`）、`14` 个 RT 算子、`122` 个原生方法（示例：`franka::Torques::Torques`, `franka::JointPositions::JointPositions`, `franka::JointVelocities::JointVelocities`, `franka::CartesianPose::CartesianPose`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页），并支持 `rt.compute` / `rt.validate`
- C 头文件：`<uwrosv2/franka/observation.h>` 与 `<uwrosv2/franka/robot.h>`（前缀 `uwrosv2_franka_`）
- C++98–C++26：`<uwrosv2/franka/observation.hpp>` 与 `<uwrosv2/franka/robot.hpp>`（命名空间 `uwrosv2::franka`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/franka/observation` 与 `uwrosv2/platform/franka/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform franka` 与目标语言后，将 `examples/franka/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [franka_msgs/msg/Elbow.msg](https://github.com/frankarobotics/franka_ros2/blob/4acc05c01ebfcdf916ee6b3df966df0ad7b2f9ec/franka_msgs/msg/Elbow.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
