# trossen 平台接口与全语言封装

`interbotix_xs_msgs/JointTemps`。按诊断消息中的索引读取关节的摄氏温度。温度数组之前是一组可变长度的关节名。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_temps`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.trossen.v1`（默认版本 `v65536`，默认 Profile `2513120984`）
- 厂商领域 SDK 规格：`Trossen Robotics Interbotix X-Series Arm SDK` / 协议 `Interbotix XS Dynamixel + ROS1/ROS2`（6 DOF @ 200 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `waist`，执行器 `waist`，驱动 `actuator`，`nq=8 nv=8 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`InterbotixOperatingModeCmd`, `InterbotixJointGroupCmd`, `InterbotixGripperPwmCmd`, `InterbotixArmTelemetry`
- 4 个子系统客户端门面：`InterbotixModeConfigClient.set_operating_mode_and_torque`, `InterbotixJointGroupClient.publish_joint_group_command`, `InterbotixGripperPwmClient.actuate_gripper_pwm`, `InterbotixArmTelemetryClient.read_joint_temps_and_loads`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`19` 个官方记录、`13` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`InterbotixManipulatorXS::start_robot`, `InterbotixArmXSInterface::set_ee_pose_components`, `InterbotixArmXSInterface::set_joint_positions`, `InterbotixArmXSInterface::go_to_home_pose`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/trossen/observation.h>` 与 `<uwrosv2/trossen/robot.h>`（前缀 `uwrosv2_trossen_`）
- C++98–C++26：`<uwrosv2/trossen/observation.hpp>` 与 `<uwrosv2/trossen/robot.hpp>`（命名空间 `uwrosv2::trossen`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/trossen/observation` 与 `uwrosv2/platform/trossen/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform trossen` 与目标语言后，将 `examples/trossen/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [interbotix_ros_xseries/interbotix_xs_msgs/msg/JointTemps.msg](https://github.com/Interbotix/interbotix_ros_core/blob/172841ffa93f7556fff9c7455ad0e77688fa156e/interbotix_ros_xseries/interbotix_xs_msgs/msg/JointTemps.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
