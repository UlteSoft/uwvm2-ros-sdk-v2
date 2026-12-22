# Robot State 只读平台扩展

[发布端自动续签与值班回执](ENDPOINTS.zh.md)说明签名站和收件端的独立配置。

[已审批的无人值守只读观测](UNATTENDED.zh.md)说明一次登记、单命令启动、冷启动授权和断电后隔离。

[内存选择与并发约束](../../document/zh/ros-memory.md)介绍次级内存工作区、显式偏移及共享内存。

本扩展把经过校验的关节观测提供给 Wasm。每个来源有独立的配置名、32 位标识、SHA-256 合约和唯一的读取权限。模型文件、厂商库、ROS 2 进程、网络和凭证都留在现场进程。该扩展没有伺服、运动、夹爪、停止、任务下发或固件升级接口，不能承担安全联锁功能。

## 选用来源

配置名须包含 `@1.0.0`。这是 WROS 记录的版本号，不代表机器人固件。完整映射见 [models.json](models.json) 和 [routes.json](routes.json)。

| 对象 | 可用的配置前缀 | 已验证范围 |
| --- | --- | --- |
| Tesla Optimus | `tesla-optimus-site`、`tesla-optimus-site-full` | 现场必须自行提供获授权的 ROS 2 JointState 发布端。测试用了两个合成关节，另用带 `demo/` 前缀的 21 个通用人形关节复测。未使用 Tesla 协议或模型。 |
| Boston Dynamics Atlas | `mj-bd-atlas`、`mj-drcsim-atlas-v5`、`boston-dynamics-atlas-site`、`boston-dynamics-atlas-site-full` | 独立近似模型、OSRF 历史机型、现场 ROS 2 分开注册。历史 Atlas 的惯性和碰撞体保留，去掉可视网格并组合 Multisense 头部。 |
| Boston Dynamics Stretch | `mj-bd-stretch`、`boston-dynamics-stretch-site`、`boston-dynamics-stretch-site-full` | 独立近似模型和现场 ROS 2。与 Hello Robot 的 Stretch 使用不同标识和合约。 |
| Agility Robotics Digit | `mj-agility-digit-v3`、`agility-digit-llapi`、`agility-digit-observation`、`agility-digit-site`、`agility-digit-site-full` | OSU 研究模型、历史 LLAPI 的 20 电机子集及完整观测、现场 ROS 2。没有直接接入当前生产版 Digit 或 Agility Arc。 |
| 其他模型 | 66 个 MuJoCo Menagerie 配置 | 包含 Apptronik Apollo、ANYbotics ANYmal、Rainbow Robotics RBY1、PND Adam Lite、Unitree、Franka、Robotiq 等。一个厂商可有多个模型。 |

现场配置是带机型标签的通用输入。标签不能证明消息来自某台设备。现场管理员必须独立核验设备身份、发布权限、时间源、单位、关节清单及其变更。ROS 2 的主题名和 frame_id 本身不提供发布者认证。整个清单只承诺只读记录，不代表通过厂商认证或签约。

## SDK 和数据格式

安装器选择 `--platform robot_state --language c --mode bindings`，也可选 `cpp`、`objc`、`objcpp`、`rust` 或 `python`。Objective-C 和 Objective-C++ 可直接使用 freestanding C 头文件，绑定包不附带对象运行库。Rust 绑定模式需要另备 `wrrs`。这是独立的源码绑定包。把安装目录的 `platform` 加入 C/C++ 头文件路径或 Python 模块路径。不会随包安装 ROS 2、MuJoCo、LLAPI、第三方模型或编译器。

Rust 选择 `--platform robot_state --language rust --mode binary`。安装的 `wrrs` 提供只读 [wros_robot](rust/lib.rs) 和 80 个[配置常量](rust/profiles.rs)。主内存使用 `Workspace::primary()`。用附加内存时，编译应用可加 `--secondary-memory 64 16 3 0 65536 65536`，在应用内通过 `unsafe { Workspace::secondary(1, 1024, 32768) }` 绑定独占、标签为零的区域。主内存和附加内存独立选择。示例使用自定义页，运行策略需允许该页大小。

只读采样允许一直等到数据到达、会话取消或对端退出。C 和 C++ 将 `WROS_STATE_NO_DEADLINE_NS` 作为截止时间传给轮询函数。Rust 调用 `Session::poll_unbounded()`。这种用法不需要申请时钟能力。若选择有限期限，使用同一单调时钟域中的绝对纳秒时间戳。0 无效。部署生成器默认省略 `request-millis`，现场可用 `--request-millis` 指定正整数毫秒预算。指定预算后，读取时需要传入该预算内的有限截止时间。

在 `Session::new(workspace, profile, "joint-state")` 中选择部署授权的精确配置。依次调用 `connect()`、`poll(deadline_ns)` 和 `disconnect()`。错误 11 表示稍后重试原操作，分帧时必须沿用同一个单调时钟绝对截止时间。其他错误终止当前传输。返回的切片借用会话内存，请在下一次调用前处理完或复制。成功断开后可以调用 `into_workspace()` 取回区域。使用 `Workspace::encode` 或 `decode` 并传入对应的线格式常量。错误 90 的 `reported` 字段给出所需字节数。驱动、时钟权限和设备侧隔离仍由部署配置负责。

- [guest.h](guest.h) 提供 Wasm 客户端。为每个附件单独零初始化一个 `wros_state_session`，调用 `wros_state_connect`、`wros_state_poll`、`wros_state_disconnect`。传入准确的配置常量、别名 `joint-state`、绝对单调时钟截止时间和清单的分帧上限。返回 11 时在下一次调度时用相同参数继续。其他错误结束本次连接。普通指针默认使用内存 0。在连接之前调用 `wros_state_bind_memory` 可绑定本模块能访问的次级内存。连接或分帧传输期间不能更换绑定。WASIp1 仍使用内存 0。
- [robot_state.h](robot_state.h) 提供不依赖厂商头文件的解码器。迭代时先检查 `flags` 再使用速度和力矩。记录中的名字是有长度的字节串。C 端的名字和数据视图只在底层帧未被覆盖时有效。模型名和布局还要经过 VM 或已登记的 Python 配置检查。
- [state.py](state.py) 公开 `RobotState(profile)`、`JointState`、`encode`、`decode` 和 `read`。每条连接使用一个实例。`read(submit, frame_bytes=...)` 的回调只交换已授权的反馈包。大帧由 AGP 协议分片，同一个 token 仅提交一次。
- [digit_llapi.h](digit_llapi.h) 编译时使用现场合法取得的 `lowlevelapi.h`。仅当已有 LLAPI 进程获得新观测时，才把 `llapi_observation_t` 交给 `wros_digit_observation`。返回 0 应丢弃整包。非零结果已含四字节小端长度，直接发往单独的本地 Unix 流。状态错误、非有限数或电机布局不符时拒绝。此适配器不创建第二个机器人连接。

WRS1 帧是小端 `<4sIQHH`，依次为魔数、配置 ID、纳秒时间、关节数、标志。每项含一字节名称长度、1 至 95 个 ASCII 字符、位置和可选的速度、力矩，数值均为有限的 binary64。标志位 0 和 1 分别表示速度和力矩。关节数 1 至 128，按名称严格递增。角关节和直线关节分别使用弧度和米，速度按秒，力矩和力使用 N·m 和 N。时间戳属于原始数据源，不能与会话的单调截止时间混用。MuJoCo 只读取具名滑动和铰链关节。每个成功响应的 WRS1 之前有一个零字节，最大响应 15381 字节。

### 保留完整观测的配置

四个 `-site-full@1.0.0` 配置保留 [ROS 2 Jazzy JointState](https://github.com/ros2/common_interfaces/blob/jazzy/sensor_msgs/msg/JointState.msg) 的所有字段，包括有符号秒、纳秒、frame_id、名称顺序和可分别为空的位置、速度、力矩。旧版 `-site` 继续输出按名称排序的 WRS1。现场变更配置需要重新核验合约摘要和只读权限。

- [ros_joint_state.hpp](ros_joint_state.hpp) 直接接收和构造 `sensor_msgs::msg::JointState`。链接现场 ROS 2 的 sensor_msgs。C++ 编码返回字节数，失败返回零。解码在写入目标对象前校验整帧。
- [full.py](full.py) 提供 `RosJointState.from_ros(msg)`、`to_ros()`，以及由现场 rclpy 执行的 `from_cdr(data)`、`to_cdr()`。CDR 输入限于可信的 ROS 消息。WROS 不解析供应商自定义 DDS 数据。
- [observations.h](observations.h) 提供无 ROS 依赖的 `wros_ros_open`、`wros_ros_value` 和 `wros_digit_open`。`guest.h` 对应 `wros_ros_poll`、`wros_digit_poll`。所有借用的视图在下一次读和断开连接时失效。

WRJ1 使用小端 `<4sIiIHHHH`，依次为魔数、配置 ID、秒、纳秒、关节数、通道掩码、frame_id 字节数、零保留位。随后为 frame_id、逐项带一字节长度的名称、按位置、速度、力矩顺序出现的独立连续 binary64 数组。三位掩码从低到高表示上述通道，各通道长度必须为零或关节数。最多 128 个关节，名称为 1 至 95 字节的 UTF-8，frame_id 最长 255 字节，字符串无 NUL。只接受有限数值，整个记录最多 15,380 字节。现场配置额外要求非空且不重复的关节白名单。

`agility-digit-observation@1.0.0` 对应[固定历史头文件](https://github.com/osudrl/roadrunner/blob/55a092eb326f18606d61ed69c6120ae78bb9596d/sim/digit_sim/digit_ar_sim/llapi/lowlevelapi.h)的 `llapi_observation_t`。WDO1 记录为 872 字节，小端 `<4sIHHI107d` 存储魔数、配置 ID、错误位、电池百分比、零保留位和 107 个有限双精度值。数值依次为原始非负秒、基座 13 项、IMU 13 项、20 个电机的位置、速度和力矩、10 个被动关节的位置和速度。两组四元数按 w,x,y,z 排列。索引顺序见模型表的 `order` 与 `joint_order`。错误位为真时仍可读取诊断，绝不由此取得运动授权。

现场端 `wros_digit_observation_full` 写入带四字节长度前缀的记录。`wros_digit_to_llapi` 从去掉前缀的记录恢复原生结构体。Python 中 `RobotState.decode` 返回 `DigitObservation`。仅提供电机的 `agility-digit-llapi` 保留原错误处理与帧格式。

## 现场进程和隔离

先由管理员在受保护的 `<driver-root>/robot-state-peers/<合约 SHA-256 小写十六进制>` 绑定 Unix 流。用独立非 root UID 启动来源进程，并把已绑定但尚未 listen 的 FD 传给 `--bound-fd`。来源进程会以本身身份 listen。也支持由同一来源身份监听的 `--listen-fd` 或已连接的 `--connected-fd`。每个进程服务一个连接。部署器核对来源 UID、时间命名空间和合约。来源端的 `--peer-uid` 应填写发起连接的部署器身份，在这里通常是 0。它与清单中的来源 UID 是两个不同的身份。

下面以已传入 FD 3、已取得官方 MuJoCo 引擎和独立模型的环境为例。模型目录应只读并由管理员控制，禁止从现场输入导入可执行插件。

```sh
python3 -m robot_state.peer --profile mj-bd-atlas@1.0.0 --peer-uid 0 \
  --bound-fd 3 --model-directory "$SOURCES/bd-twins/atlas" --steps 8
```

ROS 2 场景使用 `--ros-site site.json`，要求主题绝对路径、frame_id、配置名和完整关节集合一致。下面是测试发布端的一份示例，实际部署需要经现场审查后替换。Digit 专用来源改用 `--digit-fd 4 --digit-uid <LLAPI 进程 UID>`。

```json
{
  "profile": "tesla-optimus-site@1.0.0",
  "topic": "/qualification/tesla_optimus/joint_states",
  "publisher": "/qualification/tesla_optimus/site_reader",
  "frame_id": "fixture",
  "joints": ["fixture_joint_01", "fixture_joint_02"]
}
```

`--ros-site` 要求指定发布节点全名 `publisher` 或十六进制 `publisher_gid`。只允许一个发布端，首次有效帧锁定端点 GID。之后同一会话内的时间戳必须严格递增。更换发布端、时间重置或回放跳转都要重新建立会话。若 rclpy 未提供逐帧 GID，只能核对当前 ROS 图。站点必须另行配置 DDS 身份认证、话题发布权限和匹配的时钟源。单独核对顺序无法判定第一帧的年龄。

当现场已确认消息头和本站 ROS 时钟同源、同步时，可在受保护的站点 JSON 中同时填写正整数 `max_age_ns` 和非负整数 `max_future_ns`，单位为纳秒。由设备负责人根据采样周期、允许延迟和时钟误差确定数值。站点在接收和交付时检查每一帧，包括首帧。时间未初始化、过旧或超前超过容差都会导致该次读取失败。省略两个字段时只检查顺序，不判定绝对帧龄。该配置不会限制等待时长。不得用这两个字段比较 LLAPI 启动时间和 ROS 时间。

## 现场只读检查

[site_probe.c](examples/site_probe.c) 接收一帧并校验合约与格式。选择 `profiles.h` 中已审查的现场或 LLAPI 配置，编译时传入 `-DWROS_SITE_PROFILE=<配置常量>` 和 `-DWROS_SITE_FRAME_BYTES=<清单帧预算>`。使用无入口的独立 Wasm 构建方式，由该文件导出 `_start`。程序只申请读取状态所需的接口。现场缺少数据时可由操作员取消。成功只说明本次收到符合合约的数据，来源真实性、时间同步和机械状态必须独立核验。

默认使用模块的 C 指针内存。要使用另一个本模块可见的内存，在构建时通过 `-include` 引入站点的头文件。该文件引入 `memory.h`，并定义与 `session.c` 相同的 `WROS_GUEST_WORKSPACE()`。函数应返回经过 `*_bind` 校验的 `const wros_state_memory *`。工作区需由该会话独占到断开连接，共享内存使用 `WROS_STATE_DEFINE_SHARED_MEMORY`。空指针或无效绑定会在申请权限前终止，禁止回退到默认内存。部署前重新核对链接后的内存索引、类型和清单，并重新签名。

请验证实际部署的 VM 提供 `uwvm_ros_v2.platform_extension.robot_state.v1`。SDK 内固定版本的通用宿主工具和现场 VM 可能不同。切勿把测试用样本、自动批准程序、签名根或 `tests/guest.c` 放入现场包。

## 准备部署

将独立签名的 Wasm 放在空白部署目录下的 `guest.wasm`，将附加了受信任 ELF 签名的驱动放在 `provider`。为三个角色分配互不冲突的专用账户。只有需要本地稳态时钟的程序才添加 `--steady-clock`。生成清单不会信任、签名或启动任何文件。

现场负责人需为 VM 和驱动分别指定内存、进程和 CPU 配额。生成工具不再填入测试环境的配额。Python 调用也必须提供 `vm_memory_bytes`、`vm_pids`、`vm_cpu_micros` 以及对应的 `driver_*` 参数。下面的示例使用现场环境变量。设备独立的看门狗、命令有效期和操作员取消仍然生效。

```sh
python3 -m robot_state.deployment --bundle "$BUNDLE" --profile "$SITE_PROFILE" \
  --hardware-id "$HARDWARE_ID" --vm-uid "$VM_UID" --driver-uid "$DRIVER_UID" --site-uid "$SITE_UID" \
  --vm-memory-bytes "$VM_BYTES" --vm-pids "$VM_PIDS" --vm-cpu-micros "$VM_CPU_US" \
  --driver-memory-bytes "$DRIVER_BYTES" --driver-pids "$DRIVER_PIDS" --driver-cpu-micros "$DRIVER_CPU_US"
```

若客户端使用 `wros_state_encode` 或 `wros_state_decode`，生成清单时加 `--wire-codec` 单独建议 `robot_state.codec` 权限。使用 `WROS_STATE_STEADY_CLOCK` 和 `wros_state_deadline` 时加 `--steady-clock`。每帧只计算一次绝对截止时间，轮询返回 11 时复用原值。默认不请求两组额外权限。

检查 `deployment.xml` 和 `rights.xml`。使用 WROS 的独立信任根、两份策略、只读驱动根目录和磁盘上的私有工作目录。详见部署器的 `document/zh/robot-state.md`。外部来源进程仍需现场服务管理器为其设置最小设备和网络权限。

## 复测

`$HUMANOID_XML` 指向下文指定的通用人形示例。只测 70 个注册模型时，可省略轨迹命令的 `--generic-humanoid-xml` 选项。依据 `models.json` 中的 repository 和 revision 取得各仓库，保留原许可，按仓库短名放在 `$SOURCES`。校验的文件集合见 [models.py](models.py)。测试只用模型和头文件，不运行上游的控制程序。工作目录、临时文件和所有产物统一放在项目磁盘 `.tmp`，使用已有的 64 GiB 零交换 cgroup。下面在该环境内运行，`$SDK` 指向 SDK 根，`$OUT` 是新建的测试目录。

```sh
export PYTHONPATH="$SDK/platform:$PYTHONPATH"
tests="$SDK/platform/robot_state/tests"
llapi="$SOURCES/roadrunner/sim/digit_sim/digit_ar_sim/llapi"
python3 -m unittest discover -s "$tests"
python3 "$tests/samples.py" --output "$OUT" --sources "$SOURCES"
cc -O2 -I"$llapi" "$tests/digit.c" -o "$OUT/digit"
"$OUT/digit" > "$OUT/digit.packet"
python3 "$tests/samples.py" --output "$OUT" --digit-header "$llapi/lowlevelapi.h" --digit-packet "$OUT/digit.packet"
cc -O2 -I"$llapi" "$tests/digit_full.c" -o "$OUT/digit_full"
"$OUT/digit_full" > "$OUT/digit-full.packet"
python3 "$tests/samples.py" --output "$OUT" --digit-header "$llapi/lowlevelapi.h" --digit-full-packet "$OUT/digit-full.packet"
python3 "$tests/trajectory.py" "$SOURCES" --steps 1000 --generic-humanoid-xml "$HUMANOID_XML" > "$OUT/trajectories.jsonl"
python3 "$tests/ros_oracle.py" --bench
python3 "$tests/samples.py" --output "$OUT" --ros
python3 "$SDK/platform/robot_state/registry.py" --runtime "$VM" --deployer "$DEP" --check
```

模型验收使用 MuJoCo 3.9.0，ROS 测试使用隔离的 Jazzy 图，限制为本地 UDP 并禁用共享内存。要额外验证通用人形替代输入，在独立输出目录调用 `--generic-humanoid-xml`，传入 [MuJoCo humanoid.xml](https://github.com/google-deepmind/mujoco/blob/e55fff5dea6f1d5dd7963ca52eecc41d05ad0922/model/humanoid/humanoid.xml)，再对该目录执行 `--ros --use-generic`。同一目录必须先备好另三款机器人的样本。

修改来源、模型资产或关节布局需要重新审查合约。按需提升配置版本，再运行 `registry.py` 重新生成 VM、SDK 和部署器的对应表。不得仅修改显示名称复用其他机型权限。

在具备 rclcpp 和 sensor_msgs 的工作区，使用 C++17 编译 [ros_oracle.cpp](tests/ros_oracle.cpp)，链接这两个包。程序以相同的 ROS 2 对象分别运行官方 CDR 与 WRJ1 编解码，输出关节数、操作、每批平均耗时的中位数和 P95，单位为纳秒。两种线路格式不同，比较的是解码后的字段。WROS 与官方格式并无字节互换承诺。

[guest.c](tests/guest.c) 可作为 C 或 C++ 编译。仅在隔离的签名样本测试中启用 `WROS_STATE_STEADY_CLOCK` 与 `READS=1`，按验收样本填写 `PROFILE`、`TYPE`、`COUNT`、`BUDGET` 和 `EXPECTED_HASH`。哈希仅用于测试样本核对。授权依赖签名、合约、通道和身份检查。


[ros_relay.py](tests/ros_relay.py) 仅用于独立的本机 ROS 2 测试图。与 VM 测试目录的 `robot_state_ros_stream.py` 配合使用。它按帧发布消息，等现场订阅者收到并完整校验后再返回。发布和读取在不同的 ROS 上下文中进行。四站点动态验收使用未连接外网的 Jazzy 环境和 UDPv4 传输。单帧握手会限制吞吐量，不适合评估真实设备的采样频率。

## 审批和回执

[commission.py](commission.py) 封装签名部署。准备清单时在命令行传 `--hardware-id`，使用现场资产台账中的唯一编号。原 Python 调用为兼容旧包保留 `hardware_id="robot"`。现场调用请显式指定编号，并独立核验编号对应的物理设备、站点 UID 和发布者。

```bash
site=(python3 -m robot_state.commission
  --bundle "$BUNDLE" --deployer "$DEPLOYER" --profile "$SITE_PROFILE"
  --hardware-id "$HARDWARE_ID" --site-uid "$SITE_UID"
  --policy-root "$POLICIES" --cosign "$COSIGN"
  --runtime "$SIGNED_VM" --runtime-elf-signer "$VM_SIGNER"
  --elf-verifier "$ELF_VERIFIER" --scratch-directory "$PRIVATE_DISK"
  --cgroup-parent "$DELEGATED_GROUP" --driver-root "$DRIVER_ROOT"
  --max-risk "$APPROVED_RISK")
"${site[@]}" --review
```

操作员根据设备、有效权限、签名和站点风险策略独立审核。将审定的 `observer=` 后 64 位十六进制值固定在受保护的配置中。每次部署直接读取该值，禁止在启动脚本中即时生成并自行批准摘要。先让现场站点在专用身份下就绪，使用绝对路径和独立审计文件。

```bash
"${site[@]}" --approval "$APPROVED_DIGEST" --audit-output "$AUDIT_JSON"
```

只有部署器正常退出、执行编号和审批摘要匹配、有效观测已交付且 VM 与驱动均正常结束，才返回成功。调用进程应将失败退出和 stderr 转交现场告警系统。任何没有匹配回执的尝试均需调查。无人值守入口仅服务于只读观测，不授予运动控制或自动重启权限。

Rust 可参考 [site_probe.rs](examples/site_probe.rs)。`poll_joint_state()` 保留时间戳、坐标系、UTF-8 关节名和可选通道，`poll_digit()` 按 LLAPI 顺序返回电机、关节、惯导和电池数据。返回状态 11 时，同一会话可重试。使用 [Cargo.toml](rust/Cargo.toml) 可在离线工作区检查 Rust 绑定源码，生成可部署的多内存 Guest 仍需相应目标的工具链。

## Guest 会话和只读观测的语言支持

安装时用 `--platform robot_state --language <语言> --mode bindings`。用安装器 `list` 的 `robot_state_bindings` 和 `robot_state_observation_readers` 查看选择。请先确定应用要在哪一层工作。

| 能力 | 语言与依赖 |
| --- | --- |
| 建立只读会话、轮询、读帧及断开 | [32 种语言的 Guest 会话](GUEST.zh.md)。C 系四种语言和 Rust 直接调用 VM，另外 27 种语言使用会话桥接。 |
| 站点采集、完整编解码和受审批的部署 | Python。外部驱动、ROS 2 和模型按来源单独提供。 |
| 将完整观测解码为对象 | JavaScript、TypeScript、Lua、Perl、PHP、Ruby。TypeScript 随附 JS 实现。 |
| 读取指定字段 | Java、Kotlin、AssemblyScript、WAT 和下列 16 种原生绑定。Kotlin 随附 Java 实现。 |

来源配置必须由调用者预先选定。将不含传输状态字节的完整 `WRS1`、`WRJ1` 或 `WDO1` 正文交给读取器。读取期间保持字节不变，使用登记的配置 ID 校验格式。站点仍须核验设备身份、关节表、时效和权限。解码成功不表示已获准连接机器人。

```js
import { decode_state } from "./include/u2rosv2/platform/robot_state/js/observation.mjs";

export function position(body, approvedProfileId, joint) {
  const data = decode_state(body, approvedProfileId);
  if (!data || data.kind !== "WRJ1") throw new Error("invalid JointState");
  const i = data.name.indexOf(joint);
  return i < 0 ? undefined : data.position[i];
}
```

[标量接口](projection.h)列出 29 个字段。索引从零开始，名称和坐标系按 UTF-8 字节访问，未用索引传零。每次读取都校验完整正文，字段不存在、格式异常或越界时返回 NaN 或各语言的空值。不能把缺失观测当成零。高频整帧处理可直接使用 `observations.h` 或对象解码器。请勿以假定所有值有限的浮点优化选项编译。

在安装根目录可用 `cc -O2 -fPIC -shared platform/robot_state/projection.c -o libwros_state.so` 构建原生库。Ada、D、Fortran、MoonBit 原生后端、Nim、Odin、Pascal、Swift 和 Zig 可直接链接相同对象。Go 使用 cgo 编入实现。C#、F#、Visual Basic 使用 .NET 的 `wros_state` 动态库。Common Lisp 使用 SBCL。R 和 Tcl 需将各自的 `bridge.c` 与实现一起编译并加载 `wrosstate` 扩展。使用受信任的加载目录。
默认 WAT 文件是 wasm32 的独立读取器。将输入放在已分配内存内、避开栈和静态区，例如偏移 32768。可用 `wat/render.py --cc <编译器包装器> --work <临时目录> --target wasm64 --output reader.wat` 重新生成。包装器的第一个参数是目标，随后接受 clang 参数。`wasm64_adm16` 需输出 `.wasm` 保留扩展标记。独立读取器只处理复制的正文，不会对其他模块的内存发起 ROS 调用。

## 现场告警交接

执行时启动器会重新计算指定运行时 ELF 的 SHA-256，并对照回执检查运行时、执行引擎、风险上限、签名监督、内存控制组、交换空间和观测交付。请传入可读取的实际运行时文件路径。重复的 JSON 键、类型错误的计数器、意外的共享内存挂载或部署器警告都会导致验收失败。审批摘要由部署器对完整配置计算，部署器、运行时、驱动、策略或应用变更后必须重新审阅当前摘要。

为 `robot_state.commission` 同时配置 `--alarm-socket` 的绝对路径和 `--alarm-uid`。使用受保护的本地 Unix `SOCK_SEQPACKET` 服务和专用 UID。每次连接先验证对端身份，再发一条 `wros-observer-alert/1` JSON 消息。服务应在可靠记录后通过同一连接返回单个 `ACK <event_id>` 包，不加换行。启动前的 `PROBE` 未获确认时不会启动部署。失败时发送 `FAIL`，有回执时附执行编号。告警失败仍以失败退出。`--alarm-timeout-ms` 仅在现场明确配置时生效。未配置服务时仍需监管退出状态、标准错误和缺失回执。此确认只覆盖本地交接，值班端送达、进程失联和联锁需独立验收。

## 可选的 Digit v4 离线回归

从 [NVIDIA Isaac Sim 5.1 资产库](https://docs.isaacsim.omniverse.nvidia.com/5.1.0/assets/usd_assets_robots.html)按许可取得 `Isaac/Robots/Agility/Digit/digit_v4.usd` 及相邻的 `configuration/digit_v4_robot_schema.usd`。脚本校验两个文件的摘要，模型不随包分发。使用 Newton 1.8.0、usd-core 26.8、newton-usd-schemas 0.9.0 和 Warp 1.19.0。在 SDK 根目录运行以下命令，工作目录应在项目磁盘上。

```bash
PYTHONPATH="$PWD/platform" python3 platform/robot_state/tests/digit_usd.py \
    --asset "$DIGIT_USD" --output "$WORK/first"
```

再次以 `$WORK/repeat` 为输出路径运行，使用 VM 测试目录中的 `robot_state_digit_stream.py` 交叉回放。XPBD 在 CPU 上计算自由基座和闭环约束，仅将 34 个转动关节的角度和角速度转换为 `agility-digit-site-full@1.0.0`。时间戳使用仿真时钟，不能接入需要真实时间的现场配置。此测试不包含步态控制、厂商 LLAPI 或 Isaac Sim 原生求解器。

## 宇树官方 MuJoCo 模型

`--unitree-root` 指向 [unitree_mujoco 固定版本](https://github.com/unitreerobotics/unitree_mujoco/tree/1eb6642e3f3fdfb7fb13a9794fd6a2dd93ea0e7d) 的仓库根目录。支持 `mj-unitree-g1`、`mj-unitree-go2` 和 `mj-unitree-h1`。分别输出 29、12 和 19 个关节。H1 的物理仿真保留 `not_use_joint`，数据帧只写入协议指定的 19 个关节。程序按关节名称选取数据，检查模型文件摘要、自由度及关节清单。模型不匹配时直接报错。原有 `--model-directory` 仍使用默认目录清单。

在既有测试 cgroup 内，将工作目录、临时目录和缓存设在项目磁盘的 `.tmp` 下。令 `SDK` 和 `UNITREE_ROOT` 分别指向本 SDK 和宇树的源码根目录，使用安装了 MuJoCo 的 Python 环境。

```sh
export PYTHONPATH="$SDK/platform"
python3 "$SDK/platform/robot_state/tests/trajectory.py" "$UNITREE_ROOT" --unitree --steps 1000 > unitree.jsonl
python3 "$SDK/platform/robot_state/tests/measure_trajectory.py" "$UNITREE_ROOT" --unitree --steps 1000 --rounds 4
```

第一条测试用独立的 MuJoCo 状态逐帧核对时间、关节名称、位置、速度和编码。第二条交替测量纯物理步进和加入 SDK 状态编码后的单线程 CPU 时间。VM 仓库的 `test/0084.ros-runtime/robot_state_stream.py` 可用 `--unitree --sources "$UNITREE_ROOT" --traces unitree.jsonl` 继续验证驱动和 Wasm 客体。结果只覆盖被动仿真和状态读取，未执行厂商控制器。
