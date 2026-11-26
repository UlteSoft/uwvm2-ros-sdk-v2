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

区间描述链接器分配的静态存储和初始栈。运行时栈用量须在预留范围内。其他线程的栈和 TLS 分配、应用自行选择的字节偏移与分配器所有权需要各自的布局约定。本例验证链接和静态放置。跨模块分配与释放需要单独的分配器约定。

[English](../en/cfamily-linear-memories.md)
