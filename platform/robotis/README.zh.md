# robotis 平台接口与全语言封装

`turtlebot3_msgs/SensorState`。从含可变长度消息头的 TurtleBot3 状态中读取碰撞开关位掩码、带符号轮编码器和电池字段。

输入为从第一个字段开始的 ROS 1 紧凑序列化消息正文。只读字段访问器为 `read_bumper`、`read_left_encoder`、`read_right_encoder`、`read_battery`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.robotis.v1`（默认版本 `v66054`，默认 Profile `169880558`）
- 厂商领域 SDK 规格：`ROBOTIS Dynamixel SDK 2.0 + TurtleBot3 SDK` / 协议 `Dynamixel Protocol 2.0 + ROS1/ROS2`（6 DOF @ 250 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `head_pan`，执行器 `head_pan_act`，驱动 `actuator`，`nq=27 nv=26 nu=20`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`DynamixelOperatingModeCmd`, `DynamixelSyncGoalCmd`, `DynamixelRegisterIoCmd`, `DynamixelBusTelemetry`
- 4 个子系统客户端门面：`DynamixelTorqueModeClient.set_operating_mode_and_torque`, `DynamixelSyncWriteClient.group_sync_write_goal_positions`, `DynamixelControlTableClient.write_control_table_register`, `DynamixelBusTelemetryClient.decode_turtle_bot3_sensor_state`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`2` 个 Profile、`18` 个官方记录、`16` 个官方常量、`6` 条路由（反馈 `2` / 命令 `4`）、`0` 个 RT 算子、`16` 个原生方法（示例：`PortHandler::openPort`, `PortHandler::setBaudRate`, `PacketHandler::ping`, `PacketHandler::write1ByteTxRx`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/robotis/observation.h>` 与 `<uwrosv2/robotis/robot.h>`（前缀 `uwrosv2_robotis_`）
- C++98–C++26：`<uwrosv2/robotis/observation.hpp>` 与 `<uwrosv2/robotis/robot.hpp>`（命名空间 `uwrosv2::robotis`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/robotis/observation` 与 `uwrosv2/platform/robotis/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform robotis` 与目标语言后，将 `examples/robotis/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [msg/SensorState.msg](https://github.com/ROBOTIS-GIT/turtlebot3_msgs/blob/76e78b0a34e07cf1dd16dafdc54c44f35c5b83eb/msg/SensorState.msg)
- [msg/Header.msg](https://github.com/ros/std_msgs/blob/34198520757d1aab358118a0ef294fe2609fde33/msg/Header.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
