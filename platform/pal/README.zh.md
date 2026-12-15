# pal 平台接口与全语言封装

`pal_device_msgs/BatteryState`。读取 PAL 电量等级和百分比，其中 MEDIUM 的值为 3。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_charge_state`、`read_battery_percentage`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.pal.v1`（默认版本 `v3840`，默认 Profile `3372065317`）
- 厂商领域 SDK 规格：`PAL Robotics TIAGo / TALOS SDK (pal_msgs + play_motion)` / 协议 `ROS1 / ROS2 Control + play_motion2`（14 DOF @ 200 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene_motor.xml`（关节 `arm_1_joint`，执行器 `arm_1_joint_motor`，驱动 `actuator`，`nq=29 nv=28 nu=14`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`PalPlayMotionModeCmd`, `PalWholeBodyJointCmd`, `PalGripperSpeechCmd`, `PalControllerTelemetry`
- 4 个子系统客户端门面：`PalMotionManagerClient.execute_play_motion_preset`, `PalWholeBodyTrajClient.send_torso_and_arm_goal`, `PalGripperTtsClient.command_gripper_and_tts`, `PalDiagnosticsClient.read_battery_and_diagnostics`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`18` 个官方记录、`13` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`PlayMotionClient::sendGoal`, `PlayMotionClient::cancelMotion`, `PlayMotionClient::isMotionAvailable`, `ControllerManager::switchControllers`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/pal/observation.h>` 与 `<uwrosv2/pal/robot.h>`（前缀 `uwrosv2_pal_`）
- C++98–C++26：`<uwrosv2/pal/observation.hpp>` 与 `<uwrosv2/pal/robot.hpp>`（命名空间 `uwrosv2::pal`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/pal/observation` 与 `uwrosv2/platform/pal/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform pal` 与目标语言后，将 `examples/pal/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [pal_device_msgs/msg/BatteryState.msg](https://github.com/pal-robotics/pal_msgs/blob/a9b3d52908626e0cf1f230b4dc4a962299d232f3/pal_device_msgs/msg/BatteryState.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
