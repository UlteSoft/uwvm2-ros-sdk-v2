# nvidia-isaac-sim 平台接口与全语言封装

`Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock`。读取 Isaac Sim ROS2 Publish Clock 图节点输出的时钟消息。该节点的 timeStamp 输入以秒为单位。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_clock_sec`、`read_clock_nanosec`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1`（默认版本 `v262656`，默认 Profile `3884460128`）
- 厂商领域 SDK 规格：`NVIDIA Isaac Sim OmniGraph ROS2 Bridge SDK` / 协议 `ROS2 DDS XCDR1 + SimulationControl`（8 DOF @ 240 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`nv_humanoid.xml`（关节 `left_elbow`，执行器 `left_elbow`，驱动 `actuator`，`nq=28 nv=27 nu=21`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`IsaacSimStepModeCmd`, `IsaacSimArticulationCmd`, `IsaacSimSensorRigCmd`, `IsaacSimPhysicsTelemetry`
- 4 个子系统客户端门面：`IsaacSimTimelineClient.set_simulation_timeline`, `IsaacSimArticulationClient.command_articulation_joints`, `IsaacSimSensorCaptureClient.configure_rtx_sensor_rig`, `IsaacSimPhysicsTelemetryClient.decode_sim_clock_telemetry`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`19` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`SimulationContext::play`, `SimulationContext::pause`, `SimulationContext::step`, `SimulationContext::reset`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/nvidia_isaac_sim/observation.h>` 与 `<uwrosv2/nvidia_isaac_sim/robot.h>`（前缀 `uwrosv2_nvidia_isaac_sim_`）
- C++98–C++26：`<uwrosv2/nvidia_isaac_sim/observation.hpp>` 与 `<uwrosv2/nvidia_isaac_sim/robot.hpp>`（命名空间 `uwrosv2::nvidia_isaac_sim`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/nvidia-isaac-sim/observation` 与 `uwrosv2/platform/nvidia-isaac-sim/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform nvidia-isaac-sim` 与目标语言后，将 `examples/nvidia-isaac-sim/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [source/extensions/isaacsim.ros2.nodes/nodes/OgnROS2PublishClock.ogn](https://github.com/isaac-sim/IsaacSim/blob/87c95274f50836068b44eeb030bf62aa2108bdf8/source/extensions/isaacsim.ros2.nodes/nodes/OgnROS2PublishClock.ogn)
- [rosgraph_msgs/msg/Clock.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/rosgraph_msgs/msg/Clock.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
