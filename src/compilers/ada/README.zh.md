# WASIp1 上的 Ada

GNAT LLVM 前端可编译 Ada 包和独立主程序。默认使用 64 位指针、ADM16、四位 MTE、Wasm EH 和私有内存。Linux x86_64 上的一键安装会校验官方 AdaWebPack 编译器与 binder、WROS 工具，以及预编译的 Ada 和 C sysroot。

从自己的项目目录构建随附的独立程序。GNAT binder 会先初始化 Shipments 包，再调用 Manifest 主程序。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/ada-standalone" manifest
cd manifest
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --main manifest.adb shipments.adb -o manifest.wasm
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build manifest
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

示例应输出 `parcels=47`。在多文件 Xmake 项目中用 `add_files` 声明源文件，用 `set_wros_entry` 指定主程序文件。C 主程序用 `--c-main main.c`，启动和退出时调用 Ada binder 的初始化和清理过程。`examples/ada` 演示了从 C 向 GNAT 字符串散列函数传递十六字节包裹标签。

`-c` 生成一个可重定位对象，`--ali` 保存对应的 GNAT 库信息。带显式 C 导出的独立 reactor 可使用无需动态初始化的纯 Ada 包。用 `-I` 添加外部 Ada 源码目录。

```sh
cd ..
cp -R "$UWVM_ROS_SDK_ROOT/examples/ada" parcel-labels
cd parcel-labels
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --c-main main.c parcel_keys.adb -o labels.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --target wasm32_adm4 --reactor \
  --export parcel_label_hash --export parcel_address_bits parcel_keys.adb -o labels-core.wasm
```

十六档宿主命令配置包括普通 wasm32、普通 wasm64、纯 wasm64_adm16 和插桩 wasm64_adm16，各自叠加线程和 Wasm EH 开关。运行时归档安装在 `lib/ada`，GNAT 从 `include/sysroot/ada` 读取规格和泛型包体。可重定位对象和独立 reactor 也支持其他合法的 ADM 位数。MTE 插桩需要至少四个掩码位。GNAT 在语义分析前确定整数、字与指针的宽度。`Long_Long_Float` 采用 binary64，与 C 互调时应使用匹配的双精度类型。WASI C long double 使用 binary128。

AdaWebPack 运行时支持局部异常处理和同步程序。Ada 任务和异常跨栈传播还需要相应的运行时支持。共享内存和 Wasm EH 开关选择客体命令 ABI。上游提交、许可证和本地修改见 `src/runtimes/ada/upstream.json`。

源码重建时，使用 SDK 的 LLVM 23.1.5 开发树执行 `src/compilers/ada/build_host.py`，用 `src/compilers/package_native.py` 打包得到的 `wros-ada-scoped-storage`。再向 `src/runtimes/ada/build_runtime.py` 指定官方 GNAT 目录、已安装的 C SDK 和两个 WROS IR 工具，分别构建各档位。`src/runtimes/ada/stage_release.py` 核验十六个归档，按指针宽度归集 GNAT 绑定文件。构建器固定绑定记录中的时间戳，并使用相对单元名，以便在另一个构建目录复现。
