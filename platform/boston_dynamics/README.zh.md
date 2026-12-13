# boston_dynamics 平台接口与全语言封装

`bosdyn.api.PointCloud.data`。读取 Spot 点云的 XYZ_32F 数据字段。每个点包含三个连续的小端 float32。传入已提取的 protobuf 字节字段和从零开始的点索引。

输入为上述字段或记录的小端字节序列。只读字段访问器为 `read_x`、`read_y`、`read_z`；同时在全部 33 种 SDK 语言中提供双向 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及完整官方对齐的领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.boston_dynamics.v1`（默认版本 `v327681`，默认 Profile `535878328`）
- 厂商领域 SDK 规格：`Boston Dynamics bosdyn.client Spot SDK` / 协议 `Protobuf over gRPC + ROS2`（12 DOF @ 100 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `fl_hx`，执行器 `fl_hx`，驱动 `actuator`，`nq=19 nv=18 nu=12`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`SpotLeasePowerCmd`, `SpotSe2VelocityCmd`, `SpotArmClawCmd`, `SpotMetricsTelemetry`
- 4 个子系统客户端门面：`SpotLeasePowerClient.acquire_lease_and_power_on`, `SpotMobilityCommandClient.send_se2_velocity_command`, `SpotArmGripperClient.command_arm_claw_gripper`, `SpotStateMetricsClient.poll_robot_state_and_cloud`
- 官方 API 100% 对等指标：`1319` 个 WireType、`3` 个 Profile、`1319` 个官方记录、`14` 个官方常量、`599` 条路由（反馈 `170` / 命令 `429`）、`0` 个 RT 算子、`16` 个原生方法（示例：`LeaseClient::AcquireLease`, `LeaseClient::ReturnLease`, `LeaseKeepAlive::Start`, `EstopClient::RegisterEndpoint`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/boston_dynamics/observation.h>` 与 `<uwrosv2/boston_dynamics/robot.h>`（前缀 `uwrosv2_boston_dynamics_`）
- C++98–C++26：`<uwrosv2/boston_dynamics/observation.hpp>` 与 `<uwrosv2/boston_dynamics/robot.hpp>`（命名空间 `uwrosv2::boston_dynamics`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/boston_dynamics/observation` 与 `uwrosv2/platform/boston_dynamics/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：全部 33 种语言均已完整生成封装与可运行示例。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform boston_dynamics` 与目标语言后，将 `examples/boston_dynamics/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [protos/bosdyn/api/point_cloud.proto](https://github.com/boston-dynamics/spot-sdk/blob/16a98aae3b818082288504c6e53b59a67666aaeb/protos/bosdyn/api/point_cloud.proto)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
