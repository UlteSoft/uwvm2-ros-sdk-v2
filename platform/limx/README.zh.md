# limx 平台接口与全语言封装

`limxsdk::msg::perception_msgs::HeightEstimateResult`。从 LimX 小端 mros 消息读取高度估计和消息头序号，并校验末尾的说明字符串。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_estimate_height`、`read_header_seq`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.limx.v1`（默认版本 `v65536`，默认 Profile `1313700722`）
- 厂商领域 SDK 规格：`LimX Dynamics Tron1 / PointFoot C++ & ROS2 SDK` / 协议 `UDP LowLevel + ROS1/ROS2`（12 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`xml/robot.xml`（关节 `hip_L_Joint`，执行器 `hip_L_Joint`，驱动 `actuator`，`nq=13 nv=12 nu=6`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`LimxLocomotionModeCmd`, `LimxPointFootMotorCmd`, `LimxSensorCalibCmd`, `LimxDiagnosticTelemetry`
- 4 个子系统客户端门面：`LimxStandLifecycleClient.switch_locomotion_mode`, `LimxLowLevelMotorClient.publish_robot_cmd`, `LimxImuCalibrationClient.trigger_perception_and_calib`, `LimxDiagnosticTelemetryClient.decode_height_and_diag`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`18` 个官方记录、`13` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`PointFoot::getInstance`, `PointFoot::init`, `PointFoot::subscribeRobotState`, `PointFoot::publishRobotCmd`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/limx/observation.h>` 与 `<uwrosv2/limx/robot.h>`（前缀 `uwrosv2_limx_`）
- C++98–C++26：`<uwrosv2/limx/observation.hpp>` 与 `<uwrosv2/limx/robot.hpp>`（命名空间 `uwrosv2::limx`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/limx/observation` 与 `uwrosv2/platform/limx/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform limx` 与目标语言后，将 `examples/limx/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [include/limxsdk/msg/perception_msgs/HeightEstimateResult.h](https://github.com/limxdynamics/limxsdk-lowlevel/blob/61624b58663b47928717069ff0eab2f1c85ec733/include/limxsdk/msg/perception_msgs/HeightEstimateResult.h)
- [include/limxsdk/codec/codec.h](https://github.com/limxdynamics/limxsdk-lowlevel/blob/61624b58663b47928717069ff0eab2f1c85ec733/include/limxsdk/codec/codec.h)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
