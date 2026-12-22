# fanuc 平台接口与全语言封装

`fanuc_msgs/ForceSensor`。读取单位为牛顿的力、单位为牛米的力矩与传感器类型（2 表示外接）。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_force_x`、`read_force_z`、`read_moment_z`、`read_fs_type`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.fanuc.v1`（默认版本 `v132352`，默认 Profile `1130163310`）
- 厂商领域 SDK 规格：`FANUC Stream Motion (8ms) + RMI SDK` / 协议 `UDP Stream Motion + TCP RMI + ROS2`（6 DOF @ 125 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `J1`，执行器 `J1`，驱动 `actuator`，`nq=6 nv=6 nu=6`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`FanucRmiModeCmd`, `FanucStreamJointCmd`, `FanucToolIoRegCmd`, `FanucStreamStatusTelemetry`
- 4 个子系统客户端门面：`FanucRmiControllerClient.initialize_rmi_and_start_stream`, `FanucStreamMotionClient.send_stream_joint_command`, `FanucToolIoRegisterClient.write_register_or_dout`, `FanucStreamStatusClient.read_force_and_stream_status`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`151` 个 WireType、`28` 个 Profile、`151` 个官方记录、`102` 个官方常量、`1274` 条路由（反馈 `449` / 命令 `825`）、`0` 个 RT 算子、`65` 个原生方法（示例：`fanuc_stream/msg/CommandPacket`, `fanuc_stream/msg/ControllerCapabilityPacket`, `fanuc_stream/msg/ControllerCapabilityResultPacket`, `fanuc_stream/msg/ForceSensorConfigPacket`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/fanuc/observation.h>` 与 `<uwrosv2/fanuc/robot.h>`（前缀 `uwrosv2_fanuc_`）
- C++98–C++26：`<uwrosv2/fanuc/observation.hpp>` 与 `<uwrosv2/fanuc/robot.hpp>`（命名空间 `uwrosv2::fanuc`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/fanuc/observation` 与 `uwrosv2/platform/fanuc/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform fanuc` 与目标语言后，将 `examples/fanuc/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [fanuc_msgs/msg/ForceSensor.msg](https://github.com/FANUC-CORPORATION/fanuc_driver/blob/da5db3f611cdc9dffe687e056c4e79bea584bf5c/fanuc_msgs/msg/ForceSensor.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
