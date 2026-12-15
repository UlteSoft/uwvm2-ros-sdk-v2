# Robot State 无人值守只读观测

适用于已审批、已签名的单 VM 和单驱动部署。入口是 [unattended.py](unattended.py)。服务在一次 `run` 内串行执行多轮完整的 `wros-deployer deploy`，每轮启动并结束一组 VM 与驱动。它适合周期性验证交付和低频采集。它没有运动权限，不承担实时伺服、安全联锁或高频连续数据流。生产站点仍要分别验收厂商接口、数据来源、物理设备、监控、故障响应和存储。

跨版本换证、下游告警接收和跨启动恢复参见[轮换与恢复手册](ROTATION.zh.md)。下面先说明单版默认行为。

## 现场准备与审批

1. 按部署器的 `document/zh/robot-state.md` 准备目标架构的可执行文件、签名、策略、反回滚记录、驱动根、独立的站点来源和只读清单。使用独立的 VM、驱动、来源和告警服务身份。站点服务独占厂商库、设备权限与凭据。核对硬件标识、站点 UID 和版本化合约。
2. 把 SDK 的 `platform/robot_state` 目录放在管理员控制的只读发布路径。使用受信的 Python 3.11 或更新版本和标准库。保护解释器、系统库、策略、服务定义和目录的上级路径。固定本机发布版本并从独立渠道核对发布摘要。服务的 Python 管理进程与部署器具有管理权限。
3. 配好 cgroup v2。管理服务及工作负载各有现场核准的有限内存和零交换。分配独立、已启用 CPU、memory、pids 控制器的工作负载父组。该父组与服务自身所在组分离。为每个 VM 和驱动单独审核资源额度。
4. 在持久磁盘上创建两个独立空目录，分别用于 `state_directory` 和 `scratch_directory`，所有者为部署账户，权限 0700。每个观测器独占这两个目录。禁止使用内存盘和公共临时目录。额外安排独立的归档空间、磁盘容量和日志轮转监控。
5. 配置受信的本地 Unix `SOCK_SEQPACKET` 告警服务并验证现场通知渠道。每轮启动前需要 `PROBE` 回执。失败时尝试发送 `FAIL`。协议使用 `wros-observer-alert/1` JSON 和单包 `ACK <event_id>`，校验对端 UID。中继应在可靠接收后才确认。ACK 只证明本地交接。独立监控还需覆盖进程退出、无新数据、卡住、磁盘写入失败、告警链路断开和签名临期。
6. 从独立审批流程取得部署摘要。可用 `robot_state.commission --review` 或部署器 `--print-approval` 展示待核对的权限与摘要。审批人应检查签名链、可执行文件、权限、风险、资源、版本、硬件和来源。禁止自动提取预览输出并当作同意。
7. 按[计划模板](examples/unattended/observer.json)创建 `/etc/wros/observer.json`，由部署账户持有，权限 0600。所有字段都要按现场填写。`approval` 填审核过的 `observer=` 后 64 位小写十六进制值。`manifest_sha256` 填获批 `deployment.xml` 文件的 SHA-256。模板故意含未填写的值，无法直接启动。`max_risk`、UID、目录、间隔和保留数均为示例。`expected_startup_denials` 只填逐项审核的静态导入拒绝项。

`interval_ms` 是本轮结束到下一轮开始之间的最短间隔。`retain_successes` 控制本地保留的最近成功回执数量。`start_on_boot` 默认示例为 false，只允许在登记或明确解决事件的本次系统启动中运行。审批允许正常停机后自动冷启动时，审查计划前改为 true。`alarm_timeout_ms` 为 null 时没有内置等待期限。系统未配置业务截止时间时，停机需要等待在途操作完成，失联监测和处置必须有独立通道。

## 登记一次，单命令启动

在部署主机的受保护管理终端核对计划。以下命令使用示例安装位置。

~~~sh
umask 077
client=/opt/wros/sdk/platform/robot_state/unattended.py
plan=/etc/wros/observer.json
/usr/bin/python3 -IBS "$client" review --plan "$plan"
~~~

`review` 只展示计划和待核对的 `pin`。它绑定计划绝对路径、完整字节和 11 个客户端文件。批准后，通过独立受保护的配置管理设置 `WROS_OBSERVER_PIN`，不要在脚本里自动生成或更新。部署审批和服务审批两者都需要。模板文件 `/etc/wros/observer.pin` 应由 root 持有，权限 0600，只含 `WROS_OBSERVER_PIN=获批的64位小写十六进制摘要`。不要执行来历不明的环境文件。下面的命令假定管理终端已有独立提供的变量。

~~~sh
/usr/bin/python3 -IBS "$client" enable --plan "$plan" --pin "$WROS_OBSERVER_PIN"
~~~

`enable` 只能登记一次。正常启动只需一条命令，无交互输入。

~~~sh
/usr/bin/python3 -IBS "$client" run --plan "$plan" --pin "$WROS_OBSERVER_PIN"
~~~

现场使用 [systemd 模板](examples/unattended/wros-observer.service) 时先审核并安装到服务管理器。按现场要求添加内存额度、独立工作组的准备步骤和来源、告警就绪依赖。依赖要等到对端实际开始监听。完成服务管理器重载后，用 `systemctl start wros-observer.service` 代替上述前台启动。开机启用还需审核 `start_on_boot=true` 并由现场明确启用单元。模板不自动重启失败作业。来宾验证覆盖 systemd 用户管理器的自启动。生产系统管理器、厂商服务就绪与实际主机重启仍需现场验证。

## 每轮检查与处置

- `once` 只运行一轮。`status` 输出日志状态、写入锁、最近成功时间和启动编号。进程存活、服务启动命令成功或 `phase=ready` 都不能证明刚交付过观测。监控需比对同次启动编号、递增序号、最新 `VERIFIED` 的 `last_verified_attempt` 及 `latest.json` 中相同编号的 `PASS`。持续关注最近成功时间、剩余空间和在途时长。
- 服务在部署前同步持久化 `pending`。只有本次部署正常退出、回执与审批一致、交付成功、工作目录清空并提交日志后，才输出 `VERIFIED`。本地 `journal.json` 含有限数量的成功回执，`latest.json` 可被后续部署替换。将事件、成功和失败的完整回执、告警交接、处置人和处置证据外送到独立审计存储。日志校验和用于发现损坏，无法防御拥有写权限的管理员篡改或回滚。
- 正常停止向主进程发送 SIGTERM，等待 `STOPPED`。单版计划不会自动重试故障或未完成作业。可选的跨启动只读恢复只允许在已审核的轮换计划中启用。重启遇到 `pending` 时，服务先转入 `blocked` 并尝试报警。`ALARM_UNCONFIRMED` 需要独立处置。日志缺失、损坏或摘要不符时，封存现场并从可信记录恢复。禁止通过清空目录重新登记来消除故障。
- 先停服，确认部署器、驱动、VM 和相关挂载均已退出。保存计划、日志、原始回执、系统日志和告警记录。检查工作区。若有断电遗留目录，查明所属实例后，将其隔离到受保护的独立归档目录并验证持久化，禁止直接复用或批量删除。存在残留时服务拒绝解除事件。修复来源、告警、权限或介质问题后，授权操作员核对当前 `incident`，执行下面的操作。解除本身不触发部署，随后需另行启动。

~~~sh
/usr/bin/python3 -IBS "$client" status --plan "$plan" --pin "$WROS_OBSERVER_PIN"
/usr/bin/python3 -IBS "$client" resolve --plan "$plan" --pin "$WROS_OBSERVER_PIN" --incident "$REVIEWED_INCIDENT"
~~~

## 升级、续签和交接

安排可信时间同步和到期前独立续签。先在隔离环境重建、验签、审查并验证新版本。核对新部署摘要和服务摘要。按批准的维护窗口排空旧作业，隔离并归档旧状态，保留防回滚记录，确认无并行写入后，用独立新状态目录登记新计划。首次成功回执、现场告警和设备状态经核实后再结束交接。旧证书过期或旧审批失效时保持停服，禁止回拨系统时间、跳过验证或自动批准。单份限时签名不能保证永久无人运行。
