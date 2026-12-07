# Perl

`wrperl.py` 将入口脚本和显式列出的模块构建成可独立运行的 Core Wasm。安装包内的解释器是 Perl 5.42.0。构建时会校验已安装解释器的 SHA-256，然后把项目文件的原始字节写入被动数据段。

## 在自己的目录中安装和构建

从空目录开始。这一提交同时提供单线程和多线程 Perl。以下命令安装二进制包，然后在安装前缀外构建并运行读数示例。

```sh
set -e
SDK_COMMIT=fe9fa48298129466d809fa2b74ac95106ffa3872
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
curl -fsSL --retry 2 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
echo '80f6a7eb9c7109abe3e4ce86180fe720ba4446a73354269ed72ad53d243552bb  install.py' | sha256sum -c -
python3 -IB install.py install --commit "$SDK_COMMIT" --language perl --platform generic --mode binary --prefix "$PWD/sdk" > selection.json
UWVM_ROS_SDK_ROOT=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
export UWVM_ROS_SDK_ROOT
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
cp -R "$UWVM_ROS_SDK_ROOT/examples/perl" readings-project
cd readings-project
wrperl.py --entry main.pl -o readings.wasm main.pl lib/Readings.pm
wrperl.py --run int main.pl lib/Readings.pm --args 18 21 27
xmake f -y
xmake build
xmake test readings/int
```

示例输出 `samples=3 mean=22.0`。客体在 `/wros/perl/app` 下保留项目的相对路径。Perl 依次搜索项目的 `lib` 子目录、项目根目录和解释器自带的模块。脚本可以使用通常的参数、标准输入输出、`__FILE__` 和 `__DATA__`。用 `wrperl.py --run int -` 可从标准输入读取脚本。

解释器自带 `Text::Tabs`、`Text::Wrap` 和后者使用的 `re` pragma。静态链接的 `mro` XS 扩展支持 C3 多重继承、`next::method` 及 `overload` 的继承方法查询。项目可以直接使用这些模块。加载额外的原生 XS 扩展仍待验收。

从生产源码 `8af42c0dcb54` 起，每个目标配置还会生成自己的 `Config` 和 `XSLoader`。使用这些模板的项目可通过 `XSLoader` 加载上游原版 `mro.pm`，也可通过 `$Config{ptrsize}` 查询客体指针的字节数。

上述固定提交提供 11 个 WASIp1 模板。四种指针与插桩配置各有单线程及多线程 EH 模板，另有三种单线程无 EH 模板。`--target wasm32` 和 `--target wasm64` 选择普通指针 ABI。`--target wasm64_adm16` 默认启用 MTE，可用 `--no-mte` 关闭插桩。运行时用 `--memtag-mode no|unchecked|checked` 选择 VM 的标签行为。

## 解释器线程

发行清单中含有 `"ithreads": true` 的安装包另外提供四种启用 EH 的线程模板。通过 `--threads` 可以使用 Perl 的 `threads`、`threads::shared` 及其静态链接的 XS 依赖。工作线程接收克隆的 Perl 解释器，通过 `:shared` 标记共享变量，使用 `lock` 加锁，使用 `join` 取得线程的返回值。

在刚才复制的读数项目目录中继续执行以下命令，构建并运行共享锁示例。

```sh
cd threads
wrperl.py --threads --run int thread-shared.pl
xmake f -y
xmake build
xmake test thread-shared/int
```

共享锁示例输出 `shipment locked_total=42 subtotal_join=12,30`。Xmake 在测试摘要中报告运行结果。

## 单线程 Perl 的异常处理

若已安装的 `share/uwros/perl/wasm64_adm16-wasip1/release.json` 含有 `"serial_noeh": "nomte"`，该版本另有三个单线程无 EH 模板，分别用于普通 wasm32、普通 wasm64 和无插桩 ADM16。Perl 通过保存和恢复执行现场来实现 `eval` 和 `die`。以下命令可在读数项目目录中构建并运行示例。

```sh
wrperl.py --target wasm64_adm16 --no-mte --no-eh --run int main.pl lib/Readings.pm --args 18 21 27
```

带 MTE 的无 EH 模板仍无法通过嵌套异常恢复测试。多线程无 EH 模板尚待实现。
