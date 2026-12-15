# Platform Interfaces (36 extensions, 32 languages, 1,188 example targets)

[Robot State](robot_state/README.md) is an additional, read-only extension with C, C++ and Python bindings. The matrix below counts the general-purpose platform wrappers.

Use ordinary pointers and native slices only with memory 0. For other caller memories use [explicit offsets](../document/en/ros-memory.md).

Each extension has 33 example targets because Go and TinyGo have separate builds. The generic ABI and read-only state extension are counted separately. Inventory counts alone cannot establish vendor API coverage.
1. Selected observation fields. Re-encoding may discard other fields (`ObservationRecord`: `decode`, `encode`, `sample`)
2. Unified driver command and feedback envelopes (`DriverEnvelope`)
3. Wasm32 / Memory64 / WasmMTE-safe host extension clients (`RobotClient`)
4. Dual native build systems: official Xmake (`set_wros_*()`) and normative PEP 8 Python (`build.py` + `tools/xmake/wros_build.py`), with commented examples and English `README.md` guides.

See the [platform qualification guide](../document/en/platform-qualification.md), [Xmake build guide](../document/en/install-xmake.md), and [Python build guide](../document/en/python-build.md).

- Common scene ABI (`generic`). [generic](generic/README.md)
- Unitree Go2 / BmsState, 43 ROS 2 Go codecs, and language bindings. [unitree](unitree/README.md)
- C, C++ and Rust encode and decode 25 ABB ROS 1 messages, 22 service request/response pairs and the shared Header. [abb](abb/README.md)
- aimdk_msgs/JointState. [agibot](agibot/README.md)
- scout_msgs/ScoutBmsStatus. [agilex](agilex/README.md)
- booster_interface/ImuState. [booster](booster/README.md)
- Spot SDK 5.0.1 (default) and 5.2.0, Spot ROS 1 and ROS 2, and three read-only Orbit v1 queries. [boston_dynamics](boston_dynamics/README.md)
- clearpath_dock_msgs/DockState. [clearpath](clearpath/README.md)
- drdds/ImuDataValue. [deep_robotics](deep_robotics/README.md)
- dobot_msgs_v4/RobotStatus. [dobot](dobot/README.md)
- dsr_msgs/LogAlarm. [doosan](doosan/README.md)
- myarm_communication/MyArmPumpStatus. [elephant](elephant/README.md)
- fanuc_msgs/ForceSensor. [fanuc](fanuc/README.md)
- flexiv_msgs/Digital. [flexiv](flexiv/README.md)
- simulator_pub_msg. [fourier](fourier/README.md)
- C, C++, Rust and Go (standard Go and TinyGo) encode and decode 137 ROS 2 XCDRv1 records for the Franka arm, gripper, spine and their standard dependencies. [franka](franka/README.md)
- Wacc_Protocol_P0.unpack_status. [hello_robot](hello_robot/README.md)
- kortex_driver/ActuatorCyclic_Feedback. [kinova](kinova/README.md)
- kuka_driver_interfaces/KssStatus. [kuka](kuka/README.md)
- kuavo_msgs/BatteryInfo. [leju](leju/README.md)
- limxsdk::msg::perception_msgs::HeightEstimateResult. [limx](limx/README.md)
- isaac_ros_nova_interfaces/EncoderTicks. [nvidia](nvidia/README.md)
- DROID observation.state. [nvidia-groot](nvidia-groot/README.md)
- isaac_ros_tensor_list_interfaces/TensorShape. [nvidia-isaac-ros](nvidia-isaac-ros/README.md)
- Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock. [nvidia-isaac-sim](nvidia-isaac-sim/README.md)
- pal_device_msgs/BatteryState. [pal](pal/README.md)
- rm_ros_interfaces/Jointerrorcode. [realman](realman/README.md)
- turtlebot3_msgs/SensorState. [robotis](robotis/README.md)
- geometry_msgs/Quaternion. [ros](ros/README.md)
- std_msgs/Time. [ros1](ros1/README.md)
- The default is Jazzy. Two opt-in profiles add nine Mitsubishi MELFA status topics and two Kawasaki KHI status topics. [ros2](ros2/README.md)
- interbotix_xs_msgs/JointTemps. [trossen](trossen/README.md)
- grab_demo_msgs/GraspCandidate. [ubtech](ubtech/README.md)
- xarm_msgs/IOState. [ufactory](ufactory/README.md)
- C, C++ and Rust provide typed XCDRv1 codecs for all eight ur_dashboard_msgs messages from Universal Robots ROS 2 Driver 7.3.0. Independent qualification is pending. [universal_robots](universal_robots/README.md)
- __wasi_fdstat_t. [wasi](wasi/README.md)
- motoros2_interfaces/ErrorInfo. [yaskawa](yaskawa/README.md)
