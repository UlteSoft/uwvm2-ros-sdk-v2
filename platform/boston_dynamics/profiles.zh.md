# Boston Dynamics 版本与接入

每个 VM 为 `uwvm_ros_v2.platform_extension.boston_dynamics.v1` 选择一个配置。原有部署继续默认使用 Spot SDK 5.0.1。不同版本即使使用同名 RPC，路由摘要也不通用。若同一现场同时接入 Spot 与 Orbit，请分别配置 VM 和对端。

| 配置 | 接口范围 | 路由数 |
| --- | --- | ---: |
| `spot-sdk@5.0.1` | Spot gRPC，默认 | 257 |
| `spot-sdk@5.2.0` | [Spot 5.2 的 Protobuf 定义](https://github.com/boston-dynamics/spot-sdk/tree/04537ddafe0641d1751af3eb9e76cb785fc18594/protos) | 264 |
| `spot-ros1@1.1.0` | Spot ROS 1 | 164 |
| `spot-ros2@0.0.0` | Spot ROS 2 | 178 |
| `orbit-api@1.0.0` | [Orbit 5.2 的 v1 API](https://dev.bostondynamics.com/docs/concepts/orbit/orbit_api.html) 中的三个只读查询 | 3 |

## 选择接口

部署清单在 `<vm>` 上设置 `boston-dynamics-version`。在对应 `<attachment>` 上设置 `boston-dynamics-route`、该路由的 `contract-sha256`、`boston-dynamics-peer-uid` 和 `boston-dynamics-frame-bytes`。用 `routes.json` 查找精确路由和摘要。版本选择不会授予驱动权限。仅需本地编解码时可运行下例。

```sh
python3 spot.py --version spot-sdk@5.2.0 schema bosdyn.api.GetFanInformationResponse
python3 spot.py --version orbit-api@1.0.0 routes
uwvm2-ros --wasm-set-main-module-name main --ros-scene-create robot \
  --ros-scene-bind robot main \
  --ros-scene robot platform_extension.version uwvm_ros_v2.platform_extension.boston_dynamics.v1 spot-sdk@5.2.0 \
  --ros-scene robot platform_extension uwvm_ros_v2.platform_extension.boston_dynamics.v1 enable \
  --run guest.wasm
```

## 现场对端

本地协议使用 Python 的 protobuf 包。Spot gRPC 对端需要对应版本的 bosdyn-client 和 bosdyn-api。由现场服务配置 `SPOT_ADDRESS`、`SPOT_TOKEN_FILE`，必要时用 `SPOT_SERVICE_NAME` 指定目录项。受控写入仍由现场监护器或已登记的操作员处理。

Orbit 对端只使用 HTTPS GET。设置 `ORBIT_URL` 为不含路径的 HTTPS 地址，`ORBIT_TOKEN_FILE` 为只读权限令牌文件路径。使用私有 CA 时设置 `ORBIT_CA_FILE`。请勿把凭据放入 Wasm 或部署清单。对端校验证书和主机名，不跟随重定向，每次读取最多 1 MiB JSON。

[orbit.proto](orbit.proto) 定义 WROS 本地消息。三条路由的前缀都是 `orbit-api@1.0.0:call:/wros.orbit.v1.`。通过 `command.submit` 和 `command.result` 发起只读服务调用。请求与应答都以一个零字节开头，后接 Protobuf 消息。列表的 limit 默认 25，最大 100，offset 从 0 开始。按实际返回条数推进 offset，空页或已达到 page.count 时停止。

| 后缀 | 请求 | 返回字段 |
| --- | --- | --- |
| `Fleet/ListRobots` | limit、offset | items 中的 id、nickname 和分页元数据 |
| `Fleet/GetRobot` | id | id、nickname |
| `Facilities/ListSiteWalks` | limit、offset | items 中的 id、name 和分页元数据 |

这三项查询没有调度或运动能力。路由和本地联调结果不能证明实机验收、厂商认证、SpaceX 现场兼容或 Atlas、Stretch、Optimus 的控制能力。
