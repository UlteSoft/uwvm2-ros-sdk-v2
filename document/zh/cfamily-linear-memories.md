# C 系语言的线性内存指针

[24 项前端请求与跨模块类型验收](cfamily-profile-requests.md)

C、C++、Objective-C 和 Objective-C++ 驱动默认选择 `--target wasm64_adm16`。普通 `T *` 使用内存 0 及所选 ABI。其他目标可写为 `wasm32`、`wasm64`、`wasm32_admN` 或 `wasm64_admN`。sysroot 须与 ABI 匹配。普通内存的忽略位数为零。W 位 ADM 内存忽略指针操作数的高 N 位，其中 W 为 32 或 64，且 0 ≤ N < W。启用标签的内存从忽略位中保留四位作为标签，其位置在运行时决定。

限定符写在所指对象类型上。参数为固定内存索引，须是 0 至 65535 的整数常量表达式。索引 0 的位宽和 N 必须与主 ABI 匹配。限定符参与类型检查、函数签名、指针成员与 C++ 重载。指针占 W/8 字节。下面的两个 32 位指针类型使用相同的地址宽度和几何参数，索引分别为 1 和 3。

```c
__builtin_wasm_memory_define(1, 32, 0, 0, 1, 4, "samples");
__builtin_wasm_memory_define(2, 64, 16, 1, 1, 4, "labels");
__builtin_wasm_memory_define(3, 32, 0, 0, 1, 4, "history");

typedef int wasm32(1) *sample_ptr;
typedef int wasm64_adm16(2) *label_ptr;
typedef int wasm32(3) *history_ptr;

int read_sample(sample_ptr p) { return *p; }
void write_label(label_ptr p, int n) { *p = n; }
int read_history(history_ptr p) { return *p; }
unsigned long long grow_labels(unsigned long long pages) {
    return __builtin_wasm_memory_grow_for((label_ptr)0, pages);
}
```

文件作用域的内建声明直接生成集成汇编器指令，无需初始化函数。`__builtin_wasm_memory_define(I,W,N,flags,min,max,"export")` 静态定义内存，空导出名 `""` 表示私有。`__builtin_wasm_memory_import(I,W,N,flags,min,max,"module","field")` 静态导入内存。min 和 max 以 65536 字节页为单位，max 为 `-1` 时无显式上限。标志 1 开启 WasmMTE，要求 N ≥ 4。标志 2 开启共享，要求指定上限，两者同时开启时取 3。名称带 `_pages` 的内建声明在最后额外接收页大小的二进制对数，可取 0 或 16。可用地址位数也限制页数。次级内存零初始化，静态 C 对象、栈和堆使用内存 0。

消费模块可以用下列声明导入提供方的内存。

```c
__builtin_wasm_memory_import(1, 32, 0, 0, 1, 4, "app.sensor", "samples");
```

先链接提供方，再通过公开驱动为消费模块逐项选择主内存及次级导入。下例的 `app.heap` 导出本地定义的 `memory`，其类型与消费方的主 ABI 相符。驱动读取各提供方二进制，按索引、模块名、字段名和完整内存类型核对最终导入。`--build-receipt` 还会记录提供方摘要。

```sh
wrc --reactor --export read_sample consumer.c -o consumer.wasm \
    --memory-import 0 app.heap memory heap.wasm \
    --memory-import 1 app.sensor samples sensor.wasm
```

直接使用 Clang 时可用 `-Xlinker --import-memory=app.heap,memory` 指定主内存。最终索引必须连续。Wasm 按先导入、后定义分配内存索引。导入次级内存时，必须同时导入主内存以保持 C ABI 的索引 0。在线程配置下，也可沿用 `--shared-memory-pages` 选择有上限的主内存 `env.memory`。最终每个非零索引都须有一个明确定义或匹配导入。链接器会合并相同的导入，报告所有者冲突，并在 `wasm-ld -r` 部分链接时保留尚未解析的类型要求。独立汇编文件用 `.wasm_memory_type I,W,N,0` 声明所用类型，标量访存可写为 `i32.load 0:memory=I`。

`__builtin_wasm_memory_size_for(p)` 与 `__builtin_wasm_memory_grow_for(p,pages)` 根据指针类型选择内存，返回无符号 W 位页数，增长失败时返回全一。也可直接使用 `__builtin_wasm_memory_` 前缀的 `size32(I)`、`size64(I)`、`grow32(I,pages)`、`grow64(I,pages)`。普通指针解引用生成携带对应索引的 load 或 store。指针差、比较与真假判断使用低 W−N 个地址位，按元素移动指针时保留忽略位。这些语义独立于 sanitizer。显式转为整数后，整数运算使用完整的位表示。

带次级内存限定符的指针可以传给新版编译器的 `__builtin_wasm_memtag_store(I, p, bytes)` 与 `__builtin_wasm_memtag_storez(I, p, bytes)`。常量索引 `I` 必须与指针的内存编号一致。地址和字节数均采用该内存的位宽。使用前检查动态长度在目标位宽和分配范围内。给其他模块的指针转成主内存的 `uintptr_t` 可能会截断高位。只有管理这段分配的代码才应改变标签。`storez` 还会清零相应数据。旧预编译版本需要先更新，测试用例见[编译器检查](../../src/compilers/cc/llvm-project/clang/test/CodeGen/WebAssembly/memtag-typed-store.c)。

新版 SDK Clang 提供 `__builtin_wasm_memory_copy(dst, src, bytes)`。使用 `-mmultimemory -mbulk-memory`。编译器从两个指针各自的类型取出本模块可见的内存索引。普通指针选择主内存，带限定符的指针选择其声明的内存。保留完整地址，包括 ADM 和分配标签。目的对象必须可写。两端都是 64 位地址时长度为 i64，其余情况为 i32。传入动态长度前应检查符号、两端可用范围和公共位宽。混合宽度时禁止把过宽的动态长度隐式截成 32 位。

同一内存的重叠范围按 `memmove` 语义处理。即使长度为零，两端的偏移也不能超过各自内存末尾。此操作不提供并发发布语义。共享工作区继续使用原子接口。显式关闭 `bulk-memory-opt` 也会关闭依赖它的完整特性，随后显式开启 `bulk-memory` 将恢复两者。旧工具链使用 SDK 的兼容路径。参见[代码生成和诊断检查](../../src/compilers/cc/llvm-project/clang/test/CodeGen/WebAssembly/memory-copy-typed.c)。

两个模块共享有标签的 ADM16 内存时，从 C 结构体读取指针成员会得到存储的全部 64 位。未插桩函数可以将该值连同长度转交给另一模块。解引用时，ADM 取地址操作数的低 48 位进行边界检查和字节访问。启用检查时，MTE 从原始操作数中取出内存所有者指定位置的四位标签，与访问涉及的每个 16 字节粒度的分配标签比较。单独关闭一个模块的检查后，导入内存的类型、地址域和存储的指针表示均保持原样。以 `--no-mte` 编译的读取方可以通过类型匹配的次级内存导入访问该所有者。[C/C++ 共享结构体示例与运行命令](cfamily-profile-requests.md#cc-共享指针与长度)

不同所有者之间的直接指针转换要求显式 C 风格强制转换或 C++ `reinterpret_cast`。源元数据非零或偏移超过目的地址范围时，执行转换会陷阱。确实需要传递字节偏移时，可以通过 `__builtin_wasm_memory_offset(p)` 提取偏移，并显式用可表示的整数构造目的指针。解引用该指针会访问目的内存。带标签的所有者可以用 `__builtin_wasm_memtag_pointer_extract(p)`、`__builtin_wasm_memtag_pointer_insert(p,tag)`、`__builtin_wasm_memtag_pointer_untag(p)` 按自己的内存索引操作标签，插入操作返回原指针类型。两种主 ABI 都可使用两种宽度的指针。`--no-mte` 关闭自动插桩，仍可在开启标签的次级内存上显式使用 MTE 指令。

## 在同一块导入的主内存内放置两个模块

`wrc`、`wrcc`、`wroc` 和 `wrocxx` 的最终链接均支持 `--primary-layout PLAN_JSON MODULE`。各参与模块使用同一份布局文件，并指定各自的模块名。每个条目在 `--memory-import 0` 指定的所有者内保留半开字节区间 `[begin, end)`。布局文件接受 1 至 256 个名称唯一的 `app.<id>` 条目。每个条目用 `end` 表示不包含在区间内的上界，用正整数 `stack_bytes` 表示栈大小。这三个字段均须为 16 字节对齐的整数。每个区间的起点必须大于零，整个区间必须位于所有者的**初始内存**内，且足以容纳栈。驱动会检查整份布局，拒绝区间之间或区间与所有者主动数据段之间的重叠。提供方若导出自己的零号内存，须使用专门提供存储的模块。包含可执行代码的 C 族提供方可以向参与模块导出单独的次级内存。

LLD 从指定基址放置模块的静态存储，包括对齐填充、已初始化数据、BSS、链接进来的 GNUstep 元数据，以及固定的 TLS 后备存储或共享初始化标志（如有）。模块的初始栈紧接在下一个 16 字节边界。发布前，驱动从最终二进制读取初始栈指针，检查预留栈和主内存中的主动数据段。启用 `--build-receipt` 后，回执的 `primary_layout` 记录完整布局、其规范化 SHA-256、选定模块名和实测的 `stack_low`、`stack_high`。静态存储连同对齐填充占用 `[begin, stack_low)`，初始栈占用 `[stack_low, stack_high)`。

下例用 C 构建一个单独导出带标签 ADM16 存储的所有者，并链接两个包含 GNUstep 类的模块。在 SDK 源码根目录执行，命令搜索路径应包含三个已安装驱动。[示例源码与布局](../../src/qualification/cfamily/typed_memory_abi/primary_layout)

```sh
example=src/qualification/cfamily/typed_memory_abi/primary_layout
wrc --target wasm64_adm16 --reactor --export storage_pages \
    "$example/owner.c" -o owner.wasm
wroc --target wasm64_adm16 --reactor --export next_value --build-receipt \
    --memory-import 0 app.pool storage owner.wasm \
    --primary-layout "$example/regions.json" app.left "$example/probe.m" -o left.wasm
left_receipt=$(sha256sum left.wasm.wros-build.json | cut -d ' ' -f 1)
cp "$example/probe.m" right.mm
wrocxx --target wasm64_adm16 --reactor --export next_value --build-receipt \
    -D PROBE_CLASS=RightRegionProbe --memory-import 0 app.pool storage owner.wasm \
    --primary-layout "$example/regions.json" app.right \
    --primary-layout-peer app.left left.wasm "$left_receipt" right.mm -o right.wasm
```

链接最后一个参与模块时，为其余每个模块各传一次 `--primary-layout-peer MODULE PEER_WASM RECEIPT_SHA256`，并使用该模块可信构建所产生的回执摘要。驱动检查回执摘要、模块二进制摘要、实际内存导入、具体所有者和实测布局。最终回执在 `primary_layout_peers` 中记录这些对端摘要。使用这组布局时，将各个具名参与模块分别实例化一次并绑定到同一所有者。使用这块内存的其他代码也应为它们保留对应的区间。

这些区间容纳由链接器放置的静态存储和各模块的初始栈，运行时用栈量须在预留范围内。共享 C 堆使用下述分配器链接选项。

## 在一个模块分配，在另一个模块释放

给一个参与模块传入 `--provide-allocator`，其他模块分别传入 `--import-allocator MODULE PROVIDER_WASM RECEIPT_SHA256`。`wrc`、`wrcc`、`wroc`、`wrocxx` 均支持这两个最终链接选项。所有参与模块采用同一布局，从同一所有者导入内存零。调用方直接使用标准分配函数，提供分配器的模块可以使用计划里的任意一个静态区。

以下命令展示两个应用源文件的链接。假设 `pool.wasm` 导出名为 `memory` 的带标签 ADM16 内存64，`regions.json` 含 `app.left` 和 `app.right` 两项。本地示例直接对刚生成的提供方回执求摘要，独立构建时应从可信发布清单取得 `left_pin`。

```sh
wroc --target wasm64_adm16 --wasi-reactor --build-receipt \
    --memory-import 0 app.pool memory pool.wasm --primary-layout regions.json app.left \
    --provide-allocator left_api.m -o left.wasm
left_pin=$(sha256sum left.wasm.wros-build.json | cut -d ' ' -f 1)
wroc --target wasm64_adm16 --wasi-reactor --build-receipt \
    --memory-import 0 app.pool memory pool.wasm --primary-layout regions.json app.right \
    --import-allocator app.left left.wasm "$left_pin" \
    --primary-layout-peer app.left left.wasm "$left_pin" right_api.m -o right.wasm
```

将存储所有者实例化一次，给两个模块绑定同一个内存对象，把 `app.left` 绑定到经校验的提供方实例。从提供方开始，为每个 WASI reactor 调用一次 `_initialize`。共享分配模式下，自管入口的 `--reactor` 会导出 `__wasm_call_ctors`，供应用自行安排初始化。普通应用函数继续用 `--export` 和 `--guest-import` 声明，允许这些函数与分配器来自同一模块。若计划中还有更多参与者，最后一个消费方可用 `--primary-layout-peer` 逐一钉住其他模块。

提供方直接链接选定 sysroot 中的 dlmalloc 和 sbrk 目标文件。LLD 把 `__heap_base` 设为所有保留区排他末端的最大值。堆先使用到 `__heap_end` 的初始空闲空间，耗尽后由提供方增长内存。消费方的普通分配、堆标签认领和释放，以及 sbrk 调用都交给同一提供方。消费方提供 `malloc`、`calloc`、`realloc`、`free`、`aligned_alloc`、`posix_memalign`、`malloc_usable_size`、`sbrk` 和三个 wasi-libc 内部分配别名的强定义，覆盖 `strdup` 等 libc 函数、GNUstep 运行时分配和配套 C++ 分配操作。直接访问内存或自行嵌入这些模块时，也要把内存零中的堆区留给提供方。

`shared_allocator` 回执记录分配角色、提供方和堆边界。提供方同时记录两个 sysroot 目标文件的摘要，消费方记录提供方 Wasm 和经批准的回执摘要。驱动读取实际内存导入、提供方的两个链接器边界和函数签名，对照回执检查指针位宽、ADM、标签模式和线程 ABI。跨模块传递时保留完整的指针元数据。零字节请求遵循选定 wasi-libc 的语义，调用方仍须遵守对齐、生命周期和成对释放规则。

普通 C 缓冲区可由任一侧释放。采用兼容 C++ ABI 和随包分配操作的模块可用匹配的 `new[]` 和 `delete[]` 交换相同普通元素类型的数组。带模块私有方法、虚表、回调或自定义分配器的对象，应在定义它的模块内销毁。独立链接的 GNUstep 运行时各自维护类注册表和消息分派表。模块间可以共享 C 缓冲区，也可以传递不透明句柄，通过所属模块提供的函数完成操作和最终释放。

`--threads` 要求有界共享内存，提供方会使用该 ABI 的带锁 wasi-libc 分配器。布局只测量每个模块的初始 C 栈。并发进入时，**每个工作线程中实际执行的每个模块**都需要独立的活动栈、栈指针和初始化好的线程局部存储。各栈的底层存储不能与其他活动栈或分配器交付给其他对象的空间重叠。WASIp1 线程入口建立进入模块的 C 上下文，嵌入层还需为该线程将调用的其他模块安装各自的上下文。只安装初始上下文时应串行进入。同一线程可以保留早先的活动栈帧，再次进入原模块。

可复制示例包含两个真实 GNUstep 模块。它检查双向分配、重分配和释放、共享内存增长，以及右模块调用左模块、再回调右模块、最后重入左模块时仍然存活的三个栈数组。`--objcxx` 还会跨模块交换 `new[]` 分配的数组。两个 WASI reactor 共同导入纯存储所有者 `app.pool`。脚本比较回调引导阶段与最终阶段的 Wasm 摘要。将安装好的 `wrwat` 和 `wroc` 放入命令搜索路径后，可在 Objective-C SDK 安装目录运行以下命令。

```sh
python3 examples/objc/shared-allocator/build.py build/shared-allocator
cd build/shared-allocator
uwvm2-ros --runtime-int --wasm-policy-global parser.baseline wasm3 \
    --wasm-policy-global parser.memory64 on --wasm-policy-global parser.table64 on \
    --wasm-policy-global parser.exceptions on --wasm-policy-global parser.adm on \
    --wasm-policy-global parser.memtag on --wasm-policy-global runtime.memtag-checks on \
    --wasm-policy-global runtime.memtag-backend software --runtime-memtag-mode sync \
    --wasip1-global-enable --wasip1-global-interface clock_time_get_wasm64 deny \
    --wasm-preload-library pool.wasm app.pool --wasm-preload-library left.wasm app.left \
    --wasm-preload-library right.wasm app.right --wasm-set-start-func 0 --run run.wasm
```

UWVM 会报告示例的应用回调环。退出状态为零表示两个 reactor 均已初始化，缓冲区、堆增长和栈检查全部通过。

`--target wasm32` 选择普通内存32，`--objcxx` 使用已安装的 `wrocxx`。示例的 `--threads` 选项链接线程 ABI，交换操作仍在一个线程中运行。[示例源码和构建脚本](../../src/examples/objc/shared-allocator)

[English](../en/cfamily-linear-memories.md)

C-family 线程程序自行定义零号内存时，默认在链接所需最小容量之上留出最多 64 MiB 的增长空间，并受地址域上限约束。这个设置只改变声明的最大页数。用 `--max-memory-pages 128` 或 `set_wros_profile({max_memory_pages = 128})` 可将总上限设为 8 MiB。如果上限容不下静态数据和栈，链接器会报错。导入零号内存时，用 `--shared-memory-pages` 或 `--memory-import` 选择提供方。
