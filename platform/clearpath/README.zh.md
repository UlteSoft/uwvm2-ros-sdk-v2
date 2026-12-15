# clearpath 平台接口与全语言封装

`clearpath_dock_msgs/DockState`。读取充电座对接状态。上游枚举中 DOCKED 为 1，FAILED 为 3。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_state`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.clearpath.v1`（默认版本 `v132864`，默认 Profile `2557357624`）
- 厂商领域 SDK 规格：`Clearpath Robotics Platform + Dock ROS 2 SDK` / 协议 `ROS1 / ROS2 DDS XCDR1`（4 DOF @ 100 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`husky_description/urdf/base.urdf.xacro`（关节 `joint_front_left_wheel`，执行器 ``，驱动 `urdf-joint-effort`，`nq=11 nv=10 nu=0`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`ClearpathPlatformModeCmd`, `ClearpathCmdVelDriveCmd`, `ClearpathDockLightCmd`, `ClearpathBmsTelemetry`
- 4 个子系统客户端门面：`ClearpathPlatformModeClient.configure_safety_and_drive_mode`, `ClearpathDriveMotionClient.publish_velocity_twist`, `ClearpathDockLightingClient.trigger_dock_and_lights`, `ClearpathBmsTelemetryClient.decode_dock_and_battery`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`96` 个 WireType、`6` 个 Profile、`96` 个官方记录、`326` 个官方常量、`1240` 条路由（反馈 `514` / 命令 `726`）、`0` 个 RT 算子、`16` 个原生方法（示例：`PlatformController::SetStopStatus`, `PlatformController::SendCmdVel`, `PlatformController::SetLights`, `PlatformController::SetFanControl`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/clearpath/observation.h>` 与 `<uwrosv2/clearpath/robot.h>`（前缀 `uwrosv2_clearpath_`）
- C++98–C++26：`<uwrosv2/clearpath/observation.hpp>` 与 `<uwrosv2/clearpath/robot.hpp>`（命名空间 `uwrosv2::clearpath`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/clearpath/observation` 与 `uwrosv2/platform/clearpath/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform clearpath` 与目标语言后，将 `examples/clearpath/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [clearpath_outdoornav_msgs/clearpath_dock_msgs/msg/DockState.msg](https://github.com/clearpathrobotics/clearpath_msgs/blob/c17b52e7ba7061310493b43d5b1cd4ffd33cc9b6/clearpath_outdoornav_msgs/clearpath_dock_msgs/msg/DockState.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
