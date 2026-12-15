# ubtech 平台接口与全语言封装

`grab_demo_msgs/GraspCandidate`。读取感知节点报告的检测置信度及候选位置的高度，校验两个带时间戳的坐标系以及分组、类别字符串。

输入为含封装头的 ROS 2 CDR1 消息，支持大端和小端。只读字段访问器为 `read_confidence`、`read_pose_pose_position_z`；同时在各语言绑定中提供 `ObservationRecord`、`DriverEnvelope`、`AGP\1` 48 字节双页批处理、`RobotClient` 以及领域子系统封装。

- 宿主扩展模块：`uwvm_ros_v2.platform_extension.ubtech.v1`（默认版本 `v65536`，默认 Profile `4288009472`）
- 厂商领域 SDK 规格：`UBTECH Walker Humanoid + TK_SDK` / 协议 `ROS2 DDS XCDR1`（32 DOF @ 500 Hz）
- MuJoCo 3.9.0 闭环仿真模型：`mjcf/tienkung.xml`（关节 `hip_roll_l_joint`，执行器 `hip_roll_l_joint1`，驱动 `actuator`，`nq=27 nv=26 nu=20`，288B Submit / 40B Result / 超限拒收码 `13`）
- 4 个 24B 类型化领域记录：`WalkerGaitModeCmd`, `WalkerLimbJointCmd`, `WalkerHandGraspCmd`, `WalkerHumanoidTelemetry`
- 4 个子系统客户端门面：`WalkerGaitLifecycleClient.switch_walker_gait_mode`, `WalkerLimbMotionClient.publish_limb_joint_target`, `WalkerHandGraspClient.execute_grasp_candidate`, `WalkerHumanoidTelemetryClient.decode_walker_telemetry`

清单列出已登记的名称。高层观测对象只映射所列字段，重新编码时可能丢失其他字段。完整接口、原厂仿真和设备行为需要逐版本验收。

- 接口清单：`1` 个 WireType、`1` 个 Profile、`18` 个官方记录、`13` 个官方常量、`3` 条路由（反馈 `1` / 命令 `2`）、`0` 个 RT 算子、`16` 个原生方法（示例：`WalkerSdk::Connect`, `WalkerSdk::EnableServos`, `WalkerSdk::SwitchGaitMode`, `WalkerSdk::SendWalkVelocity`）
- 线缆编码 / 解码原语：`wire.encode` / `wire.decode`（支持 `AGP\1` 24 字节附件分页）
- C 头文件：`<uwrosv2/ubtech/observation.h>` 与 `<uwrosv2/ubtech/robot.h>`（前缀 `uwrosv2_ubtech_`）
- C++98–C++26：`<uwrosv2/ubtech/observation.hpp>` 与 `<uwrosv2/ubtech/robot.hpp>`（命名空间 `uwrosv2::ubtech`）
- Rust：`wros_observation` / `wros_robot` crate 导出 `read_*`、`ObservationRecord`、`DriverEnvelope` 与 `RobotClient`。
- JS / TypeScript：`uwrosv2/platform/ubtech/observation` 与 `uwrosv2/platform/ubtech/robot`（支持 `Uint8Array`、`bigint` 与 `wros.addressOf` 零拷贝传址）。
- AssemblyScript：`uwrosv2/platform/<platform>/robot` 在 `wasm64_adm16` WasmMTE 下原生运行；传统有界驱动 `observation.ts` 保留兼容。
- Python / Go / TinyGo / Java / Kotlin / C# / F# / VB / Zig / Odin / D / Nim / Fortran / Pascal / Ada / MoonBit / Swift / WAT / Lua / CL / Perl / PHP / R / Ruby / Tcl：示例按 32 种语言组织。Go 和 TinyGo 分列为两个构建目标。

## 使用 Xmake 与 Python 构建运行

安装指定 `--platform ubtech` 与目标语言后，将 `examples/ubtech/<language>` 复制到工作目录并设置 `UWVM_ROS_SDK_ROOT`：

- **官方 Xmake 构建**：`xmake f -y && xmake build && xmake test -j1`（使用规范 `set_wros_*()` 控制接口）
- **PEP 8 Python 构建**：`python3 build.py configure && python3 build.py build && python3 build.py test`（委托至 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`）

## 上游定义

- [src/grab_demo_msgs/msg/GraspCandidate.msg](https://github.com/UBTECH-Robot/tk_sdk_demo/blob/3df9f9dc7689203fb673a21d8205bb597ed4fafe/src/grab_demo_msgs/msg/GraspCandidate.msg)
- [std_msgs/msg/Header.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/std_msgs/msg/Header.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)
- [geometry_msgs/msg/PoseStamped.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/PoseStamped.msg)
- [geometry_msgs/msg/Pose.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Pose.msg)
- [geometry_msgs/msg/Point.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Point.msg)
- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Quaternion.msg)

platform.json 记录各定义文件的 SHA-256 与扩展契约元数据。
