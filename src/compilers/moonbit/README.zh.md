# WROS MoonBit 编译器

`wrmoonbit.py` 将可执行 MoonBit 包编译成 Core Wasm。Moon 解析已锁定的包依赖，
`moonc` 生成 C，WROS Clang 编译并链接对应的 WASIp1 sysroot 和 MoonBit 运行库。
上游原生编译器和 Core 源码按官方提供的版本使用。

执行 `python3 install.py install --language moonbit --platform generic` 安装。
安装器获取 [release.json](release.json) 固定的上游编译器和 Core 源码，
并展开预编译的 Core 接口与 16 档 WASIp1 运行库。
进入 MoonBit 工程后，运行安装前缀下的 `bin/wrmoonbit.py . -o app.wasm`。
使用 Xmake 时将 `UWVM_ROS_SDK_ROOT` 设为 MoonBit 的安装前缀，把 `examples/moonbit`
复制到新目录，在其中运行该前缀下的 `bin/xmake build` 和 `bin/xmake test`。

默认档位是 `wasm64_adm16-nothread-eh-mte`。可以用 `--target`、`--threads`、
`--eh` 和 `--mte` 选择其他档位。发布 ABI 为 `wasm32`、`wasm64` 和
`wasm64_adm16`。MTE 要求 ADM 至少为 4 位。每档使用相匹配的静态运行库。

运行库在 SDK 制包阶段构建。构建器写入
`lib/<triple>/<profile>/libmoonbit.a` 和 `moonbit-runtime.json`，后者记录运行库、
档位、MoonBit 编译器及 C sysroot 的对应关系。编译器在链接前校验该记录。

在离线源码构建中，`SDK` 指向 SDK 检出，`C_SDK` 指向已安装的 C 工具链，
`MOON_HOME` 指向已包含 native Core 的 MoonBit 工具链，`MOON_RT` 指向静态运行库
目录。在应用项目目录执行以下命令。已有配套静态运行库时可以直接执行第二条。

```sh
python3 "$SDK/src/compilers/moonbit/build_runtime.py" \
    --sdk "$C_SDK" --moon-home "$MOON_HOME" --output "$MOON_RT"
python3 "$SDK/src/compilers/moonbit/wrmoonbit.py" \
    --sdk "$C_SDK" --moon-home "$MOON_HOME" --runtime-root "$MOON_RT" \
    . -o app.wasm
```

第三方 Moon 依赖应在断网前解析。驱动按锁定的构建计划处理一个可执行包，
使用 Core 和 JSON 库所需的可移植 C 运行库。依赖原生 C stub 或宿主系统库的包仍需
对应的 WASIp1 适配。共享内存档位设置 Wasm 内存和链接特性，MoonBit 语言并发与
平台相关的运行时服务需单独验收。
