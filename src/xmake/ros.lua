-- Include this file from a guest project's xmake.lua.
local sdk = path.directory(path.directory(path.absolute(os.scriptdir())))
set_defaultplat("wasm-wasip1")
set_allowedplats("wasm-wasip1", "wasm-wasip1-threads")
if os.isfile(path.join(sdk, "bin/wrwat")) or os.isfile(path.join(sdk, "bin/wras.py")) or
    os.isfile(path.join(sdk, "bin/wrzig")) or os.isfile(path.join(sdk, "bin/wrodin.py")) or os.isfile(path.join(sdk, "bin/wrd.py")) then
    -- These backends support linear memory layouts outside the hosted sysroots.
    local archs = {"wasm32", "wasm64"}
    for _, width in ipairs({32, 64}) do
        for ignored = 0, width - 1 do
            table.insert(archs, "wasm" .. width .. "_adm" .. ignored)
        end
    end
    set_defaultarchs("wasm64_adm16")
    set_allowedarchs(archs)
elseif os.isfile(path.join(sdk, "bin/wrgo")) or os.isfile(path.join(sdk, "bin/wrrs")) or
    os.isfile(path.join(sdk, "bin/wrcl.py")) or os.isfile(path.join(sdk, "bin/wrnim.py")) or
    os.isfile(path.join(sdk, "bin/wrf.py")) or
    os.isfile(path.join(sdk, "bin/wrmoonbit.py")) or
    os.isfile(path.join(sdk, "bin/wrpascaliso.py")) or
    os.isfile(path.join(sdk, "bin/wrd.py")) or
    os.isfile(path.join(sdk, "bin/wrada.py")) or os.isfile(path.join(sdk, "bin/wrswift.py")) or os.isfile(path.join(sdk, "bin/wrjava")) or
    os.isfile(path.join(sdk, "bin/wrkt.py")) or os.isfile(path.join(sdk, "bin/wrperl.py")) or os.isfile(path.join(sdk, "bin/wrlua.py")) or os.isfile(path.join(sdk, "bin/wrtcl.py")) or
    os.isfile(path.join(sdk, "bin/wrts.py")) or os.isfile(path.join(sdk, "bin/wrjs.py")) or os.isfile(path.join(sdk, "bin/wrr.py")) or os.isfile(path.join(sdk, "bin/wrphp.py")) or os.isfile(path.join(sdk, "bin/wrruby.py")) or os.isfile(path.join(sdk, "bin/wrpy.py")) or
    os.isfile(path.join(sdk, "bin/wrcs.py")) or os.isfile(path.join(sdk, "bin/wrfs.py")) or os.isfile(path.join(sdk, "bin/wrvb.py")) or
    os.isfile(path.join(sdk, "share/toolchains/portable/distribution.json")) then
    -- The public C-family selection owns this catalog. Script backends keep theirs under libexec.
    set_defaultarchs("wasm64_adm16")
    set_allowedarchs("wasm32", "wasm64", "wasm64_adm16")
else
    set_defaultarchs("wasm32")
    set_allowedarchs("wasm32", "wasm64")
end

if os.isfile(path.join(sdk, "bin/wrrs")) then
    -- File extension discovery also loads the language rule on Debian Xmake.
    -- WROS compiles Rust guests through its own rule and toolchain.
    rule("rust")
        set_extensions(".rs")
    rule_end()
end

if os.isfile(path.join(sdk, "bin/wrd.py")) then
    -- D guests use the SDK driver and do not need a system D compiler.
    rule("dlang")
        set_extensions(".d")
    rule_end()
end

if os.isfile(path.join(sdk, "bin/wrzig")) then
    rule("zig")
        set_extensions(".zig")
    rule_end()
end

toolchain("uwrosv2.guest")
    set_kind("standalone")
    on_check(function () return true end)
toolchain_end()

rule("uwrosv2.source")
    set_extensions(".c", ".cc", ".cpp", ".cxx", ".C", ".m", ".mm", ".rs", ".wat", ".ts", ".js", ".mjs", ".mod", ".py", ".java", ".kt",
                   ".nim", ".f", ".for", ".ftn", ".f90", ".f95", ".f03", ".f08", ".f18", ".p", ".pas", ".d", ".ads", ".adb", ".swift", ".odin", ".zig", ".lua", ".tcl", ".tm", ".rb", ".php", ".pl", ".pm", ".r", ".lisp", ".lsp", ".cl", ".cs", ".fsi", ".fs", ".vb")
rule_end()

rule("uwrosv2.application")
    on_load(function (target)
        import("project", {rootdir = path.join(sdk, "tools/xmake"), anonymous = true}).configure(target, sdk)
    end)
    on_build(function (target)
        import("project", {rootdir = path.join(sdk, "tools/xmake"), anonymous = true}).build(target)
    end)
    on_run(function (target)
        import("core.base.option")
        local args = option.get("arguments") or target:get("runargs")
        local lang = target:data("wros.request").lang
        assert(not args or lang == "r" or lang == "cl", "guest arguments require a deployment")
        import("project", {rootdir = path.join(sdk, "tools/xmake"), anonymous = true}).run(target, "int", false, args)
    end)
    on_test(function (target, opt)
        local engine = opt.name:match("/([^/]+)$") or opt.name
        return import("project", {rootdir = path.join(sdk, "tools/xmake"), anonymous = true}).run(target, engine, true)
    end)
rule_end()

function set_language(name)
    set_values("wros.language", name)
    set_toolchains("uwrosv2.guest")
    add_rules("uwrosv2.source", {override = true})
    add_rules("uwrosv2.application")
end

function set_wros_language(name)
    set_language(name)
end

function set_ros_platform(name)
    set_values("wros.platform", name)
end

function set_wros_platform(name)
    set_ros_platform(name)
end

function set_wros_abi(abi)
    set_values("wros.abi", tostring(abi))
end

function set_wros_core(core)
    set_values("wros.core", tostring(core))
end

function set_wros_memory64(enabled)
    set_values("wros.memory64", tostring(enabled))
end

function set_wros_mte(enabled)
    set_values("wros.mte", tostring(enabled))
end

function set_wros_eh(enabled)
    set_values("wros.eh", tostring(enabled))
end

function set_wros_threads(enabled)
    set_values("wros.threads", tostring(enabled))
end

function set_wros_runtime_memtag(mode)
    set_values("wros.runtime_memtag", tostring(mode))
end

function set_wros_std(std)
    set_values("wros.std", tostring(std))
end

function set_wros_herbceptions(enabled)
    set_values("wros.herbceptions", tostring(enabled))
end

function set_wros_sjlj(enabled)
    set_values("wros.sjlj", tostring(enabled))
end

function set_wros_max_memory_pages(pages)
    set_values("wros.max_memory_pages", tostring(pages))
end

function set_wros_reactor(enabled)
    set_values("wros.reactor", tostring(enabled))
end

function set_wros_as_driver(enabled)
    set_values("wros.as_driver", tostring(enabled))
end

function set_wros_freestanding(enabled)
    set_values("wros.freestanding", tostring(enabled))
end

function set_wros_betterc(enabled)
    set_values("wros.betterc", tostring(enabled))
end

function set_wros_entry(filename)
    set_values("wros.entry", filename)
end

function set_wros_main_class(name)
    set_values("wros.main_class", name)
end

function set_wros_swift_package(name)
    set_values("wros.swift_package", name)
end

function set_wros_profile(profile)
    for name, value in pairs(profile) do
        if name == "abi" or name == "core" or name == "memory64" or name == "eh" or name == "threads" or name == "betterc"
            or name == "max_memory_pages" or name == "reactor" or name == "mte" or name == "runtime_memtag" or name == "sjlj" or name == "herbceptions" or name == "std" or name == "as_driver" or name == "freestanding" then
            set_values("wros." .. name, tostring(value))
        else
            set_values("wros.unknown", name)
        end
    end
end

function add_wros_operations(...)
    add_values("wros.operations", ...)
end

function add_wros_wasip1_imports(...)
    add_values("wros.wasip1_imports", ...)
end

function add_wros_exports(...)
    add_values("wros.exports", ...)
end

function add_wros_classpaths(...)
    add_values("wros.classpaths", ...)
end

function add_wros_zig_module(name, filename)
    add_values("wros.zig_modules", name .. "=" .. filename)
end

function add_wros_references(...)
    add_values("wros.references", ...)
end

function set_wros_test_queries(...)
    set_values("wros.queries", ...)
end

function add_wros_test_queries(...)
    add_values("wros.queries", ...)
end

function add_wros_tests(...)
    for _, engine in ipairs({...}) do
        if engine == "int" or engine == "aot" then
            add_tests(engine)
        else
            set_values("wros.unknown", "test engine " .. tostring(engine))
        end
    end
end
