# Universal Robots

C、C++ 和 Rust 提供 Universal Robots ROS 2 Driver 7.3.0 中全部八种 ur_dashboard_msgs 消息的类型与 XCDRv1 编解码器，独立验收待完成。 [仪表板消息编解码](cdr.zh.md)

## 平台接口与多语言封装

`ur_dashboard_msgs/SafetyStatus`。读取仪表板安全状态码，包括 PROTECTIVE_STOP（3）和 SAFEGUARD_STOP（5）。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_status`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.universal_robots.v1`（默认版本 `v459520`，默认 Profile `3501097133`）
- 厂商领域 SDK 规格：`Universal Robots ur_rtde + ur_robot_driver SDK` / 协议 `Dashboard TCP + 500Hz RTDE + ROS2 XCDR1`（6 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `shoulder_pan_joint`，执行器 `shoulder_pan`，驱动 `actuator`，`nq=6 nv=6 nu=6`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`UrDashboardModeCmd`, `UrRtdeServoJCmd`, `UrToolIoPayloadCmd`, `UrRtdeReceiveTelemetry`
- 4 个子系统客户端门面：`UrDashboardClient.power_on_and_release_brakes`, `UrRtdeControlClient.send_rtde_servo_j`, `UrToolIoClient.set_tool_voltage_and_payload`, `UrRtdeReceiveClient.read_rtde_and_safety_status`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`3` 个 WireType、`1` 个 Profile、`96` 个官方记录、`114` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`RTDEControlInterface::moveJ`, `RTDEControlInterface::moveL`, `RTDEControlInterface::servoJ`, `RTDEControlInterface::speedJ`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/universal_robots/observation.h>` 与 `<uwrosv2/universal_robots/robot.h>`（前缀 `uwrosv2_universal_robots_`）
- C++98–C++26：`<uwrosv2/universal_robots/observation.hpp>` 与 `<uwrosv2/universal_robots/robot.hpp>`（命名空间 `uwrosv2::universal_robots`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/universal_robots/observation` 与 `uwrosv2/platform/universal_robots/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform universal_robots` 与目标语言后，将 `examples/universal_robots/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [ur_dashboard_msgs/msg/SafetyStatus.msg](https://github.com/UniversalRobots/Universal_Robots_ROS2_Driver/blob/262330ed9b5467a17c8ceae09567991e22d13944/ur_dashboard_msgs/msg/SafetyStatus.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
