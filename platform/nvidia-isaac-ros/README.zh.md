# nvidia-isaac-ros 平台接口与全语言封装

`isaac_ros_tensor_list_interfaces/TensorShape`。读取张量声明的秩与带有长度前缀的 uint32 维度数组中的指定元素。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_rank`、`read_dims`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1`（默认版本 `v196864`，默认 Profile `3259767355`）
- 厂商领域 SDK 规格：`NVIDIA Isaac ROS NITROS + VisualSLAM + Nvblox SDK` / 协议 `ROS2 NITROS GXF + DDS XCDR1`（8 DOF @ 120 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `fr3_joint1`，执行器 `fr3_joint1`，驱动 `actuator`，`nq=7 nv=7 nu=7`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`NitrosGraphConfigCmd`, `VisualSlamPoseQueryCmd`, `NvbloxMeshSliceCmd`, `NitrosPerfTelemetry`
- 4 个子系统客户端门面：`NitrosGraphLifecycleClient.activate_nitros_pipeline`, `VisualSlamTrackingClient.run_visual_slam_reset`, `NvbloxReconstructionClient.update_nvblox_esdf_slice`, `NitrosPerfTelemetryClient.decode_tensor_and_slam_metrics`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`18` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`NitrosNode::onConfigure`, `NitrosNode::onActivate`, `NitrosNode::registerSupportedType`, `VisualSlamNode::RegisterImu`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/nvidia_isaac_ros/observation.h>` 与 `<uwrosv2/nvidia_isaac_ros/robot.h>`（前缀 `uwrosv2_nvidia_isaac_ros_`）
- C++98–C++26：`<uwrosv2/nvidia_isaac_ros/observation.hpp>` 与 `<uwrosv2/nvidia_isaac_ros/robot.hpp>`（命名空间 `uwrosv2::nvidia_isaac_ros`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/nvidia-isaac-ros/observation` 与 `uwrosv2/platform/nvidia-isaac-ros/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform nvidia-isaac-ros` 与目标语言后，将 `examples/nvidia-isaac-ros/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [isaac_ros_tensor_list_interfaces/msg/TensorShape.msg](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_common/blob/7bec6ae5dbb2faa11617f40226e8932a4a94e6e4/isaac_ros_tensor_list_interfaces/msg/TensorShape.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
