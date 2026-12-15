# nvidia-groot 平台接口与全语言封装

`DROID observation.state`。读取 GR00T 演示数据集中的一行 DROID 状态。传入已解出的 17 个小端 float32。末端执行器占 [0,9)，夹爪占 [9,10)，七个关节占 [10,17)。

输入为上述字段或记录的小端字节序列。只读字段访问器为 `read_eef_9d`、`read_gripper_position`、`read_joint_position`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.nvidia-groot.v1`（默认版本 `v65536`，默认 Profile `3366076661`）
- 厂商领域 SDK 规格：`NVIDIA Isaac GR00T N1 Foundation VLA Policy SDK` / 协议 `Packed DROID Tensor + ZMQ/ROS2`（16 DOF @ 100 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `left_hip_pitch_joint`，执行器 `left_hip_pitch_joint`，驱动 `actuator`，`nq=36 nv=35 nu=29`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`GrootPolicyConfigCmd`, `GrootActionChunkCmd`, `GrootObservationTokenCmd`, `GrootInferenceTelemetry`
- 4 个子系统客户端门面：`GrootPolicyLifecycleClient.load_and_warmup_policy`, `GrootActionChunkClient.validate_and_dispatch_action_chunk`, `GrootObservationTokenClient.encode_multi_modal_observation`, `GrootInferenceTelemetryClient.monitor_policy_latency`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`18` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`Gr00tPolicy::load_from_pretrained`, `Gr00tPolicy::get_action`, `Gr00tPolicy::reset`, `Gr00tPolicy::get_modality_config`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/nvidia_groot/observation.h>` 与 `<uwrosv2/nvidia_groot/robot.h>`（前缀 `uwrosv2_nvidia_groot_`）
- C++98–C++26：`<uwrosv2/nvidia_groot/observation.hpp>` 与 `<uwrosv2/nvidia_groot/robot.hpp>`（命名空间 `uwrosv2::nvidia_groot`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/nvidia-groot/observation` 与 `uwrosv2/platform/nvidia-groot/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform nvidia-groot` 与目标语言后，将 `examples/nvidia-groot/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [demo_data/droid_sample/meta/modality.json](https://github.com/NVIDIA/Isaac-GR00T/blob/dac54b313160c201c450f97df0fd74ebd379c892/demo_data/droid_sample/meta/modality.json)
- [demo_data/droid_sample/meta/info.json](https://github.com/NVIDIA/Isaac-GR00T/blob/dac54b313160c201c450f97df0fd74ebd379c892/demo_data/droid_sample/meta/info.json)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
