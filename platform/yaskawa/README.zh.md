# yaskawa 平台接口与全语言封装

`motoros2_interfaces/ErrorInfo`。读取 MotoROS2 错误编号、有符号子码和时间戳，正确处理消息正文的可变长度。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_number`、`read_sub_code`、`read_datetime_sec`、`read_datetime_nanosec`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.yaskawa.v1`（默认版本 `v512`，默认 Profile `2733954916`）
- 厂商领域 SDK 规格：`Yaskawa Motoman MotoROS2 SDK (motoros2_interfaces)` / 协议 `Micro-ROS / MotoROS2 DDS XCDR1`（6 DOF @ 250 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`urdf/sia10d.urdf`（关节 `joint_s`，执行器 ``，驱动 `urdf-joint-effort`，`nq=7 nv=7 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`MotoRos2TrajModeCmd`, `MotoRos2JointTrajPtCmd`, `MotoRos2SingleIoCmd`, `MotoRos2ControllerTelemetry`
- 4 个子系统客户端门面：`MotoRos2ServoModeClient.start_trajectory_mode`, `MotoRos2TrajQueueClient.send_joint_trajectory_point`, `MotoRos2IoRegisterClient.write_single_io_address`, `MotoRos2StatusTelemetryClient.decode_error_info_and_status`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`19` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`MotoRos2::Init`, `MotoRos2::StartTrajMode`, `MotoRos2::StopTrajMode`, `MotoRos2::ResetError`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/yaskawa/observation.h>` 与 `<uwrosv2/yaskawa/robot.h>`（前缀 `uwrosv2_yaskawa_`）
- C++98–C++26：`<uwrosv2/yaskawa/observation.hpp>` 与 `<uwrosv2/yaskawa/robot.hpp>`（命名空间 `uwrosv2::yaskawa`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/yaskawa/observation` 与 `uwrosv2/platform/yaskawa/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform yaskawa` 与目标语言后，将 `examples/yaskawa/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [msg/ErrorInfo.msg](https://github.com/Yaskawa-Global/motoros2_interfaces/blob/24a63cf8a7a582c9fa6744507d605415462c9c17/msg/ErrorInfo.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
