# ABB

C、C++ 和 Rust 可编解码 25 种 ABB ROS 1 消息、22 对服务请求与响应，以及公共的 Header。 [ROS1 消息与服务记录](ros1.zh.md)

## 平台接口与多语言封装

`abb_rapid_msgs/Pos`。读取 RAPID pos 在 ROS 消息中的 X、Y、Z 三个分量。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_x`、`read_y`、`read_z`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.abb.v1`（默认版本 `v1280`，默认 Profile `66756009`）
- 厂商领域 SDK 规格：`ABB RobotWare abb_libegm + abb_librws` / 协议 `RWS REST/WebSocket + EGM UDP + ROS1`（6 DOF @ 250 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`abb_irb1200_support/urdf/irb1200_5_90.xacro`（关节 `joint_3`，执行器 ``，驱动 `urdf-joint-effort`，`nq=6 nv=6 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`AbbRwsStateCmd`, `AbbEgmJointCmd`, `AbbRapidIoCmd`, `AbbEgmControllerTelemetry`
- 4 个子系统客户端门面：`AbbRwsStateMachineClient.set_auto_motors_and_rapid`, `AbbEgmGuidanceClient.send_egm_joint_reference`, `AbbRapidIoClient.write_signal_and_symbol`, `AbbControllerMonitorClient.monitor_controller_state`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`3` 个 WireType、`2` 个 Profile、`139` 个官方记录、`127` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`508` 个原生方法（示例：`Channel::getMechanicalUnitGroupName`, `Channel::read`, `Channel::write`, `Controller::calculate`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/abb/observation.h>` 与 `<uwrosv2/abb/robot.h>`（前缀 `uwrosv2_abb_`）
- C++98–C++26：`<uwrosv2/abb/observation.hpp>` 与 `<uwrosv2/abb/robot.hpp>`（命名空间 `uwrosv2::abb`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/abb/observation` 与 `uwrosv2/platform/abb/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform abb` 与目标语言后，将 `examples/abb/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [abb_rapid_msgs/msg/Pos.msg](https://github.com/ros-industrial/abb_robot_driver_interfaces/blob/da809cd0bb6f270c0814fca07d7d4a5c0385fc39/abb_rapid_msgs/msg/Pos.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
