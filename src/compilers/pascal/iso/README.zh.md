# WROS 标准 Pascal

`wrpascaliso.py` 通过 p2c 2.02.1 翻译 Pascal 程序，再用 WROS C 编译器生成
Core Wasm 命令。默认档位为 `wasm64_adm16-nothread-eh-mte`。`--target`、
`--threads`、`--eh` 和 `--mte` 可以选择其他档位。链接时使用与所选 C sysroot
配套的静态运行库。

执行 `python3 install.py install --language pascal --platform generic` 安装。进入用户工程，
用安装前缀下的 `bin/wrpascaliso.py app.pas -o app.wasm` 生成 Wasm。
使用 Xmake 时将 `UWVM_ROS_SDK_ROOT` 设为 Pascal 安装前缀，将 `examples/pascal`
复制到新目录，并在其中运行该前缀下的 `bin/xmake build` 和 `bin/xmake test`。
可以用 `set_wros_profile` 指定档位。

随包提供的 p2c 2.02.1 显式选用 wasm32 或 wasm64 的 C 数据布局。
`upstream.json` 记录原始提交和本地修改。用 `build_host.py` 构建 Linux 宿主翻译器，
运行库构建器一次生成全部 16 档。C sysroot 记录相同的宿主可以共用 Wasm 运行库。
给运行库构建器传入 `--target` 可从匹配的 C SDK 中选择单个档位。

```sh
python3 -B wrpascaliso.py --sdk "$C_SDK" --build-sysroots -o "$PASCAL_RUNTIME"
python3 -B wrpascaliso.py --sdk "$C_SDK" --runtime-root "$PASCAL_RUNTIME" \
    --p2c "$P2C" --p2c-home "$P2C_HOME" app.pas -o app.wasm
```

这条编译路径覆盖 p2c 接受的 Pascal 方言。Free Pascal 单元、Object Pascal 项目和
语言级线程需要各自适配。关闭 EH 时，运行库使用上游 `FAKE_TRY` 模式，运行时逃逸
退出进程。目录内保留修改后的运行库源码和许可证。
