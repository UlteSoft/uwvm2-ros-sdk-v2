# dobot 平台接口与全语言封装

`dobot_msgs_v4/RobotStatus`。分别读取六轴 V4 状态消息中的使能标志和连接标志。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_is_enable`、`read_is_connected`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.dobot.v1`（默认版本 `v263685`，默认 Profile `1184024337`）
- 厂商领域 SDK 规格：`Dobot CR / Nova / Magician V4 SDK` / 协议 `TCP JSON/Binary + ROS2 XCDR1`（6 DOF @ 250 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`urdf/cr16_robot.urdf`（关节 `joint1`，执行器 ``，驱动 `urdf-joint-effort`，`nq=6 nv=6 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`DobotDashboardModeCmd`, `DobotMovJServoCmd`, `DobotToolIoCmd`, `DobotRealtimeTelemetry`
- 4 个子系统客户端门面：`DobotDashboardClient.enable_and_clear_error`, `DobotMotionMoveClient.send_mov_j_or_servo_j`, `DobotToolIoGripperClient.set_tool_digital_output`, `DobotRealtimeTelemetryClient.read_robot_status_packet`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`294` 个 WireType、`14` 个 Profile、`294` 个官方记录、`40` 个官方常量、`1206` 条路由（反馈 `72` / 命令 `1134`）、`0` 个 RT 算子、`16` 个原生方法（示例：`DobotDashboard::EnableRobot`, `DobotDashboard::DisableRobot`, `DobotDashboard::ClearError`, `DobotDashboard::ResetRobot`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/dobot/observation.h>` 与 `<uwrosv2/dobot/robot.h>`（前缀 `uwrosv2_dobot_`）
- C++98–C++26：`<uwrosv2/dobot/observation.hpp>` 与 `<uwrosv2/dobot/robot.hpp>`（命名空间 `uwrosv2::dobot`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/dobot/observation` 与 `uwrosv2/platform/dobot/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform dobot` 与目标语言后，将 `examples/dobot/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [dobot_msgs_v4/msg/RobotStatus.msg](https://github.com/Dobot-Arm/DOBOT_6Axis_ROS2_V4/blob/ec201c40d5db63185a3593ec9c39f80fe25aa527/dobot_msgs_v4/msg/RobotStatus.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
