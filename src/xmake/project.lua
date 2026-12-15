local function value(target, key)
    return target:values("wros." .. key)
end

local function boolean(target, key, default)
    local item = value(target, key)
    if item == nil then return default end
    assert(item == "true" or item == "false", key .. " expects a boolean")
    return item == "true"
end

function configure(target, sdk)
    local json = import("core.base.json")
    local selected = json.loadfile(path.join(sdk, "selection.json"))
    local lang = value(target, "language")
    if lang == "c++" then lang = "cpp" end
    if lang == "rs" then lang = "rust" end
    if lang == "wrwat" then lang = "wat" end
    if lang == "assemblyscript" then lang = "as" end
    if lang == "javascript" then lang = "js" end
    if lang == "ts" then lang = "typescript" end
    if lang == "common-lisp" or lang == "ecl" then lang = "cl" end
    if lang == "python" then lang = "py" end
    if lang == "mruby" or lang == "rb" then lang = "ruby" end
    if lang == "cs" then lang = "csharp" end
    if lang == "fs" then lang = "fsharp" end
    if lang == "vb" then lang = "visual-basic" end
    local cfamily = lang == "c" or lang == "cpp" or lang == "objc" or lang == "objcpp"
    local interpreter = lang == "cl" or lang == "perl" or lang == "r" or lang == "py" or lang == "lua" or lang == "tcl" or lang == "ruby" or lang == "php" or lang == "js" or lang == "typescript"
    local ecmascript = lang == "js" or lang == "typescript"
    local jvm = lang == "java" or lang == "kotlin"
    local dotnet = lang == "csharp" or lang == "fsharp" or lang == "visual-basic"
    local go_backend = lang == "go" or lang == "tinygo"
    local native_frontend = lang == "nim" or lang == "fortran" or lang == "moonbit" or lang == "pascal" or lang == "d" or lang == "ada" or lang == "swift" or lang == "odin" or lang == "zig"
    local bare = boolean(target, "freestanding", false)
    local betterc = boolean(target, "betterc", false)
    assert(not value(target, "betterc") or lang == "d", "betterc selects a D entry without druntime")
    local zig_modules = table.wrap(value(target, "zig_modules"))
    local swift_package = value(target, "swift_package")
    assert(not swift_package or lang == "swift", "set_wros_swift_package requires Swift")
    local supports_bare = lang == "zig" or lang == "odin" or betterc
    assert(not bare or supports_bare, "freestanding requires Zig, Odin or D BetterC")
    assert(#zig_modules == 0 or lang == "zig", "add_wros_zig_module requires Zig")
    assert(selected.language == (go_backend and "go" or lang), "requested language differs from the installed selection")
    assert(not value(target, "platform") or value(target, "platform") == selected.platform, "requested platform is not installed")
    assert(not value(target, "unknown"), "unknown WROS option: " .. tostring(value(target, "unknown")))
    assert(target:kind() == "binary", "this guest rule builds executable Wasm modules")
    local core = value(target, "core") or "3.0"
    assert(core == "3.0" or core == "mvp", "core must be 3.0 or mvp")
    local abi = value(target, "abi") or target:arch()
    local width, ignored = abi:match("^wasm(%d+)_adm(%d+)$")
    local rust_native = lang == "rust" and selected.mode ~= "bindings"
    if width then
        assert((cfamily or lang == "as" or lang == "wat" or lang == "go" or betterc or (supports_bare and bare) or ((rust_native or lang == "tinygo" or native_frontend or jvm or dotnet or interpreter) and abi == "wasm64_adm16"))
               and (width == "32" or width == "64")
               and tostring(tonumber(ignored)) == ignored and tonumber(ignored) < tonumber(width),
               "invalid WasmADM pointer ABI")
    else
        assert(abi == "wasm32" or abi == "wasm64", "invalid guest pointer ABI")
    end
    local memory64 = boolean(target, "memory64", core == "3.0")
    local rust_bindings = lang == "rust" and selected.mode == "bindings"
    local eh = boolean(target, "eh", core == "3.0" and not rust_bindings)
    local adm_bits = tonumber(ignored) or 0
    local per_memory_mte = cfamily or lang == "as" or rust_native or go_backend or native_frontend or jvm or dotnet or interpreter
    local mte = boolean(target, "mte", not rust_bindings and (not per_memory_mte or adm_bits >= 4))
    assert(not per_memory_mte or not mte or adm_bits >= 4, "MTE requires at least four ADM bits")
    local runtime_memtag = value(target, "runtime_memtag")
    assert(not runtime_memtag or runtime_memtag == "no" or runtime_memtag == "unchecked" or runtime_memtag == "checked",
           "runtime_memtag must be no, unchecked or checked")
    assert(not value(target, "reactor") or lang == "rust", "reactor selects a Rust no_std entry")
    local reactor = rust_native and boolean(target, "reactor", false)
    local threaded_platform = target:plat() == "wasm-wasip1-threads"
    local threads = boolean(target, "threads", threaded_platform)
    assert(not threaded_platform or threads, "the threaded Xmake platform requires threads")
    assert(core ~= "mvp" or not (memory64 or eh or threads), "MVP requires memory64, EH and threads disabled")
    if rust_bindings then
        assert(abi == "wasm32" and core == "3.0" and not (eh or mte or threads),
               "upstream Rust bindings support wasm32, Core 3, panic=abort, no MTE and no threads")
    end
    assert(not value(target, "herbceptions") or lang == "cpp", "herbceptions applies to C++")
    local max_memory_pages = value(target, "max_memory_pages")
    assert(not max_memory_pages or ((cfamily or lang == "fortran" or lang == "d" or supports_bare) and max_memory_pages:match("^[1-9]%d*$")),
           "max_memory_pages requires a frontend with native Wasm memory limits and a positive page count")
    local sjlj = value(target, "sjlj")
    if sjlj then
        assert(cfamily, "sjlj applies to C-family languages")
        sjlj = boolean(target, "sjlj", false)
        assert(not sjlj or eh, "native setjmp/longjmp requires EH")
    end
    assert(not value(target, "std") or cfamily, "std applies to C-family languages")
    assert(not value(target, "as_driver") or lang == "as", "as_driver selects AssemblyScript bounded staging")
    assert(not value(target, "entry") or ecmascript or interpreter or lang == "zig" or lang == "ada",
           "this language does not select an entry source")
    if jvm then
        assert(value(target, "main_class"), "set_wros_main_class requires the JVM binary name of the entry")
        assert(core == "3.0" and not threads, "the TeaVM C runtime requires a serial Core 3.0 profile")
    else
        assert(not value(target, "main_class"), "set_wros_main_class applies to Java and Kotlin")
    end
    local operations = table.wrap(value(target, "operations"))
    local classpaths = table.wrap(value(target, "classpaths"))
    assert(#classpaths == 0 or jvm, "add_wros_classpaths selects JARs or class directories for Java and Kotlin")
    local references = table.wrap(value(target, "references"))
    assert(#references == 0 or dotnet, "add_wros_references selects managed assemblies for a .NET guest")
    assert(not dotnet or (core == "3.0" and eh and not threads), "the published Mono runtime requires single-threaded Core 3.0 with EH")
    assert(#operations == 0 or lang == "wat" or lang == "as" or ecmascript or lang == "py",
           "add_wros_operations selects imports for WAT, AssemblyScript, JavaScript, TypeScript and Python")
    local wasip1_imports = table.wrap(value(target, "wasip1_imports"))
    assert(#wasip1_imports == 0 or lang == "wat", "add_wros_wasip1_imports applies to WAT")
    local exports = table.wrap(value(target, "exports"))
    assert(#exports == 0 or cfamily, "C-family frontends accept additional link exports")
    local libraries = table.wrap(target:get("links"))
    assert(#libraries == 0 or cfamily, "add_links selects bundled C-family sysroot libraries")
    local queries = table.wrap(value(target, "queries"))
    if lang == "perl" and #queries == 0 then queries = {"perl-runtime"} end
    if lang == "r" or lang == "cl" then
        assert(core == "3.0" and eh, lang .. " requires native Wasm EH and Core 3.0")
        assert(lang ~= "cl" or not threads, "the ECL interpreter uses a single thread")
        if #queries == 0 then queries = {lang .. "-runtime"} end
        -- Both interpreters package sources and arbitrary named data files.
        for _, file in ipairs(target:sourcefiles()) do
            target:fileconfig_add(file, {rules = {"uwrosv2.source", override = true}})
        end
    end
    for _, query in ipairs(queries) do
        assert(query == "abi" or query == "platform-extension" or query == "realtime-clock" or query == "monotonic-clock" or (query == "python-runtime" and lang == "py")
               or (query == "java-runtime" and jvm) or ((query == "lua-runtime" or query == "lua-stdin") and lang == "lua")
               or ((query == "tcl-runtime" or query == "tcl-stdin") and lang == "tcl")
               or ((query == "ruby-runtime" or query == "ruby-stdin") and lang == "ruby")
               or ((query == "perl-runtime" or query == "perl-stdin") and lang == "perl")
               or ((query == "php-runtime" or query == "php-stdin") and lang == "php")
               or (query == "r-runtime" and lang == "r") or (query == "cl-runtime" and lang == "cl")
               or (query == "js-runtime" and ecmascript)
               or (query == "dotnet-runtime" and dotnet)
               or (query == "rust-runtime" and rust_native) or (native_frontend and query == lang .. "-runtime")
               or (query == "go-runtime" and (lang == "go" or lang == "tinygo")), "unknown local test query: " .. tostring(query))
    end
    for _, setting in ipairs({"syslinks", "linkdirs", "cxflags", "cflags", "cxxflags", "ldflags",
                               "shflags", "frameworks", "packages"}) do
        local items = table.wrap(target:get(setting))
        local rust_internal = lang == "rust" and setting == "ldflags" and #items == 1 and items[1] == "--crate-type=bin"
        assert(#items == 0 or rust_internal, "unsupported guest target setting: " .. setting)
    end
    local output = target:get("filename") or target:name() .. ".wasm"
    assert(path.extension(output) == ".wasm", "guest filename must end in .wasm")
    target:set("filename", output)
    target:data_set("wros.request", {sdk = sdk, lang = lang, platform = selected.platform, abi = abi,
        core = core, memory64 = memory64, max_memory_pages = max_memory_pages, threads = threads, eh = eh, sjlj = sjlj, mte = mte, exports = exports, libraries = libraries,
        main_class = value(target, "main_class"), entry = value(target, "entry"), as_driver = boolean(target, "as_driver", false), classpaths = classpaths, references = references,
        operations = operations, wasip1_imports = wasip1_imports, queries = queries, runtime_memtag = runtime_memtag,
        freestanding = bare, betterc = betterc, zig_modules = zig_modules, swift_package = swift_package, reactor = reactor, std = value(target, "std"), herbceptions = boolean(target, "herbceptions", true)})
end

function build(target)
    local req = assert(target:data("wros.request"))
    local output = path.absolute(target:targetfile())
    os.mkdir(path.directory(output))
    local files = target:sourcefiles()
    assert(#files > 0 and #target:orderdeps() == 0, "declare source files directly for this Wasm application")
    local args = {"-I", "-B", path.join(req.sdk, "tools/xmake/build_guest.py"), "--sdk", req.sdk,
        "--language", req.lang, "--platform", req.platform, "--abi", req.abi, "--core", req.core, "-o", output,
        req.mte and "--mte" or "--no-mte", req.eh and "--eh" or "--no-eh",
        req.memory64 and "--memory64" or "--no-memory64", req.threads and "--threads" or "--no-threads"}
    if req.lang == "cpp" then table.insert(args, req.herbceptions and "--herbceptions" or "--no-herbceptions") end
    if req.max_memory_pages then table.join2(args, {"--max-memory-pages", req.max_memory_pages}) end
    if req.sjlj ~= nil then table.insert(args, req.sjlj and "--sjlj" or "--no-sjlj") end
    if req.as_driver then table.insert(args, "--as-driver") end
    if req.freestanding then table.insert(args, "--freestanding") end
    if req.betterc then table.insert(args, "--betterc") end
    if req.swift_package then table.join2(args, {"--swift-package", req.swift_package}) end
    for _, module in ipairs(req.zig_modules) do
        local name, filename = module:match("^([^=]+)=(.+)$")
        assert(name and filename, "expected a Zig module name and source file")
        table.join2(args, {"--zig-module", name .. "=" .. path.absolute(filename, target:scriptdir())})
    end
    if req.lang == "py" or req.lang == "lua" or req.lang == "tcl" or req.lang == "ruby" or req.lang == "php" or req.lang == "perl" or req.lang == "r" or req.lang == "cl" then table.join2(args, {"--project-root", path.absolute(target:scriptdir())}) end
    if req.entry then table.join2(args, {"--entry", path.absolute(req.entry, target:scriptdir())}) end
    if req.main_class then table.join2(args, {"--main-class", req.main_class}) end
    for _, item in ipairs(req.classpaths) do table.join2(args, {"--class-path", path.absolute(item, target:scriptdir())}) end
    for _, item in ipairs(req.references) do table.join2(args, {"--reference", path.absolute(item, target:scriptdir())}) end
    if req.std then table.join2(args, {"--std", req.std}) end
    local optimize = target:get("optimize")
    if optimize then
        local levels = {none = "0", fast = "1", faster = "2", fastest = "3", smallest = "s"}
        table.join2(args, {"-O", assert(levels[optimize], "unsupported optimization")})
    end
    for _, sym in ipairs(table.wrap(target:get("symbols"))) do
        assert(sym == "debug", "unsupported debug option")
        table.insert(args, "-g")
    end
    if req.reactor then table.insert(args, "--reactor") end
    for _, name in ipairs(req.operations) do table.join2(args, {"--operation", name}) end
    for _, name in ipairs(req.wasip1_imports) do table.join2(args, {"--wasip1-import", name}) end
    for _, name in ipairs(req.libraries) do table.join2(args, {"--link-library", name}) end
    for _, name in ipairs(req.exports) do table.join2(args, {"--export", name}) end
    for _, dir in ipairs(table.wrap(target:get("includedirs"))) do table.join2(args, {"-I", path.absolute(dir)}) end
    for _, def in ipairs(table.wrap(target:get("defines"))) do table.join2(args, {"-D", def}) end
    table.insert(args, "--")
    for _, file in ipairs(files) do table.insert(args, path.absolute(file)) end
    os.vrunv("python3", args)
end

function run(target, engine, istest, runargs)
    assert(engine == "int" or engine == "aot", "select int or aot for a guest execution test")
    local req = assert(target:data("wros.request"))
    local args = {"-I", "-B", path.join(req.sdk, "tools/xmake/run_guest.py"), path.absolute(target:targetfile()),
        "--engine", engine, "--core", req.core, req.mte and "--mte" or "--no-mte", req.eh and "--eh" or "--no-eh",
        req.memory64 and "--memory64" or "--no-memory64", req.threads and "--threads" or "--no-threads"}
    if req.abi:match("_adm[1-9]%d*$") then table.insert(args, "--adm") end
    if req.runtime_memtag then table.join2(args, {"--memtag-mode", req.runtime_memtag}) end
    if req.lang == "r" or req.lang == "cl" then
        for _, value in ipairs(table.wrap(runargs or target:get("runargs"))) do
            table.insert(args, "--" .. req.lang .. "-arg=" .. value)
        end
    end
    for _, query in ipairs(req.queries) do table.join2(args, {"--query", query}) end
    if istest then
        table.join2(args, {"--timeout", "600"})
        return os.execv("python3", args, {try = true}) == 0
    end
    os.execv("python3", args)
end
