# 发布端自动续签与值班回执

两个可选任务分别运行在签名站和告警收件端。观测器仍按[双版本计划](ROTATION.zh.md)执行。仅将已审批的公开证书、签名产物、策略和部署计划送入机器人。签名私钥始终留在签名站。

## 签名站

使用 [wros-renew.service](examples/unattended/wros-renew.service) 和 [wros-renew.timer](examples/unattended/wros-renew.timer)。模板使用系统 Python 和 cryptography 43 或更高版本。创建无登录权限的专用账户和组 `wros-publisher`，将 SDK 放在受保护的 `/opt/wros/sdk` 下。以下目录由该账户持有，权限 0700。目录中的凭据文件由同一账户持有，权限 0600，使用单链接普通文件。

| 目录 | 所需内容 |
|---|---|
| `/etc/wros/publisher` | `transport.pem` 为 HTTPS 信任根，`client.pem` 和 `client.key` 为专用的双向 TLS 客户端身份 |
| 同一目录 | `current.pem` 为当前发布证书，`issuer.pem` 为直签根，`issuer.crl` 为有效的完整 PEM 撤销列表 |
| `/var/lib/wros/publisher` | 私有持久化磁盘目录，保存按旧证书 DER 摘要分组的候选版本 |

由系统管理员维护 `/etc/wros/publisher/endpoint.env`，使用 root 所有、0600 权限。将 `WROS_EST_URL` 设为组织授权的 HTTPS 续签端点，将 `WROS_RENEW_BEFORE` 设为提前续签的正整数秒数。按照签发周期和审批周期确定提前量，留出解决失败的时间。服务使用单独的 mTLS 身份。CA 必须将它限制到已登记的发布主体，并允许更换公钥。模板使用磁盘上的未加密私钥，需要可信主机和受保护的存储。

支持 [RFC 7030](https://www.rfc-editor.org/rfc/rfc7030#section-4.2) 的同步 `simplereenroll` 子集。请求为 Base64 编码的 PKCS#10，响应需返回 HTTP 200 和 Base64 编码的 `application/pkcs7-mime; smime-type=certs-only`。CA 应按 CSR 的 SHA-256 幂等处理相同的请求。异步审批、挑战口令、中间 CA、链式换根、HSM、ACME 和自动下载 CRL 均未集成。按现场信任策略单独更新完整 CRL。

当前配置要求 P-384 直签根和 P-384 叶证书，主体仅一个 CN，叶证书仅用于数字签名和代码签名。允许的证书扩展见 [check_leaf](renew_publisher.py)。续签使用新的密钥。客户端校验旧证书、撤销状态、CSR、签名、身份、公钥、序列号和延长后的有效期。已过期的旧证书需走重新登记流程。响应丢失后重复使用持久化的同一个请求。重复执行时仍会复核证书。

只有 `ready.json` 完成落盘后，受信发布流程才可取用相邻的 `publisher.key` 和 `publisher.pem`。取用时重新校验有效期、最新撤销状态、证书摘要和公钥。重新签名 Wasm、运行时和原厂驱动，生成新的策略版本和审批摘要。保持原有回滚状态，复核两代计划，按[轮换流程](ROTATION.zh.md)登记。设备按已批准的切换时间自动激活。切换后由受信发布流程更新签名站的 `current.pem`。续签任务没有修改设备审批的权限。未完成登记前不能将候选证书视为已上线。

## 告警收件端

使用 [wros-duty.service](examples/unattended/wros-duty.service) 和 [wros-duty.timer](examples/unattended/wros-duty.timer)。它们复用本地收件账户 24005 和组 24004。该账户的私有磁盘目录为 `/etc/wros/duty`、`/var/lib/wros/inbox/queue` 和 `/var/lib/wros/inbox/receipts`，权限 0700。将独立的 `transport.pem`、`client.pem`、`client.key` 按上述凭据权限放入第一个目录。在 root 所有、0600 的 `/etc/wros/duty/endpoint.env` 中设置 `WROS_DUTY_URL`。仅允许经授权的 HTTPS 接收端。请求不跟随重定向，URL 中不得放入凭据、查询参数或片段。

仅转发已持久化的 FAIL 事件。原始 JSON 字节为请求正文，`Idempotency-Key` 为事件 ID。接收端应校验客户端身份，以事件 ID 去重，拒绝相同 ID 的不同内容。完成持久化后，返回 HTTP 200 和 `application/json`，恰好包含以下字段。

| 字段 | 取值 |
|---|---|
| `schema` | `wros-duty-ack/1` |
| `event_id` | 与请求相同的 32 位小写十六进制 ID |
| `sha256` | 原始请求正文的 SHA-256 小写十六进制值 |

发送端将端点及信任根摘要与回执绑定。保留原始事件，重试时跳过已确认项。归档或轮换接收端及信任根前先对账，按现场保留策略一起归档事件和回执。变更端点后旧回执不会被静默复用。事件包含设备和站点标识，接收方应具备相应数据权限。接收系统确认入库后，仍需在现场验证路由、人员接收和升级流程。

## 启用与值守

在各自的主机上安装对应的 service 和 timer 文件，完成上面的配置，再执行 `systemctl daemon-reload`。签名站执行 `systemctl enable --now wros-renew.timer`。收件端执行 `systemctl enable --now wros-duty.timer`。通过 `systemctl list-timers` 查看调度，通过 `journalctl -u wros-renew.service` 或 `journalctl -u wros-duty.service` 核对结果。模板中的间隔决定下一次检查时间。服务和 HTTPS 请求没有固定执行超时。同一任务尚未退出时，定时器不会启动第二份。

独立监测证书及 CRL 剩余有效期、`RENEWAL_FAILED`、`DELIVERY_UNCONFIRMED`、最近一次成功时间、仍在执行的任务、未确认队列和磁盘空间。网络长期无响应时要能通过其他渠道告警。恢复前保留已有请求、收件记录和回执。拒绝错误响应时进程以非零状态退出，下一次调度复用原始数据。
