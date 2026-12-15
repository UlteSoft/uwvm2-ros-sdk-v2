# robot_state 的只读 Guest 会话

每个会话使用已审批的站点配置、驱动别名 `joint-state` 和帧预算。它建立连接，提交观测请求，分段接收并验证回复，读取字段或原始字节，最后断开。只有读状态的权限。站点负责设备身份、数据新鲜度、报警和独立机械互锁。四个站点配置名只标识交换格式，不能据此认定原厂控制器通过验收。

## 选择语言和构建入口

从 SDK 根目录运行 `python3 install.py install --platform robot_state --language <语言> --mode bindings` 取得绑定源码。使用固定版本的安装器。二进制安装要选择有相应编译器的构建机。`list` 的 `robot_state_guest_clients` 列出完整会话语言，`robot_state_direct_clients`、`robot_state_guest_bridges` 和 `robot_state_linked_toolchains` 分别标明直接调用、桥接和安装器已整合的编译器。

| 语言 | 会话构建方法 |
| --- | --- |
| C、C++、Objective-C、Objective-C++ | 直接使用 [guest.h](guest.h) 或链接 [session.c](session.c) 和 [projection.c](projection.c)。参见 [C 示例](examples/site_probe.c)。 |
| Rust | 用 wrrs 编译 [site_probe.rs](examples/site_probe.rs)，按配置调用对应的轮询方法。 |
| Ada、Swift、MoonBit、C#、F#、Visual Basic | 选择 robot_state 的二进制编译器和 C 依赖，使用 [examples/session](examples/session) 下对应入口。 |
| Java、Kotlin、Pascal | TeaVM、Kotlin 或 Pascal 安装包中包含会话适配。分别使用 java、kotlin、pascal 示例。 |
| D、Fortran、Nim、Zig | 把应用编译成导出 state_main 的目标文件。与 [probe_main.c](examples/session/probe_main.c) 的目标文件及会话静态库链接。生产应用可自行提供入口。 |
| Odin、AssemblyScript、WAT | 将命令模块与会话模块合并。使用 [AS 示例](examples/session_probe.ts) 或 [WAT 示例](examples/session_probe.wat)。 |
| Go | 使用 wros/robot_state/guest 包。命令模块使用内存 0。合并前用 WROS_STATE_POINTER_MEMORY=1 编译会话模块。 |
| JavaScript、TypeScript | 用带 --robot-state 的 QuickJS 链接器和 guest.mjs。先把 TypeScript 编译为 .mjs。 |
| Python | 用 CPython 链接器的 robot_state 平台静态注册 wros_guest。 |
| Lua、Ruby、Tcl、Perl、PHP、R、Common Lisp | 在对应 build_runtime.py 中显式选择 --robot-state。将项目嵌入带会话接口的运行时，Ruby 使用 mruby，Common Lisp 使用 ECL。 |

## 运行约定

1. 用配置 ID 和帧预算调用 connect。返回 11 时由应用调度同一操作，参数保持不变。返回 0 后可进入 poll。其他值表示错误。
2. poll 成功后，size 返回正文长度，byte 或 byte_at 按零起始下标取字节，read 按 [projection.h](projection.h) 的字段编号读取。空帧长度为 0，越界字节为 -1，不可用字段为 NaN。不要启用假定所有浮点数都有限的优化。
3. 下一次 poll 或 disconnect 会使旧帧失效。失败和正常结束路径都要释放已打开的连接。disconnect 返回 11 时继续完成断开。会话层没有隐式截止时间。
4. 同一会话只有一个所有者。共享内存用原子字节操作传输，应用仍需保证完整请求、响应及长度槽的独占。多线程模块需要初始化每线程 TLS。使用 [memory.h](memory.h) 的内存绑定器在连接之前选择当前模块可见的工作区。WASIp1 使用内存 0。memory64 和 wasm64_adm16 的地址转换规则不同，须匹配目标编译器、运行时和库。

## 构建与审批

SDK 源码仓库提供 `src/qualification/bindings/robot_state_session_build.py`。运行子命令的 --help 查看输入。使用新输出路径。示例使用磁盘工作区中的文件。

```sh
build=src/qualification/bindings/robot_state_session_build.py
python3 "$build" objects --archive "$W/libwros_guest.a" "$W/probe.o" "$W/client.o" -o "$W/guest.wasm"
python3 "$build" merge go --program "$W/program.wasm" --session "$W/session-at-1.wasm" -o "$W/go.wasm"
python3 "$build" --private-workspace embed r --runtime "$W/R.wasm" --entry platform/robot_state/examples/session/r/main.R -o "$W/r.wasm"
python3 "$build" --private-workspace check "$W/r.wasm"
```

检查输出列出模块哈希、签名能力位、导入清单和建议权限。签名前核对所有导入与编译结果。生成部署文件时，按审核后的清单逐项指定 --startup-import。只有 R 和 ECL 示例需要 --private-workspace。其对应权限 wasip1.grant.private-workspace 和具体文件接口需要独立批准。监管器在隔离根内提供每次启动独有的 /scratch，退出后回收。它禁止执行、设备和提权，使用部署器磁盘，现场需配置容量管理。没有宿主目录参数，不继承环境，不开放标准输入或网络。未启用时文件操作默认为显式拒绝。

静态解释器可能引用未使用的操作。仅对逐项审阅过的拒绝项向 commission 传 --expect-startup-deny。其他告警、缺失的拒绝项、重复项、审批摘要变化或不匹配的执行回执均须停止验收。修改部署器、驱动、Guest 或建议权限后重新审批。

部署清单可显式选择 --engine aot --aot-policy fast-compile。其他可选策略为 default、balanced 和 max。省略策略时保持 VM 自身的默认选择。解释器拒绝 AOT 策略。策略变化会改变清单摘要，需重新审核。仿真环境下的冷启动时间不能预测现场控制周期。
