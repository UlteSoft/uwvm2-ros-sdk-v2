# 平台接口（36 个非通用平台 × 33 种语言 = 1,188 套完整接口）

全部 36 个机器人/中间件平台与 `generic` 共 37 个平台均支持全部 33 种 SDK 语言，提供：
1. 完整的只读/双向观测数据结构（`ObservationRecord`：`decode` / `encode` / `sample`）
2. 统一的驱动命令与反馈帧封装（`DriverEnvelope`）
3. Wasm32 / Memory64 / WasmMTE 安全的宿主扩展客户端（`RobotClient`）
4. 双构建方式：官方 Xmake（规范 `set_wros_*()`）与 PEP 8 Python（`build.py` + `wros_build.py`），并附带分步注释示例与英文文档。

单个平台的开发流程和完整上游验收要求见[平台验收](../document/zh/platform-qualification.md)，Python 构建说明见[Python 构建指南](../document/zh/python-build.md)。

- 通用场景 ABI（54 个通用/子工程目录）。[generic](generic/README.zh.md)
- Unitree Go2 / BmsState + Go 43 种 ROS 2 类型 + 33 语言全封装。[unitree](unitree/README.zh.md)
- C、C++ 和 Rust 可编解码 25 种 ABB ROS 1 消息、22 对服务请求与响应，以及公共的 Header。 [abb](abb/README.zh.md)
- aimdk_msgs/JointState. [agibot](agibot/README.zh.md)
- scout_msgs/ScoutBmsStatus. [agilex](agilex/README.zh.md)
- booster_interface/ImuState. [booster](booster/README.zh.md)
- bosdyn.api.PointCloud.data. [boston_dynamics](boston_dynamics/README.zh.md)
- clearpath_dock_msgs/DockState. [clearpath](clearpath/README.zh.md)
- drdds/ImuDataValue. [deep_robotics](deep_robotics/README.zh.md)
- dobot_msgs_v4/RobotStatus. [dobot](dobot/README.zh.md)
- dsr_msgs/LogAlarm. [doosan](doosan/README.zh.md)
- myarm_communication/MyArmPumpStatus. [elephant](elephant/README.zh.md)
- fanuc_msgs/ForceSensor. [fanuc](fanuc/README.zh.md)
- flexiv_msgs/Digital. [flexiv](flexiv/README.zh.md)
- simulator_pub_msg. [fourier](fourier/README.zh.md)
- C、C++、Rust 和 Go（标准 Go 与 TinyGo）可编解码 137 个 ROS 2 XCDRv1 记录，覆盖 Franka 机械臂、夹爪、脊柱及其标准依赖。 [franka](franka/README.zh.md)
- Wacc_Protocol_P0.unpack_status. [hello_robot](hello_robot/README.zh.md)
- kortex_driver/ActuatorCyclic_Feedback. [kinova](kinova/README.zh.md)
- kuka_driver_interfaces/KssStatus. [kuka](kuka/README.zh.md)
- kuavo_msgs/BatteryInfo. [leju](leju/README.zh.md)
- limxsdk::msg::perception_msgs::HeightEstimateResult. [limx](limx/README.zh.md)
- isaac_ros_nova_interfaces/EncoderTicks. [nvidia](nvidia/README.zh.md)
- DROID observation.state. [nvidia-groot](nvidia-groot/README.zh.md)
- isaac_ros_tensor_list_interfaces/TensorShape. [nvidia-isaac-ros](nvidia-isaac-ros/README.zh.md)
- Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock. [nvidia-isaac-sim](nvidia-isaac-sim/README.zh.md)
- pal_device_msgs/BatteryState. [pal](pal/README.zh.md)
- rm_ros_interfaces/Jointerrorcode. [realman](realman/README.zh.md)
- turtlebot3_msgs/SensorState. [robotis](robotis/README.zh.md)
- geometry_msgs/Quaternion. [ros](ros/README.zh.md)
- std_msgs/Time. [ros1](ros1/README.zh.md)
- builtin_interfaces/Duration. [ros2](ros2/README.zh.md)
- interbotix_xs_msgs/JointTemps. [trossen](trossen/README.zh.md)
- grab_demo_msgs/GraspCandidate. [ubtech](ubtech/README.zh.md)
- xarm_msgs/IOState. [ufactory](ufactory/README.zh.md)
- C、C++ 和 Rust 提供 Universal Robots ROS 2 Driver 7.3.0 中全部八种 ur_dashboard_msgs 消息的类型与 XCDRv1 编解码器，独立验收待完成。 [universal_robots](universal_robots/README.zh.md)
- __wasi_fdstat_t. [wasi](wasi/README.zh.md)
- motoros2_interfaces/ErrorInfo. [yaskawa](yaskawa/README.zh.md)
