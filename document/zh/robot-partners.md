# 机器人商业接入清单

2026 年 12 月 13 日。这里的“候选”指技术或渠道合作线索，未表示任何厂商已同意合作。评估按可取得的接口、样本和仿真资产区分。没有内部客户清单，无法从公开代码目录推断商业全集。

## 四个重点目标

| 目标 | 本次交付 | 可以验收的下一环 |
| --- | --- | --- |
| [Tesla Optimus](https://www.tesla.com/SI) | 提供排序版与保留消息头和可选通道的 ROS 2 现场配置。两关节测试消息和 MuJoCo 通用人形样本均通过完整的测试链路。 | 获取 Tesla 允许使用的网关、单位和关节映射，再对照厂商记录验收。公开的 [Fleet API](https://developer.tesla.com/docs) 面向车辆和能源产品。当前资料不能证明 Optimus 接口可用。 |
| [Boston Dynamics Atlas](https://bostondynamics.com/products/atlas/) | 当前外形的第三方近似模型、历史 DRC Atlas v5 与两种现场配置。 | 核对电动 Atlas 当前硬件版本、授权观测出口、设备标识和模型许可。历史机型不能说明现役机型兼容性。 |
| [Boston Dynamics Stretch](https://bostondynamics.com/products/stretch/) | 独立仓储机器人近似模型和两种现场配置。 | 区分拆车卸货与订单拣选业务。核对客户可用的 [Orbit 接口](https://dev.bostondynamics.com/docs/concepts/orbit/orbit_api.html)、设备支持范围和现场审计权限。Spot 的授权范围不能延伸到 Stretch。 |
| [Agility Robotics Digit](https://www.agilityrobotics.com/solutions) | 研究版 Digit v3、历史 LLAPI 的完整观测、20 电机子集及两种现场配置。 | 获取当前 Digit 与 Arc 允许的事件和遥测接口或对应的授权环境。厂商发布的 [Isaac Lab 实践](https://www.agilityrobotics.com/content/crossing-sim2real-gap-with-isaaclab) 能说明仿真路径，不能据此认定本机已有厂商模型。 |

本轮没有获得上述四款现役机型的完整官方仿真包或实机验收材料。Tesla Optimus 属于 Tesla。没有把 SpaceX 当作兼容的机器人设备，也没有登记凭名称推测的接口。

## 有现成资产的候选

| 方向 | 本地可验证的代表对象 | 仍需推动的内容 |
| --- | --- | --- |
| 人形与移动操作 | Apptronik Apollo、PND Adam Lite、Rainbow Robotics RBY1、Fourier N1、Booster T1、Unitree G1、Google Robot | 建立面向具体硬件版本的只读遥测基线，对照厂商时间戳、命名、关节方向与上报频率。 |
| 巡检与移动 | ANYbotics ANYmal B/C、Boston Dynamics Spot、Google Barkour、Agility Cassie | 从资产身份、健康状态和任务审计开始，另验车队权限。 |
| 协作臂与工作站 | Franka、FANUC、Flexiv、Universal Robots、Kinova、KUKA、UFactory、AgileX | 区别控制柜版本、官方接口与 ROS 驱动包。可复用旧有厂商扩展，不能通过模拟关节值提升控制权限。 |
| 灵巧手、末端和传感 | Robotiq、Shadow、Sharpa、Wonik、LEAP Hand | 单独验收触觉、力矩和接触数据。关节反馈不包含这些厂商的全部能力。 |

表中列的是具名模型。一款设备的模型、历史协议和现场入口可以同时存在。资产覆盖情况以 [模型索引](../../platform/robot_state/models.json) 为准。

## 仍有商业价值的缺口

- 人形与工厂部署可继续核验 [Figure](https://www.figure.ai/)、[1X](https://www.1x.tech/)、[Sanctuary AI](https://sanctuary.ai/)、[EngineAI](https://github.com/engineai-robotics/engineai_robotics_native_sdk)、智元的其他机型、星海图、银河通用和小鹏 IRON。评估先检查授权方式、只读数据结构及官方仿真资产，避免把不同厂商的双足模型互换。
- 仓储与物流应同时评估 MiR、Geek+、海康机器人、Locus、Zebra/Fetch、OTTO Motors、Husarion 和 Neobotix。客户常需要车队任务、工位、设备健康或 WMS 事件。可单独考察 VDA 5050、Open-RMF 与厂商 API，须区分遥测、调度和运动授权。
- 工业自动化可核验 DENSO、Stäubli、Epson、OMRON、Comau、NACHI、Elite Robots、AUBO、JAKA、Techman、珞石和埃斯顿。分别记录控制器型号、官方驱动、ROS 维护者与仿真许可。机器人本体之外还需考虑 PLC、传感器和视觉系统集成商。
- 视觉、雷达与开发工具可核验 RealSense、Orbbec、Luxonis、Stereolabs、Ouster、RoboSense、SICK、SLAMTEC、Roboception、HEBI Robotics 和 PickNik。通用组件的公开仓库不能证明产品的专有接口已开放。

[四个发行版的 25 条 ROS 2 项目线索](robot-platform-sources.md) 给出了源码入口、索引提交和校验值。部分是社区实现或合作厂商维护的通用组件。刷新方式如下。将指定版本的四个 `distribution.yaml` 分别保存为 `humble.yaml`、`jazzy.yaml`、`kilted.yaml` 和 `rolling.yaml`。在已有资源限制内，从本地文件运行使用 PyYAML 的查询。

```sh
python3 "$SDK/src/platform/partner_inventory.py" "$INDEX" 268326e874d6ea096e0ffe306feed8904ed86df8
python3 "$SDK/src/platform/partner_inventory.py" "$INDEX" 268326e874d6ea096e0ffe306feed8904ed86df8 --candidates
```

第二条命令按名称筛查尚未选入这张表的项目，需要去重、排除已有覆盖和核实维护者。它不会创建授权、接触设备或把候选加入部署清单。
