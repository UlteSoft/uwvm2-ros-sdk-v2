# 整理 C 系语言二进制发行候选

五种 Linux 宿主均提供四个独立选项。选择 `c` 安装 `bin/wrc`，`cpp` 安装 `bin/wrcc`，`objc` 安装 `bin/wroc`，`objcpp` 安装 `bin/wrocxx`。每个二进制选项会下载自己的原生编译器、链接器、归档器、Clang 资源头文件、公共头文件、CRT 对象和 guest 库。Objective-C 和 Objective-C++ 还获取 GNUstep 归档、运行时收据与构建时的两份源码清单。Xmake 和 VM 来自所选宿主的官方发行包。[宿主工具](host-tools.md)

| 主内存目标 | WASIp1 库配置 |
| --- | --- |
| `wasm32` | 关闭 MTE，EH 和线程分别可开关 |
| `wasm64` | 关闭 MTE，EH 和线程分别可开关 |
| `wasm64_adm16` | MTE、EH 和线程分别可开关 |

上述十六档均使用 Core 3.0。C 系语言默认选用 `wasm64_adm16`、EH、MTE 和单线程。安装目录中的 `share/toolchains/portable/distribution.json` 在 `sdk_producers` 字段记录原生工具和 guest 库各自的 SDK 源码提交，同时列出本机程序的 SHA-256、构建 guest 的 x86-64 编译器摘要，以及每档资源和收据的摘要。GNUstep 收据另行核对相应 C/C++ target 记录的哈希。[指针 ABI 与内存选择](cfamily-linear-memories.md)

## 当前发行选项

采用逐内存 ADM 的版本在五种 Linux ABI 上提供 C、C++、Objective-C、Objective-C++ 和 WAT，Objective-C 系列使用 generic 平台。`--language rust --mode bindings --no-mte` 可安装配合外部编译器使用的 Rust 绑定。AssemblyScript 有界驱动、Go、TinyGo、打包的 Rust、Java、JavaScript、TypeScript、Python 与 Zig 工具链仍需迁移旧的编译器、运行时或指针表示。仓库保留其源码和平台绑定。

## 生成候选

在 SDK 源码目录运行发行工具。令 `RELEASE_PARENT` 为包含安装器和本次发行源码的完整 Git 提交号。下列四个目录变量使用绝对路径。原生 producer 提供 `host-ARCH/candidate.json` 及 `host-ARCH/out/{clang,wasm-ld,llvm-ar}`。打包 producer 在 `ARCH/packages.json` 旁提供三个压缩包。guest producer 提供 `evidence/{frozen-inputs,producer,sysroot-inputs}.json`、`producer/bin/` 和各档的 `work/PROFILE/{package.json,objc.json,packed/}`。输出目录应使用新路径。

```sh
python3 -I -B tools/stage_cfamily.py \
  --base-commit "$RELEASE_PARENT" \
  --compiler-commit 97bf54c963f206e8f5efc31106f0fca985d77d37 \
  --guest-commit 364e72cc6112b353abe7e777ebc7479cb317628a \
  --host-builds "$HOST_BUILDS" --host-packages "$HOST_PACKAGES" \
  --guests "$GUEST_BUILDS" --output "$CANDIDATE"
```

工具核对原生压缩包和 ELF 的哈希、宿主 ABI、producer 身份、guest 构建配方、独立的库与头文件、压缩包内的每个资源头，以及 GNUstep 的源码清单快照。变更文件写入 `stage/`，基线提交和前后摘要写入 `release.json`，变更及退役路径写入以 NUL 分隔的 `release.paths0`。替换的原生归档及已退役的 guest 配置均列在路径清单中。完成安装的前缀只需其下载的文件即可工作。

使用安装了 Git LFS 过滤器的仓库，在输出目录建立独立索引，即可生成本地候选 Git 树。下列命令允许其他工作继续使用原检出目录和索引。应将树 ID 与发行清单一起保存。宿主安装、guest 执行、严格 MTE 审阅和发布分别为该树与对应 VM 记录实际结果。

```sh
(
  export GIT_DIR="$(git rev-parse --absolute-git-dir)"
  export GIT_WORK_TREE="$CANDIDATE/stage" GIT_INDEX_FILE="$CANDIDATE/review.index"
  cd "$GIT_WORK_TREE" || exit 1
  sha256sum --quiet --check "$CANDIDATE/SHA256SUMS" &&
    git read-tree "$RELEASE_PARENT" &&
    git --literal-pathspecs add -A --pathspec-from-file="$CANDIDATE/release.paths0" --pathspec-file-nul &&
    git diff --cached --stat "$RELEASE_PARENT" && git write-tree
)
```

[English](../en/cfamily-release.md)
