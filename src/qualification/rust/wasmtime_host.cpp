// Same WASIp1 reference ABI and native/Pulley engine selection as the C suite.
#include <atomic>
#include <mutex>
#include <thread>

#define main c_family_reference_main
#include "../cfamily/execution_performance/native-wasmtime-host.cpp"
#undef main
#undef wasm_engine_new_with_config

struct RustReference {
    wasm_engine_t *engine;
    wasmtime_module_t *module;
    wasmtime_extern_t *owner;
    bool allow_spawn;
    std::mutex mutex;
    std::vector<std::thread> workers;
    uint32_t spawns = 0;

    void invoke(Host host, int32_t tid = 0, int32_t argument = 0);

    static wasm_trap_t *spawn(void *env, wasmtime_caller_t *,
                              const wasmtime_val_t *params, size_t, wasmtime_val_t *results, size_t) {
        auto &[reference, host] = *static_cast<std::pair<RustReference &, Host &> *>(env);
        std::lock_guard lock(reference.mutex);
        results[0].kind = WASMTIME_I32;
        results[0].of.i32 = -1;
        if (reference.spawns == 4) return nullptr;
        int32_t tid = int32_t(++reference.spawns);
        try {
            reference.workers.emplace_back([&reference, host, tid, argument = params[0].of.i32] {
                try {
                    reference.invoke(host, tid, argument);
                } catch (const std::exception &error) {
                    std::fprintf(host.report, "worker trap %d %s\n", tid, error.what());
                    std::fflush(host.report);
                    std::_Exit(1);
                }
            });
            results[0].of.i32 = tid;
        } catch (const std::system_error &) {
            --reference.spawns;
        }
        return nullptr;
    }

    void join_workers() {
        for (;;) {
            std::thread worker;
            {
                std::lock_guard lock(mutex);
                if (workers.empty()) return;
                worker = std::move(workers.back());
                workers.pop_back();
            }
            worker.join();
        }
    }
};

void RustReference::invoke(Host host, int32_t tid, int32_t argument) {
    auto *store = wasmtime_store_new(engine, nullptr, nullptr);
    auto *context = wasmtime_store_context(store);
    wasm_importtype_vec_t requirements;
    wasmtime_module_imports(module, &requirements);
    std::vector<wasmtime_extern_t> imports(requirements.size);
    std::vector<Binding> bindings;
    bindings.reserve(requirements.size);
    std::set<std::string> used;
    std::pair<RustReference &, Host &> thread_binding{*this, host};
    bool bound_owner = false, bound_spawn = false;
    for (size_t i = 0; i < requirements.size; ++i) {
        const auto *item = requirements.data[i];
        const auto module_name = name_of(wasm_importtype_module(item));
        const auto name = name_of(wasm_importtype_name(item));
        const auto *type = wasm_importtype_type(item);
        auto &result = imports[i];
        if (module_name == "env" && name == "memory" && owner && !bound_owner) {
            memory_type(wasm_externtype_as_memorytype_const(type), host.width, true);
            result = *owner;
            bound_owner = true;
        } else if (module_name == "wasi" && name == "thread-spawn" && allow_spawn && owner && !bound_spawn) {
            const auto *func_type = wasm_externtype_as_functype_const(type);
            const Function signature{"thread-spawn", Operation::denied, "i"};
            check_signature(func_type, signature, host.width);
            result.kind = WASMTIME_EXTERN_FUNC;
            wasmtime_func_new(context, func_type, spawn, &thread_binding, nullptr, &result.of.func);
            bound_spawn = true;
        } else if (module_name == "wasi_snapshot_preview1") {
            const auto mode = host.interfaces.find(name);
            if (mode == host.interfaces.end() || !used.insert(name).second)
                throw std::runtime_error("missing or ambiguous interface policy for " + name);
            const auto &function = function_for(name, host.width);
            if (function.operation == Operation::denied && mode->second)
                throw std::runtime_error("only the denied profile is implemented for " + name);
            const auto *func_type = wasm_externtype_as_functype_const(type);
            check_signature(func_type, function, host.width);
            auto &binding = bindings.emplace_back(Binding{host, function, mode->second});
            result.kind = WASMTIME_EXTERN_FUNC;
            wasmtime_func_new(context, func_type, callback, &binding, nullptr, &result.of.func);
        } else {
            throw std::runtime_error("unexpected import " + module_name + "." + name);
        }
    }
    wasm_importtype_vec_delete(&requirements);
    if (bound_owner != (owner != nullptr) || bound_spawn != allow_spawn || used.size() != host.interfaces.size())
        throw std::runtime_error("guest imports differ from the supplied memory and policy");
    wasm_trap_t *trap = nullptr;
    wasmtime_instance_t instance;
    auto *error = wasmtime_instance_new(context, module, imports.data(), imports.size(), &instance, &trap);
    check(error, trap);
    wasmtime_extern_t entry;
    string_view name = tid ? "wasi_thread_start" : "_start";
    if (!wasmtime_instance_export_get(context, &instance, name.data(), name.size(), &entry) ||
        entry.kind != WASMTIME_EXTERN_FUNC)
        throw std::runtime_error("missing " + std::string(name));
    wasmtime_val_t args[2]{};
    args[0].kind = args[1].kind = WASMTIME_I32;
    args[0].of.i32 = tid;
    args[1].of.i32 = argument;
    std::fprintf(host.report, "invoke %.*s\n", int(name.size()), name.data());
    error = wasmtime_func_call(context, &entry.of.func, args, tid ? 2 : 0, nullptr, 0, &trap);
    if (!tid) join_workers();
    if (!tid && host.exited && (error || trap)) {
        if (error) wasmtime_error_delete(error);
        if (trap) wasm_trap_delete(trap);
        std::fprintf(host.report, "end proc_exit %u\n", host.exit_code);
    } else {
        check(error, trap);
        if (!tid) std::fputs("end returned 0\n", host.report);
    }
    wasmtime_extern_delete(&entry);
    wasmtime_store_delete(store);
}

int main(int argc, char **argv) {
    if (argc < 6) return 2;
    auto *report = std::fopen(argv[5], "wx");
    if (!report) return 2;
    std::setvbuf(report, nullptr, _IOLBF, 0);
    try {
        const string_view bits = argv[1], eh = argv[2], owner_path = argv[4];
        if ((bits != "32" && bits != "64") || (eh != "eh" && eh != "noeh"))
            throw std::runtime_error("invalid profile");
        Host host{bits == "64" ? 8u : 4u, report, {}, {}, {}};
        std::map<string_view, bool> features;
        for (int i = 6; i < argc; ++i) {
            string_view option(argv[i]);
            auto pos = option.find('=');
            if (pos == option.npos) throw std::runtime_error("invalid policy option");
            const auto key = option.substr(0, pos), value = option.substr(pos + 1);
            if (key == "grant") {
                host.grants.insert(value);
            } else if (key == "guest-argv0") {
                host.guest_argv0 = value;
            } else if (key == "simd" || key == "bulk-memory" || key == "gc" ||
                       key == "reference-types" || key == "thread-spawn") {
                if ((value != "on" && value != "off") || !features.emplace(key, value == "on").second)
                    throw std::runtime_error("invalid feature option");
            } else if ((key != "allow" && key != "deny") || !host.interfaces.emplace(value, key == "allow").second) {
                throw std::runtime_error("invalid interface option");
            }
        }
        auto enabled = [&](string_view key, bool fallback) {
            auto field = features.find(key);
            return field == features.end() ? fallback : field->second;
        };
        const bool shared = owner_path != "-";
        std::fprintf(host.report, "wasmtime-c-api " WASMTIME_VERSION "\nmemory %s\n", shared ? "env.memory" : "caller.memory");
        auto *config = wasm_config_new();
        wasmtime_config_wasm_memory64_set(config, host.width == 8);
        wasmtime_config_wasm_threads_set(config, shared);
        wasmtime_config_shared_memory_set(config, shared);
        wasmtime_config_wasm_exceptions_set(config, eh == "eh");
        wasmtime_config_wasm_simd_set(config, enabled("simd", true));
        wasmtime_config_wasm_relaxed_simd_set(config, enabled("simd", true));
        const bool ref_types = enabled("reference-types", true);
        // Wasmtime requires the bulk-memory grammar for threads and reference
        // types. The guest audit independently verifies copy/fill lowering.
        wasmtime_config_wasm_bulk_memory_set(config, enabled("bulk-memory", true) || shared || ref_types);
        wasmtime_config_wasm_reference_types_set(config, ref_types);
        wasmtime_config_wasm_function_references_set(config, ref_types);
        wasmtime_config_wasm_gc_set(config, enabled("gc", true));
        wasmtime_config_parallel_compilation_set(config, false);
        auto *engine = execution_engine(config);
        if (!engine) throw std::runtime_error("Wasmtime engine configuration rejected");
        auto *module = compile(engine, argv[3]);
        wasmtime_extern_t memory{};
        if (shared) {
            auto *store = wasmtime_store_new(engine, nullptr, nullptr);
            auto *context = wasmtime_store_context(store);
            auto *owner = compile(engine, argv[4]);
            wasm_trap_t *trap = nullptr;
            wasmtime_instance_t instance;
            auto *error = wasmtime_instance_new(context, owner, nullptr, 0, &instance, &trap);
            check(error, trap);
            if (!wasmtime_instance_export_get(context, &instance, "memory", 6, &memory) ||
                memory.kind != WASMTIME_EXTERN_SHAREDMEMORY)
                throw std::runtime_error("incompatible memory owner");
            host.shared = memory.of.sharedmemory;
            wasmtime_module_delete(owner);
            wasmtime_store_delete(store);
        }
        RustReference reference{engine, module, shared ? &memory : nullptr, enabled("thread-spawn", false)};
        reference.invoke(host);
        if (shared) wasmtime_extern_delete(&memory);
        wasmtime_module_delete(module);
        wasm_engine_delete(engine);
    } catch (const std::exception &error) {
        std::fprintf(report, "error %s\n", error.what());
        std::fclose(report);
        return 1;
    }
    return std::fclose(report) == 0 ? 0 : 1;
}
