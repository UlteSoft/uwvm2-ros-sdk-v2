# agibot 平台接口与全语言封装

`aimdk_msgs/JointState`。跳过可变长度的关节名后读取位置、速度、力和末尾的 16 位错误码。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_position`、`read_velocity`、`read_effort`、`read_error_code`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.agibot.v1`（默认版本 `v65536`，默认 Profile `0`）
- 厂商领域 SDK 规格：`AgiBot AimDK Humanoid & Dual-Arm SDK` / 协议 `ROS2 DDS XCDR1 + AimRT Proto/JSON`（32 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `left_hip_pitch_joint`，执行器 `motor_left_hip_pitch_joint`，驱动 `actuator`，`nq=38 nv=37 nu=31`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`AimdkLifecycleCmd`, `AimdkWholeBodyJointCmd`, `AimdkDexHandCmd`, `AimdkSystemTelemetry`
- 4 个子系统客户端门面：`AimdkLifecycleClient.transition_mc_action`, `AimdkWholeBodyMotionClient.publish_whole_body_joints`, `AimdkDexHandEffectorClient.set_dex_hand_grasp`, `AimdkSystemTelemetryClient.decode_system_telemetry`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`133` 个 WireType、`5` 个 Profile、`133` 个官方记录、`176` 个官方常量、`358` 条路由（反馈 `200` / 命令 `158`）、`0` 个 RT 算子、`18` 个原生方法（示例：`AimdkClient::GetMcAction`, `AimdkClient::SetMcAction`, `AimdkClient::SetMcPreset`, `AimdkClient::SetMcInputSource`）
- 线缆编码 / 解码原语：`cdr.encode` / `cdr.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/agibot/observation.h>` 与 `<uwrosv2/agibot/robot.h>`（前缀 `uwrosv2_agibot_`）
- C++98–C++26：`<uwrosv2/agibot/observation.hpp>` 与 `<uwrosv2/agibot/robot.hpp>`（命名空间 `uwrosv2::agibot`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/agibot/observation` 与 `uwrosv2/platform/agibot/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform agibot` 与目标语言后，将 `examples/agibot/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [src/aimdk_msgs/interface/robot/hal/msg/JointState.msg](https://x2-aimdk.agibot.com/downloads/aimdk-sdk-v1_0_0-aimdk-aarch64-a424add7-artifacts.zip)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
