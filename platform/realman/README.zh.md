# realman 平台接口与全语言封装

`rm_ros_interfaces/Jointerrorcode`。读取指定关节的 16 位错误码及消息单独报告的自由度数。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_joint_error`、`read_dof`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.realman.v1`（默认版本 `v131584`，默认 Profile `1788676199`）
- 厂商领域 SDK 规格：`RealMan RM65 / RM75 Gen3 Robotics SDK (rm_ros2)` / 协议 `RM Socket TCP/UDP CANFD + ROS2 XCDR1`（7 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`urdf/rm_65.urdf`（关节 `joint1`，执行器 ``，驱动 `urdf-joint-effort`，`nq=6 nv=6 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`RealmanArmEnableCmd`, `RealmanMoveJServoCmd`, `RealmanForceGripperCmd`, `RealmanArmTelemetry`
- 4 个子系统客户端门面：`RealmanArmStateClient.set_arm_power_and_collision`, `RealmanCanfdMoveClient.send_movej_canfd`, `RealmanForceGripperClient.pick_gripper_and_zero_force`, `RealmanRealtimeTelemetryClient.decode_joint_error_and_state`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`18` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`RM_Arm::rm_create_robot_arm`, `RM_Arm::rm_get_arm_software_info`, `RM_Arm::rm_movej`, `RM_Arm::rm_movel`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/realman/observation.h>` 与 `<uwrosv2/realman/robot.h>`（前缀 `uwrosv2_realman_`）
- C++98–C++26：`<uwrosv2/realman/observation.hpp>` 与 `<uwrosv2/realman/robot.hpp>`（命名空间 `uwrosv2::realman`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/realman/observation` 与 `uwrosv2/platform/realman/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform realman` 与目标语言后，将 `examples/realman/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [rm_ros_interfaces/msg/Jointerrorcode.msg](https://github.com/RealManRobot/ros2_rm_robot/blob/5fc226e93358e73c165b2af54b583389f813049e/rm_ros_interfaces/msg/Jointerrorcode.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
