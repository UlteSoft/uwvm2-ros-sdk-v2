# WROS 的 QuickJS

[English](README.md)

QuickJS 2026-06-04 固定到上游提交 `3d5e064e9dd67c70f7962836505a7fa067bf0a4e`。可编辑的源码及 MIT 许可证位于 `quickjs/`。发行包、选用的上游文件和本地修改均有 SHA-256 记录。WASIp1 适配为独立管理的对象分别分配内存，线程配置启用上游的 Atomics 实现。[上游版本](upstream.json) · [源码摘要](quickjs/official-source.json)

将 `C_SDK` 设为已安装的 WROS C 工具链目录，在本目录运行以下命令构建默认解释器。默认客体使用 wasm64 ADM16、MTE 插桩和 Wasm EH，关闭线程。

```sh
mkdir -p .tmp/quickjs/default
python3 -IB build_runtime.py --cc-sdk "$C_SDK" --output .tmp/quickjs/default
python3 -IB link_image.py --cc-sdk "$C_SDK" --archive .tmp/quickjs/default/libquickjs.a --output .tmp/quickjs/default
```

分别构建普通 wasm32、普通 wasm64 和带或不带 MTE 的 wasm64 ADM16，每种配置独立选择 EH 和线程开关。执行 `python3 -IB package_release.py --output DEST .tmp/quickjs/*/image.json` 核验 16 份构建记录。打包工具在 `DEST` 下的 `wasm32-wasip1/wrjs`、`wasm64-wasip1/wrjs` 和 `wasm64_adm16-wasip1/wrjs` 分别生成包含 4、4 和 8 个配置的可复现 tar.xz 归档。

安装所得的 `wrjs.py` 将用户的 JavaScript 模块嵌入预编译解释器。选择 ROS 操作时，命令会链接 C 适配代码及相应的客体静态库。每个 WASI 和 ROS 导入均受 VM 权限控制。[构建 JavaScript 应用](../../../document/zh/languages/js.md)
