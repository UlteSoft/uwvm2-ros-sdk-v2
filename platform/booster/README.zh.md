# booster 平台接口与全语言封装

`booster_interface/ImuState`。读取三元素数组中的姿态角、角速度或加速度分量。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_rpy`、`read_gyro`、`read_acc`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.booster.v1`（默认版本 `v0`，默认 Profile `1381128135`）
- 厂商领域 SDK 规格：`Booster Robotics B1/T1 Humanoid SDK` / 协议 `FastDDS + ROS2 XCDR1`（23 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `AAHead_yaw`，执行器 `AAHead_yaw`，驱动 `actuator`，`nq=30 nv=29 nu=23`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`BoosterLocoModeCmd`, `BoosterLowMotorCmd`, `BoosterHeadHandAuxCmd`, `BoosterDiagTelemetry`
- 4 个子系统客户端门面：`BoosterLocoModeClient.change_locomotion_mode`, `BoosterLowMotorClient.publish_low_level_motor_cmd`, `BoosterHeadHandAuxClient.rotate_head_and_control_hand`, `BoosterDiagTelemetryClient.decode_imu_and_motor_diag`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`44` 个 WireType、`3` 个 Profile、`44` 个官方记录、`22` 个官方常量、`256` 条路由（反馈 `77` / 命令 `179`）、`0` 个 RT 算子、`16` 个原生方法（示例：`B1LocoClient::Init`, `B1LocoClient::ChangeMode`, `B1LocoClient::Move`, `B1LocoClient::RotateHead`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/booster/observation.h>` 与 `<uwrosv2/booster/robot.h>`（前缀 `uwrosv2_booster_`）
- C++98–C++26：`<uwrosv2/booster/observation.hpp>` 与 `<uwrosv2/booster/robot.hpp>`（命名空间 `uwrosv2::booster`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/booster/observation` 与 `uwrosv2/platform/booster/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform booster` 与目标语言后，将 `examples/booster/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [src/interface/booster_ros2_interface/msg/ImuState.msg](https://github.com/BoosterRobotics/robocup_demo/blob/fa4f31ccb4428a9e60e90b4f54eb80499caeb0ca/src/interface/booster_ros2_interface/msg/ImuState.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
