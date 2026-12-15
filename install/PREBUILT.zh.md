# 离线安装预编译工具链

`prebuilt.py` 复用已经审查的二进制安装清单。它分别记录构建机和部署机的 Linux ABI。编译器在构建机运行，目标 VM 和运行库使用另一个目录。脚本不会连接设备或启动包内程序。生产部署仍须在现场完成签名、授权和驱动验收。

## 使用离线包

在独立可信渠道核对归档与安装脚本的摘要。解包后在顶层目录运行以下命令。使用 Python 3.12 或更高版本，输出目录必须是新目录，父目录和临时目录位于磁盘。用经过独立审核的 index.json 摘要设置 PIN。校验失败时，停止使用该包。

~~~sh
python3 -B install/prebuilt.py verify . --sha256 "$PIN"
python3 -B install/prebuilt.py install . --sha256 "$PIN" \
  --platform robot_state --language rust --deployment-host linux-armhf \
  --output "$PROJECT/producer"
~~~

安装报告中以 binary 结尾的目录包含对应平台编译器，C 依赖按需要安装在相邻目录。deployment 中包含带摘要的目标运行时目录。部署时只传递经核准的运行时和签名后的应用所需文件。如果只需目标运行时，可加 --runtime-only 并选择新的输出目录。该选项不会复制编译器。核对 CPU 特性、系统库和驱动的步骤仍由目标部署流程负责。

如果构建机 ABI 与索引不符，完整安装会失败。需要本机编译时，应另选具有该主机原生编译器的发布包。移动安装目录或重新编译可能改变模块内容及其摘要，包括 .NET 嵌入的源码路径。交付时对最终产物重新签名并批准，不能复用旧摘要。

## 从已审核的同一版 SDK 生成离线包

~~~sh
python3 -B install/prebuilt.py pack "$SELECTION_ROOT" \
  --matrix "$PAIRS_CSV" --output "$NEW_PACK"
~~~

SELECTION_ROOT 为包含各平台和 deployment 目录的安装根。CSV 每行对应一个组合，字段包括 platform、language、build_host、deployment_host、compiler_selection_sha256、vm_sha256 和 c_compiler_selection_sha256。最后一列在不依赖 C 时为空。打包只收集清单中的普通文件，按 SHA-256 去重。安装时复核对象摘要、长度、权限和 VM 的目标 ABI。离线包的索引摘要用于完整性校验，不能单独证明发布者身份。请从相同的可信 SDK 版本取得 install/prebuilt.py 和 install/install.py。
