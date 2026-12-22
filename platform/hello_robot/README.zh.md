# hello_robot 平台接口与全语言封装

`Wacc_Protocol_P0.unpack_status`。读取 Stretch 腕部加速度计在小端主机上的 P0 状态正文，输入从 RPC 标识或可选扩展之后开始。时间戳为主机转换前的设备计数。

输入为上述字段或记录的小端字节序列。只读字段访问器为 `read_ax`、`read_az`、`read_a0`、`read_single_tap_count`、`read_timestamp`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.hello_robot.v1`（默认版本 `v512`，默认 Profile `2260725097`）
- 厂商领域 SDK 规格：`Hello Robot Stretch Body / Stretch ROS 2 SDK` / 协议 `Wacc P0 USB Binary + ROS2`（5 DOF @ 100 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `joint_head_pan`，执行器 `head_pan`，驱动 `actuator`，`nq=31 nv=29 nu=8`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`StretchRunstopModeCmd`, `StretchMobileArmCmd`, `StretchDexWristGripperCmd`, `StretchRobotTelemetry`
- 4 个子系统客户端门面：`StretchHomingModeClient.home_and_set_runstop`, `StretchBaseLiftArmClient.move_base_lift_and_arm`, `StretchWristGripperHeadClient.set_dex_wrist_and_gripper`, `StretchTelemetryClient.unpack_wacc_status`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`120` 个 WireType、`175` 个 Profile、`120` 个官方记录、`103` 个官方常量、`9280` 条路由（反馈 `416` / 命令 `8864`）、`0` 个 RT 算子、`1083` 个原生方法（示例：`AbstractRobotClient.at_goal`, `AbstractRobotClient.execute_trajectory`, `AbstractRobotClient.get_base_pose`, `AbstractRobotClient.get_pose_graph`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/hello_robot/observation.h>` 与 `<uwrosv2/hello_robot/robot.h>`（前缀 `uwrosv2_hello_robot_`）
- C++98–C++26：`<uwrosv2/hello_robot/observation.hpp>` 与 `<uwrosv2/hello_robot/robot.hpp>`（命名空间 `uwrosv2::hello_robot`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/hello_robot/observation` 与 `uwrosv2/platform/hello_robot/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform hello_robot` 与目标语言后，将 `examples/hello_robot/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [body/stretch_body/wacc.py](https://github.com/hello-robot/stretch_body/blob/92c9db0cc9ade6535f822e83bbf10cbd0c68136a/body/stretch_body/wacc.py)
- [body/stretch_body/transport.py](https://github.com/hello-robot/stretch_body/blob/92c9db0cc9ade6535f822e83bbf10cbd0c68136a/body/stretch_body/transport.py)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
