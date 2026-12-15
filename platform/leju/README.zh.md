# leju 平台接口与全语言封装

`kuavo_msgs/BatteryInfo`。读取毫伏电压、有符号毫安电流、剩余百分比和六个摄氏度 NTC 温度。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_voltage`、`read_current`、`read_percentage`、`read_temperatures`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.leju.v1`（默认版本 `v65536`，默认 Profile `1738202912`）
- 厂商领域 SDK 规格：`Leju Robotics Kuavo Humanoid SDK (kuavo-ros2 / kuavo)` / 协议 `ROS1/ROS2 DDS XCDR1`（28 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml`（关节 `waist_yaw_joint`，执行器 `waist_yaw_motor`，驱动 `actuator`，`nq=15 nv=13 nu=3`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`KuavoPhaseModeCmd`, `KuavoWholeBodyJointCmd`, `KuavoDexHandHeadCmd`, `KuavoHumanoidTelemetry`
- 4 个子系统客户端门面：`KuavoPhaseLifecycleClient.change_gait_phase_and_arm_mode`, `KuavoWholeBodyMotionClient.publish_whole_body_cmd`, `KuavoDexHandHeadClient.control_dex_hand_and_head`, `KuavoHumanoidTelemetryClient.read_battery_and_sensors`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`17` 个官方记录、`13` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`KuavoRobot::init`, `KuavoRobot::controlArm`, `KuavoRobot::controlHand`, `KuavoRobot::controlHead`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/leju/observation.h>` 与 `<uwrosv2/leju/robot.h>`（前缀 `uwrosv2_leju_`）
- C++98–C++26：`<uwrosv2/leju/observation.hpp>` 与 `<uwrosv2/leju/robot.hpp>`（命名空间 `uwrosv2::leju`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/leju/observation` 与 `uwrosv2/platform/leju/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform leju` 与目标语言后，将 `examples/leju/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [src/kuavo_msgs/msg/BatteryInfo.msg](https://github.com/LejuRobotics/kuavo-ros-opensource/blob/2634d9fa891bb9b4987cddc7977599922342a316/src/kuavo_msgs/msg/BatteryInfo.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
