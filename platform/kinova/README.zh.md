# kinova 平台接口与全语言封装

`kortex_driver/ActuatorCyclic_Feedback`。读取 Kortex 生成的 ROS 执行器反馈消息中的反馈 ID、通信抖动、主板电压和电机温度。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_feedback_id_identifier`、`read_jitter_comm`、`read_voltage`、`read_temperature_motor`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.kinova.v1`（默认版本 `v518`，默认 Profile `1530776326`）
- 厂商领域 SDK 规格：`Kinova Kortex Gen3 / Gen3 Lite API` / 协议 `Kortex UDP Cyclic + TCP Router + ROS1`（7 DOF @ 1000 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint_1`，执行器 `joint_1`，驱动 `actuator`，`nq=7 nv=7 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`KortexServoingModeCmd`, `KortexCyclicActuatorCmd`, `KortexGripperFingerCmd`, `KortexCyclicTelemetry`
- 4 个子系统客户端门面：`KortexBaseConfigClient.configure_servoing_and_faults`, `KortexBaseCyclicClient.refresh_cyclic_actuator_cmd`, `KortexGripperClient.send_gripper_command`, `KortexFeedbackTelemetryClient.decode_actuator_cyclic_feedback`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`55` 个 WireType、`55` 个 Profile、`55` 个官方记录、`22` 个官方常量、`11489` 条路由（反馈 `1921` / 命令 `9568`）、`0` 个 RT 算子、`601` 个原生方法（示例：`ethcomm.Ethernet_Communication_BroadcastSendPacket`, `ethcomm.Ethernet_Communication_CloseCommunication`, `ethcomm.Ethernet_Communication_GetActiveDevice`, `ethcomm.Ethernet_Communication_GetDeviceCount`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/kinova/observation.h>` 与 `<uwrosv2/kinova/robot.h>`（前缀 `uwrosv2_kinova_`）
- C++98–C++26：`<uwrosv2/kinova/observation.hpp>` 与 `<uwrosv2/kinova/robot.hpp>`（命名空间 `uwrosv2::kinova`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/kinova/observation` 与 `uwrosv2/platform/kinova/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform kinova` 与目标语言后，将 `examples/kinova/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_Feedback.msg](https://github.com/Kinovarobotics/ros_kortex/blob/c3280d8a6a6b5d96590d51538e3f265710a6c77d/kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_Feedback.msg)
- [kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_MessageId.msg](https://github.com/Kinovarobotics/ros_kortex/blob/c3280d8a6a6b5d96590d51538e3f265710a6c77d/kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_MessageId.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
