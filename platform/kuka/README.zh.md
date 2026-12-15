# kuka 平台接口与全语言封装

`kuka_driver_interfaces/KssStatus`。读取报告的 RSI 周期（1 为 4 ms，2 为 12 ms）、驱动电源、防护停止和操作模式。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_cycle_time`、`read_drives_powered`、`read_guard_stop`、`read_operation_mode`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.kuka.v1`（默认版本 `v131072`，默认 Profile `1645821729`）
- 厂商领域 SDK 规格：`KUKA LBR iiwa FRI + RSI + KSS Driver SDK` / 协议 `FRI UDP 1kHz + RSI XML + ROS2`（7 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint1`，执行器 `actuator1`，驱动 `actuator`，`nq=7 nv=7 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`KukaFriSessionModeCmd`, `KukaFriJointTorqueCmd`, `KukaRsiCartesianCmd`, `KukaFriMonitorTelemetry`
- 4 个子系统客户端门面：`KukaFriSessionClient.configure_fri_session_mode`, `KukaFriJointOverlayClient.send_fri_joint_impedance_cmd`, `KukaRsiCartesianIoClient.send_rsi_cartesian_corr`, `KukaFriMonitorClient.read_kss_and_fri_telemetry`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`67` 个 WireType、`104` 个 Profile、`67` 个官方记录、`76` 个官方常量、`3575` 条路由（反馈 `1850` / 命令 `1725`）、`0` 个 RT 算子、`24` 个原生方法（示例：`kuka.fri.CartesianVector`, `kuka.fri.ConnectionInfo`, `kuka.fri.FRICommandMessage`, `kuka.fri.FRIMonitoringMessage`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/kuka/observation.h>` 与 `<uwrosv2/kuka/robot.h>`（前缀 `uwrosv2_kuka_`）
- C++98–C++26：`<uwrosv2/kuka/observation.hpp>` 与 `<uwrosv2/kuka/robot.hpp>`（命名空间 `uwrosv2::kuka`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/kuka/observation` 与 `uwrosv2/platform/kuka/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform kuka` 与目标语言后，将 `examples/kuka/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [kuka_driver_interfaces/msg/KssStatus.msg](https://github.com/kuka-ros/kuka_drivers/blob/15fbb6941356390c38bbd135a0676dfd96a050c0/kuka_driver_interfaces/msg/KssStatus.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
