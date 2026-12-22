# ROS 调用的内存选择

VM 按**直接发起导入调用的 Wasm 模块**解析 `memory`。先编号该模块导入的内存，再编号本地定义的内存。其他模块即使导出了内存，当前模块也要导入它才能使用。索引不会授予调用权限。驱动、时钟、模块交换的资源授权和原有约束仍然生效。

## 选择接口

- 普通 C/C++ 指针、切片和托管数组属于主内存。把非零索引同这些指针混用会返回参数错误 22 或语言对应的错误。WASIp1 的指针仍使用内存 0。
- 通用接口使用 C 的 `uwrosv2_memory_record`、C++ 的 `uwrosv2::memory_record` 或 Rust 的 `MemoryRecord`，调用对应的 `*_record_at`。打开别名用 `*_open_at` 或 `open_at`。其他语言用原始导入，或让负责传输的实现把缓冲区放到目标内存。仅返回标量的 `abi`、`capability.close`、`version`、`profile` 不接收内存。
- 平台 C、C++ 客户端使用 `client_init(index, cap)` 或 `RobotClient(index, cap)`，再调用 `encode_wire_at`、`decode_wire_at`、`feedback_submit_at` 等。编解码传入完整的选择值，包括需要的字节序或 RMW 标志。JavaScript 的 `callRawAt` 要求索引是无符号 32 位整数，其余数值为无符号 64 位 BigInt。
- 索引和请求、输出、长度槽共用一个地址空间。偏移、容量和长度参数均为 64 位，长度槽占 8 字节，按小端序读写。避免任何重叠，尤其要考虑 ADM 归一化后的别名。模块交换可能保留或擦除存储，务必遵守对应原始导入的所有权和生存期要求。

## 所有语言共用的调用约定

通用记录和平台操作都按 `(key, memory, request, size, output, capacity, written)` 调用。`key` 取该操作要求的能力句柄或格式选择值。`capability.open` 使用 `(memory, alias, size, out_cap)`。`memory` 是模块内的 `u32` 索引，其余参数保留 `u64` 位型。以有符号整数声明 Wasm 操作数的语言要按相同位宽传递位型。没有地址的操作维持原签名。

| SDK | 如何传入非零索引 |
| --- | --- |
| C、C++、Objective-C、Objective-C++、Rust | 使用记录描述符或客户端的 `*_at` 方法。Objective-C 和 Objective-C++ 分别使用 C 和 C++ 头文件。 |
| Ada、Fortran、MoonBit、Pascal、Swift | 平台使用 `wros_plat_encode_at` 等标量桥接函数，链接对应平台随附的 C 文件。Fortran 通用导入在 `wros_scene` 中，Pascal 使用 `uwrosv2_c_*`。 |
| AssemblyScript、Go（含 TinyGo）、Nim、Java、Kotlin、C#、F#、VB.NET | 使用平台生成的 `RawEncode` 或 `rawEncode` 等带索引的声明。Kotlin 也提供 `*At` 方法。 |
| D、Odin、Zig、WAT | 使用带内存参数的导入或对应的标量桥接函数。Zig 切片仍指向内存 0。 |
| JavaScript、TypeScript、Python | 通用 `wr_*`，平台 `callRawAt` 或 `call_raw_at`。Python 使用精确的整数，布尔值无效。JS 和 TS 的 64 位参数使用 `bigint`。 |
| Lua、Ruby、Perl、Tcl、Common Lisp、PHP、R | 嵌入方先通过 `set_indexed_carrier` 注册回调，再用 `call_raw_at`。Common Lisp 使用连字符，PHP 使用驼峰命名，R 加 `uwrosv2_` 前缀。 |

脚本回调接收完整操作名和上述原始参数，返回状态码。平台名使用合约中 `ident` 与操作名，以点连接。宿主需在当前调用模块中分派并执行授权检查。回调缺失返回 95，未知操作、参数个数或数值范围错误返回 22。Lua、Perl、PHP、R 可用无前导零的十进制字符串传递大整数。回调须保持精度。普通字节串回调不会自动获得访问附加内存的能力。

### 源码兼容性

重生成绑定并重新编译相关模块。Ada 域包装中与保留字冲突的四个方法改名为 `Abort_Record`、`Accept_Record`、`Begin_Record` 和 `Declare_Record`。MoonBit 参数门面使用 `Parameter::declare_parameter`，未在门面中修改的 `seq` 字段为只读。Fortran 中超过 63 个字符的本地函数名采用带摘要的短名称。对应 Wasm 操作名和 C 符号保持不变。

## 对已链接的模块添加私有内存

若编译器没有声明附加内存的选项，可在完成链接后、签名和打包前运行 SDK 中的工具。参数与下文 `wrrs` 一致。例中索引 1 是 65536 字节的 ADM16 内存，页大小为 1 字节，开启 MTE。输入文件最多 65472 字节。

```sh
python3 tools/secondary_memories.py guest.wasm -o multi.wasm \
  --secondary-memory 64 16 1 0 65536 65536 --init 1 64 request.bin
```

输入应是已验证的未签名核心模块。`--expect-memories` 默认值为 1，计入导入和本地定义。每次出现 `--secondary-memory` 都按顺序追加一个未导出的本地内存。可省略或重复 `--init`，只允许初始化本次新增内存的初始范围。输出文件必须尚不存在。原有导入、导出和索引不变，已有指令和指针不会重定向。要访问新增内存，应用必须使用对应的索引调用或内存指令。请对新产物重新执行 VM 校验、部署检查和签名。

## Rust 的多内存模块

`wrrs` 默认只允许与所选目标匹配的主内存。每个 `--secondary-memory WIDTH ADM FLAGS SHIFT MIN MAX` 按顺序增加一块有上限的本地内存，从索引 1 开始。宽度为 32 或 64，ADM 是忽略的高位数。标志位 1 表示 MTE，位 2 表示共享，两者可同时设置。MTE 至少需要 4 位 ADM。页大小是 2 的 SHIFT 次方字节，SHIFT 取 0 或 16。MIN 和 MAX 以页计。链接后会核对各项声明、主内存导出索引和导入签名。

以下命令选择 wasm32 主内存，为索引 1 声明共享、开启 MTE 的 64 位 ADM16 内存，索引 2 为普通 mem32。两块附加内存各占 65536 字节。

```sh
wrrs --target wasm32 --no-eh --no-mte \
  --secondary-memory 64 16 3 0 65536 65536 \
  --secondary-memory 32 0 0 16 1 1 app.rs -o app.wasm
```

`--no-mte` 指定主内存的 Rust 插桩。使用 `run_guest.py` 运行上述示例时，除既有运行参数外传入 `--memory64 --adm --mte --custom-page-sizes --shared-secondary`，允许解析附加内存所需的指令。只有使用 WASI 工作线程才需要 `--threads` 和对应导入授权。共享声明本身不会把内存交给其他模块。

平台库可使用 `wros_robot::RobotClient::new(index, capability)` 以及 `encode_wire_at`、`decode_wire_at`、`feedback_submit_at` 等方法。请求、响应和长度槽的地址均为原始 `u64`。普通 Rust 切片仍属于主内存。以下函数要求调用者独占索引 1 中的工作区并保证标签匹配，编码选择值由相应平台决定。

```rust
unsafe fn encode(selector: u64, request: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
    use uwrosv2::secondary::{read, write};
    let client = wros_robot::RobotClient::new(1, 0);
    if request.len() > 4096 || dst.len() > 4096 { return Err(22); }
    let mut length = [0; 8];
    unsafe {
        let status = write(1, 256, request);
        if status != 0 { return Err(status); }
        let status = client.encode_wire_at(selector, 256, request.len() as u64,
                                            4352, dst.len() as u64, 8448);
        if status != 0 { return Err(status); }
        let status = read(1, 8448, &mut length);
        if status != 0 { return Err(status); }
        let n = u64::from_le_bytes(length);
        if n > dst.len() as u64 { return Err(22); }
        let status = read(1, 4352, &mut dst[..n as usize]);
        if status != 0 { return Err(status); }
        Ok(n as usize)
    }
}
```

`secondary::read` 和 `secondary::write` 只接受显式声明的附加内存。无效索引、地址截断和越界返回 22。开启同步标签检查时，错误标签触发陷阱。共享读写使用逐字节宽松原子操作，整个记录的所有权与发布顺序仍由调用者同步。

## Robot State 客户端

下面的声明适用于 SDK 的 C/C++ 编译器。示例使用第一个次级内存，启用 ADM16 和 WasmMTE，实参必须带有匹配的分配标签。构建设置见[线性内存](cfamily-linear-memories.md)。

```c
#include <robot_state/guest.h>
__builtin_wasm_memory_define(1, 64, 16, 1, 1, 2, "");
WROS_STATE_DEFINE_MEMORY(sensor, wasm64_adm16, 1, 16)

static wros_state_session session;
static int configure(sensor_pointer base) {
    wros_state_memory region;
    int rc = sensor_bind(&region, base, 32768);
    if (rc) return rc;
    return wros_state_bind_memory(&session, &region);
}
```

为该区域保留独占的 32768 字节，起始偏移大于 0。会话在绑定时复制描述符，连接期间拒绝重新绑定。连接、读取、断开全程用同一块区域。时钟另设 `clock.memory = wros_state_workspace(&session)`，它引用会话内的描述符。编解码可调用 `wros_state_encode_in` 和 `wros_state_decode_in`。已有目标内存偏移时，直接用 `wros_state_record` 和 `wros_state_wire_encode_at` 等函数，避免 SDK 中转。

- 普通页用 16，1 字节页用 0，须与内存声明的 page shift 一致。宏按指针类型查询实际页数。VM 在每次实际访问时重新检查完整范围。工作区至少要容纳 8 字节长度槽、请求和输出容量。
- 私有工作区使用 `WROS_STATE_DEFINE_MEMORY`。当两个地址都属于普通私有内存，主内存未重定位，且新版编译器支持多内存和批量内存操作时，对不少于 512 字节且任一地址未按 8 字节对齐的传输使用带类型的 `memory.copy`。512 仅用于选择实现，其他长度同样有效。对于关闭优化的 VM，可先对比两条路径。在包含头文件前定义 `WROS_STATE_NO_BULK_COPY` 仅切换本 SDK 的私有工作区复制方式，应用其他部分仍可使用批量内存指令。其余路径保留原有逐字复制。SDK Clang 按所选内存的地址类型做非对齐 8 字节传输，剩余 0 到 7 字节逐字节传输。无需对长度取整或预留尾部空间。启用 MTE 时，跨越两个标签粒度的访问要求两个粒度的标签都匹配。使用多线程 QEMU TCG 反复复制时，如果布局允许，建议让本地缓冲区和私有工作区都按 8 字节对齐。保持原始报文长度。对齐是可选优化，仍须执行标签和边界检查。
- 对共享区域使用 `WROS_STATE_DEFINE_SHARED_MEMORY` 和 `-matomics`。字节复制使用宽松原子操作。每个并发请求独占工作区，发布整帧时用额外的同步机制。
- wasm32、wasm64 和 wasm64_adm16 描述的是所选内存的地址解释。后两者都传 64 位地址。普通 memory64 不忽略高位，ADM16 只用低 48 位寻址，开启 MTE 时还会按策略验证标签。保留完整原始位型，避免经主内存的 `uintptr_t` 截断。普通 wasm64 的低地址可以在范围和标签都匹配的情况下使用。二者的内存声明、链接条件和带标签指针不能任意互换。
- 修改了头文件中的会话和时钟结构体。使用方须统一头文件后重新编译。Wasm 导入签名和部署清单保持兼容。
