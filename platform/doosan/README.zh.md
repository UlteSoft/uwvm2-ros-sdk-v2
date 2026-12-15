# doosan 平台接口与全语言封装

`dsr_msgs/LogAlarm`。读取报警等级、分组和索引，并校验末尾三个参数字符串的长度。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_level`、`read_group`、`read_index`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.doosan.v1`（默认版本 `v65792`，默认 Profile `3011065143`）
- 厂商领域 SDK 规格：`Doosan Robotics DRFL C++ / dsr_msgs ROS SDK` / 协议 `DRFL Real-Time + ROS1/ROS2`（6 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`m0609/scene.xml`（关节 `joint_1`，执行器 ``，驱动 `actuator`，`nq=6 nv=6 nu=6`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`DoosanAccessModeCmd`, `DoosanMoveJRtCmd`, `DoosanForceControlCmd`, `DoosanMonitoringTelemetry`
- 4 个子系统客户端门面：`DoosanAccessControlClient.request_access_and_mode`, `DoosanRtMotionClient.send_rt_servo_joint`, `DoosanForceComplianceClient.configure_task_compliance`, `DoosanMonitoringTelemetryClient.poll_monitoring_and_alarm`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`356` 个 WireType、`15` 个 Profile、`356` 个官方记录、`27` 个官方常量、`3854` 条路由（反馈 `302` / 命令 `3552`）、`0` 个 RT 算子、`688` 个原生方法（示例：`c/CheckNewFlange`, `c/PrintFParam`, `c/PrintUCParam`, `c/_CloseConnection`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/doosan/observation.h>` 与 `<uwrosv2/doosan/robot.h>`（前缀 `uwrosv2_doosan_`）
- C++98–C++26：`<uwrosv2/doosan/observation.hpp>` 与 `<uwrosv2/doosan/robot.hpp>`（命名空间 `uwrosv2::doosan`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/doosan/observation` 与 `uwrosv2/platform/doosan/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform doosan` 与目标语言后，将 `examples/doosan/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [robot_ws/src/dsr_msgs/msg/LogAlarm.msg](https://github.com/DoosanRobotics/doosan-robot/blob/19d520d7df599dc9751f3e8a41337c399c418a47/robot_ws/src/dsr_msgs/msg/LogAlarm.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
