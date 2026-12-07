# PHP 项目

使用 SDK 根目录的 `install.py` 选择 `php` 语言和 `generic` 平台。安装目录包含 Python 打包工具、Wasm 解释器、Xmake 规则和宿主 VM。将 `UWVM_ROS_SDK_ROOT` 设为安装器输出的 PHP 目录。在含有 `main.php` 和 `lib/charges.php` 的外部项目中运行以下命令。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --entry main.php -o billing.wasm main.php lib/charges.php
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --run int --entry main.php main.php lib/charges.php
```

传入一个目录时，入口默认为 `main.php`。使用 `--project-root` 并列出文件，可以把其他资源一同封装。PHP 可用 `__DIR__`、`require_once` 或 `file_get_contents` 读取这些文件。Wasm 命令内的只读文件使用 `wros://project/` 路径。使用 `--run int -` 可以从标准输入执行 PHP。

默认配置是 wasm64 ADM16、开启 EH、单线程内存和 MTE 插桩。可选目标为 `--target wasm32`、`--target wasm64`、`--target wasm64_adm16`。可配置 `--threads`、`--no-eh` 和 `--no-mte`。对于已插桩产物，`--memtag-mode` 可选 `no`、`unchecked` 和 `checked`。线程配置提供共享 Wasm 内存。PHP Fiber 在单个请求内协作式切换。

安装目录中的 `examples/php` 是完整的 Xmake 项目。复制到可写目录后执行以下命令。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/php" billing-project
cd billing-project
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

[PHP 解释器源码](../../../src/runtimes/php/README.zh.md)

## 使用 Composer Semver 选择驱动版本

将安装包内的工程复制到可写目录。工程自带 Composer Semver 3.4.4，分别按三个应用的版本约束选择驱动。预期输出见下方。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/php/composer-semver" versions-project
cd versions-project
"$UWVM_ROS_SDK_ROOT/bin/wrphp.py" --entry main.php -o versions.wasm .
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -v
```

```text
controller 1.8.4
gateway 2.3.1
recorder 3.0.0
```
