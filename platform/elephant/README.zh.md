# elephant 平台接口与全语言封装

`myarm_communication/MyArmPumpStatus`。读取 myArm 泵状态和两个有符号引脚字段。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_status`、`read_pin1`、`read_pin2`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.elephant.v1`（默认版本 `v0`，默认 Profile `4148910398`）
- 厂商领域 SDK 规格：`Elephant Robotics MyCobot / MyArm SDK` / 协议 `Serial Binary + ROS1`（6 DOF @ 100 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`mycobot_pro/mycobotpro450_gazebo/config/mycobot_pro_450_force_gripper.urdf`（关节 `joint1`，执行器 ``，驱动 `urdf-joint-effort`，`nq=12 nv=12 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`MyCobotPowerModeCmd`, `MyCobotAnglesSpeedCmd`, `MyCobotGripperIoCmd`, `MyCobotStatusTelemetry`
- 4 个子系统客户端门面：`MyCobotPowerServoClient.power_on_and_enable_fresh_mode`, `MyCobotJointAnglesClient.send_joint_angles`, `MyCobotGripperPumpClient.control_gripper_and_pump`, `MyCobotStatusTelemetryClient.decode_pump_and_servo_state`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`196` 个 WireType、`43` 个 Profile、`196` 个官方记录、`130` 个官方常量、`12161` 条路由（反馈 `2489` / 命令 `9672`）、`0` 个 RT 算子、`5187` 个原生方法（示例：`ChassisControl/close`, `ChassisControl/get_base_version`, `ChassisControl/get_power_voltage`, `ChassisControl/get_ultrasonic_value`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/elephant/observation.h>` 与 `<uwrosv2/elephant/robot.h>`（前缀 `uwrosv2_elephant_`）
- C++98–C++26：`<uwrosv2/elephant/observation.hpp>` 与 `<uwrosv2/elephant/robot.hpp>`（命名空间 `uwrosv2::elephant`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/elephant/observation` 与 `uwrosv2/platform/elephant/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform elephant` 与目标语言后，将 `examples/elephant/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [myArm/myarm_communication/msg/MyArmPumpStatus.msg](https://github.com/elephantrobotics/mycobot_ros/blob/3a0357d2afec2706c299f6d51ac46b6b128067f8/myArm/myarm_communication/msg/MyArmPumpStatus.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
