# fourier 平台接口与全语言封装

`simulator_pub_msg`。解码 Fourier Aurora MuJoCo 仿真反馈，包括 LCM 指纹、有符号电机数量以及大端编码的关节和接触值。

输入为从 8 字节类型指纹开始的大端 LCM 消息正文。只读字段访问器为 `read_timestamp`、`read_q`、`read_q_dot`、`read_lf_touch`、`read_rf_touch`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.fourier.v1`（默认版本 `v262401`，默认 Profile `2370013281`）
- 厂商领域 SDK 规格：`Fourier Intelligence Aurora GR-1 / GR-2 SDK` / 协议 `LCM Big-Endian Wire + ROS2 XCDR1`（32 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`scene.xml`（关节 `left_hip_pitch_joint`，执行器 `left_hip_pitch_link`，驱动 `actuator`，`nq=30 nv=29 nu=23`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`FourierFsmStateCmd`, `FourierWholeBodyPdCmd`, `FourierDexHandCmd`, `FourierAuroraTelemetry`
- 4 个子系统客户端门面：`FourierFsmLifecycleClient.set_aurora_fsm_state`, `FourierWholeBodyPdClient.set_joint_pd_command`, `FourierDexHandClient.set_dex_hand_fingers`, `FourierAuroraTelemetryClient.decode_aurora_state`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`45` 个 WireType、`107` 个 Profile、`45` 个官方记录、`13` 个官方常量、`7172` 条路由（反馈 `229` / 命令 `6943`）、`0` 个 RT 算子、`16` 个原生方法（示例：`AuroraClient::Init`, `AuroraClient::SetFsmState`, `AuroraClient::GetFsmState`, `AuroraClient::SetVelocityCommand`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/fourier/observation.h>` 与 `<uwrosv2/fourier/robot.h>`（前缀 `uwrosv2_fourier_`）
- C++98–C++26：`<uwrosv2/fourier/observation.hpp>` 与 `<uwrosv2/fourier/robot.hpp>`（命名空间 `uwrosv2::fourier`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/fourier/observation` 与 `uwrosv2/platform/fourier/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform fourier` 与目标语言后，将 `examples/fourier/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [sim/mujoco/simulator_pub_msg.py](https://github.com/FFTAI/fourier_aurora_sdk/blob/b434869719ae256d02d8285e88ea2b22c1515602/sim/mujoco/simulator_pub_msg.py)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
