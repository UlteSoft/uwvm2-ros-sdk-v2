# 整理 C 系语言二进制发行候选

五种 Linux 宿主均提供四个独立选项。选择 `c` 安装 `bin/wrc`，`cpp` 安装 `bin/wrcc`，`objc` 安装 `bin/wroc`，`objcpp` 安装 `bin/wrocxx`。每个二进制选项会下载自己的原生编译器、链接器、归档器、Clang 资源头文件、公共头文件、CRT 对象和 guest 库。Objective-C 和 Objective-C++ 还获取 GNUstep 归档、运行时收据与构建时的两份源码清单。Xmake 和 VM 来自所选宿主的官方发行包。[宿主工具](host-tools.md)

| 主内存目标 | WASIp1 库配置 |
| --- | --- |
| `wasm32` | 关闭 MTE，EH 和线程分别可开关 |
| `wasm64` | 关闭 MTE，EH 和线程分别可开关 |
| `wasm64_adm16` | MTE、EH 和线程分别可开关 |

上述十六档均使用 Core 3.0。C 系语言默认选用 `wasm64_adm16`，开启 MTE 插桩和标准 Wasm EH，关闭线程。传入 `--no-eh` 可选择关闭 EH 的库。安装目录中的 `share/toolchains/portable/distribution.json` 在 `sdk_producers` 字段记录原生工具和 guest 库各自的 SDK 源码提交，同时列出本机程序的 SHA-256、构建 guest 的 x86-64 编译器摘要，以及每档资源和收据的摘要。GNUstep 收据另行核对相应 C/C++ target 记录的哈希。[指针 ABI 与内存选择](cfamily-linear-memories.md)

## 当前发行选项

采用逐内存 ADM 的版本在五种 Linux ABI 上提供 C、C++、Objective-C、Objective-C++ 和 WAT，Objective-C 系列使用 generic 平台。`--language rust --mode bindings --no-mte` 可安装配合外部编译器使用的 Rust 绑定。AssemblyScript 有界驱动、Go、TinyGo、打包的 Rust、Java、JavaScript、TypeScript、Python 与 Zig 工具链仍需迁移旧的编译器、运行时或指针表示。仓库保留其源码和平台绑定。

使用 libc++ 文件流时，编译器按所选 ABI 的精确签名核对 Preview1 的 `fd_fdstat_set_flags` 和 `path_open` 导入。wasm64 的这两个名称都有 `_wasm64` 后缀。运行时打开文件需要 VM 授予相应接口、预打开的目录和足够的描述符权限。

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

## 验证 C 和 C++ 默认受管理内存发行配置

发行索引为空时，二进制安装选用已分发的 EH 库，生成的收据记为 instrumented。严格默认路由需要五种宿主各自匹配的安装策略、sysroot、VM 和已审阅结果。分发目录中的编译器与 guest 生产者标识对应归档的实际构建。

冻结包含公开编译器、VM 锁、安装策略和资格源码的 SDK。将已发布版本的完整 Git SHA 设为 `SDK_COMMIT`，在该检出目录生成输入清单，将其打印的 SHA-256 独立交给各宿主的验收人员。清单绑定每门语言的 SDK、sysroot 闭包、三种原生工具和对应宿主的 VM ELF。

```sh
runner=src/qualification/cfamily/strict_neighbors/run.py
python3 -I -B "$runner" plan --sdk-commit "$SDK_COMMIT" --output .tmp/strict-plan.json
```

在 Linux x86-64、i686、AArch64、arm 和 armhf 各自匹配的 Linux 用户空间中使用 Python 3.11 或以上版本。先在线通过公开安装器安装两门语言，再从冻结的检出目录运行宿主资格程序，使用分发的 `.tmp/strict-plan.json` 和独立收到的 `PLAN_SHA256`。启动器使用 SDK 的离线 Bubblewrap 环境及 64 GiB systemd 用户作用域，只读挂载两个安装目录，将工作数据写入新的项目工作目录。宿主 Python、两个前端和两个已安装 VM 的 ELF ABI 必须一致。[隔离环境要求](cfamily-mte-performance.md)

```sh
runner=src/qualification/cfamily/strict_neighbors/run.py
base="$PWD/.tmp/strict-install"
mkdir -p "$base/tmp"
export TMPDIR="$base/tmp" TMP="$base/tmp" TEMP="$base/tmp"
for lang in c cpp; do
  python3 -I -B install.py install --commit "$SDK_COMMIT" --platform generic \
    --language "$lang" --mode binary --prefix "$base/prefix" > "$base/$lang.json" || exit 1
done
cc_sdk=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["directory"])' "$base/c.json")
cxx_sdk=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["directory"])' "$base/cpp.json")
python3 -I -B "$runner" host --cc-sdk "$cc_sdk" --cxx-sdk "$cxx_sdk" \
  --plan .tmp/strict-plan.json --plan-sha256 "$PLAN_SHA256" --work .tmp/strict-host
```

两个公开前端采用默认的 `wasm64_adm16`、Core 3.0、EH 开、MTE 开、单线程、`-O3 -g`。每种语言均编译并运行实际栈对象世代、六个独立全局对象、含两个内部指针的聚合、真实分配与释放，以及 libc 排序、格式化和解析。C++ 默认程序还检查 `new[]` 和 `delete[]`，驱动编译随包的 Herbceptions 示例。独立的 C 对象和 C++ 程序使用同一默认 EH sysroot，共同检验原生异常的捕获、重抛和析构。两种语言的严格路由均须提供异常展开证据。INT 和 LLVM AOT 分别以同步软件标签检查执行每个最终模块。对象退休后只用此前保存的数值地址读取独立的标签 shadow，各世代的标签值允许重复。

审阅 `.tmp/strict-host/evidence` 中的实际命令、原始输出、Wasm、构建回执和各项证明。宿主完整通过后打印 `candidates.json` 的 SHA-256。分别转移五个宿主的完整证据目录，用独立审阅确认的五个摘要执行聚合。聚合器会再次校验证据文件、配置、实际命令、观察值和必需证明，然后写入候选索引。

```sh
python3 -I -B "$runner" index --sdk-commit "$SDK_COMMIT" \
  --result .tmp/exports/linux-x86_64 "$X86_64_SHA" --result .tmp/exports/linux-i686 "$I686_SHA" \
  --result .tmp/exports/linux-aarch64 "$AARCH64_SHA" --result .tmp/exports/linux-arm "$ARM_SHA" \
  --result .tmp/exports/linux-armhf "$ARMHF_SHA" --output .tmp/strict-index/memory-neighbors.json
```

在后续发行提交中将审阅通过的索引收录到 `src/compilers/cc/distribution/memory-neighbors.json`，其中 `defaults[language][host]` 固定对应完整路由的规范化摘要。随发行归档输入清单和五个证据目录。在每台宿主重新安装包含索引的提交，以默认 `wrc` 和 `wrcc` 加 `--build-receipt` 编译应用，再执行 `python3 -I -B "$sdk/install/qualification.py" --artifact "$wasm" --receipt "$wasm.wros-build.json" --vm "$sdk/bin/uwvm2-ros" --approved-receipt-sha256 "$APPROVED_RECEIPT_SHA256"`，核对严格回执、获准路由和部署 VM。默认路由仅对完全匹配的设置生效。`-O0`、`--no-debug`、`--no-eh`、`--threads` 等显式请求按所选配置构建。添加 `--require-qualified` 需要完全匹配的已审阅路由。

[English](../en/cfamily-release.md)
