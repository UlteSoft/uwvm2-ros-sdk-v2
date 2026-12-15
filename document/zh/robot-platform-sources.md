# ROS 2 商业接入线索

按仓库名合并四个发行版，从中选取下列可追踪的接口。表中只列有源码或文档地址的条目。同一厂商可以有多个项目，社区桥接与通用组件也在其中。条目数不代表客户数、签约数或已适配的机器人数量。

| 发行版 | 原始仓库数 | 索引 SHA-256 |
| --- | ---: | --- |
| [humble](https://github.com/ros/rosdistro/blob/268326e874d6ea096e0ffe306feed8904ed86df8/humble/distribution.yaml) | 905 | `0536195e0c8f8450cd04d51492e39dc852c50e5b5a70e3bc85385a7cce93b9cc` |
| [jazzy](https://github.com/ros/rosdistro/blob/268326e874d6ea096e0ffe306feed8904ed86df8/jazzy/distribution.yaml) | 887 | `3f65c3d1e5d5419b35a138f3e0faf6565e912ee2d4f455b25dd2f78617f1be97` |
| [kilted](https://github.com/ros/rosdistro/blob/268326e874d6ea096e0ffe306feed8904ed86df8/kilted/distribution.yaml) | 708 | `d6645f5c3240a75769632790f6b008ac451269b473b2c24ba1a4501f9c5f3803` |
| [rolling](https://github.com/ros/rosdistro/blob/268326e874d6ea096e0ffe306feed8904ed86df8/rolling/distribution.yaml) | 737 | `3763f5cd1d9fdb28ae5b3e3b0aff06094b4c8debd24c7ab15d3aa92cdd3a84ee` |

下表的链接指向有记录的最近一个发行版中的仓库。发行版一栏仅表示目录收录。接入前还要核对维护者、机型、协议、授权和仿真条件。

## 工业与协作臂

| 对象 | 项目 | 发行版 |
| --- | --- | --- |
| Elite Robots | [`elite_cs_series_sdk`](https://github.com/EliteRobots/Elite_Robots_CS_SDK) | humble, jazzy |
| Elite Robots 仿真 | [`elite_robots_simulation_gz`](https://github.com/EliteRobots/Elite_Robots_CS_ROS2_GZ_Simulation) | humble |
| HEBI Robotics | [`hebi_hardware`](https://github.com/HebiRobotics/hebi_hardware) | humble, jazzy, kilted, rolling |
| OpenArm | [`openarm`](https://github.com/reazon-research/openarm_ros2) | humble |
| Robotiq | [`robotiq-ros`](https://github.com/robotiq/robotiq-ros) | humble, jazzy, rolling |
| Rainbow Robotics RBQ | [`rbq_ros2`](https://github.com/RainbowRobotics/rbq_ros2) | humble |

## 移动与仓储

| 对象 | 项目 | 发行版 |
| --- | --- | --- |
| MiR 社区接口（DFKI） | [`mir_robot`](https://github.com/DFKI-NI/mir_robot) | humble, jazzy, kilted, rolling |
| Husarion | [`husarion_ugv_ros`](https://github.com/husarion/husarion_ugv_ros) | humble, jazzy |
| Neobotix | [`neo_nav2_bringup`](https://github.com/neobotix/neo_nav2_bringup) | humble, jazzy, kilted |
| iRobot Create 3 | [`create3_sim`](https://github.com/iRobotEducation/create3_sim) | humble, jazzy |
| Fetch Robotics 的通用控制组件 | [`robot_controllers`](https://github.com/fetchrobotics/robot_controllers) | humble |
| 4am Robotics | [`cob_common`](https://github.com/4am-robotics/cob_common) | humble, jazzy, kilted, rolling |
| Locus Robotics 的定位组件 | [`fuse`](https://github.com/locusrobotics/fuse) | jazzy, kilted, rolling |
| Open Navigation | [`opennav_docking`](https://github.com/open-navigation/opennav_docking) | humble |

## 感知、视觉与导航

| 对象 | 项目 | 发行版 |
| --- | --- | --- |
| RealSense | [`realsense2_camera`](https://github.com/IntelRealSense/realsense-ros) | humble, jazzy, kilted, rolling |
| Orbbec | [`orbbec_camera_v2`](https://github.com/orbbec/OrbbecSDK_ROS2) | humble, jazzy, rolling |
| Luxonis | [`depthai-ros`](https://github.com/luxonis/depthai-ros) | humble, jazzy, kilted |
| Stereolabs | [`zed-ros2-interfaces`](https://github.com/stereolabs/zed-ros2-interfaces) | humble, jazzy, kilted, rolling |
| SICK | [`sick_scan_xd`](https://github.com/SICKAG/sick_scan_xd) | humble, jazzy, kilted |
| Ouster | [`ouster-ros`](https://github.com/ouster-lidar/ouster-ros) | humble, jazzy, kilted, rolling |
| RoboSense | [`rslidar_sdk`](https://github.com/RoboSense-LiDAR/rslidar_sdk) | jazzy |
| SLAMTEC | [`rplidar_ros`](https://github.com/allenh1/rplidar_ros) | humble, jazzy, kilted, rolling |
| Roboception | [`rc_dynamics_api`](https://github.com/roboception/rc_dynamics_api) | humble, jazzy, kilted, rolling |
| PickNik | [`pick_ik`](https://github.com/PickNikRobotics/pick_ik) | humble, jazzy, kilted, rolling |
| ROS Controls 与 MuJoCo | [`mujoco_ros2_control`](https://github.com/ros-controls/mujoco_ros2_control) | humble, jazzy, kilted, rolling |
