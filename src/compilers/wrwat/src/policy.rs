//! Authorize the validated module’s native imports and its selected guest bindings.
use super::{Result, peers::Bindings};
use super::cli::Options;
use serde_json::Value;
use std::collections::{BTreeMap, BTreeSet};
use wasmparser::{FuncType, Import, TypeRef, ValType, types::Types};

const WASIP1: &str = "wasi_snapshot_preview1";

// Match the restricted Preview 1 surface in the SDK C frontend (policy/frontend.py::audit).
// UWVM exposes separate wasm64 fields, even for functions whose parameters have fixed widths.
fn wasip1_signature(field: &str, options: &Options) -> Result<FuncType> {
    use ValType::{I32, I64};
    let wide_name = field.strip_suffix("_wasm64");
    if wide_name.is_some() != (options.address_bits() == 64) {
        return Err(format!("WASIp1 field {field} does not match the {} import ABI", options.target()).into());
    }
    let name = wide_name.unwrap_or(field);
    let ptr = if wide_name.is_some() { I64 } else { I32 };
    let params: &[ValType] = match name {
        "args_get" | "args_sizes_get" | "environ_get" | "environ_sizes_get" => &[ptr, ptr],
        "clock_res_get" | "fd_fdstat_get" | "fd_prestat_get" => &[I32, ptr],
        "clock_time_get" => &[I32, I64, ptr],
        "proc_exit" | "fd_close" => &[I32],
        "fd_fdstat_set_flags" => &[I32, I32],
        "fd_prestat_dir_name" => &[I32, ptr, ptr],
        "fd_read" | "fd_write" => &[I32, ptr, ptr, ptr],
        "fd_seek" => &[I32, I64, I32, ptr],
        "fd_pread" => &[I32, ptr, ptr, I64, ptr],
        "path_open" => &[I32, I32, ptr, ptr, I32, I64, I64, I32, ptr],
        "poll_oneoff" => &[ptr, ptr, ptr, ptr],
        "sched_yield" if options.threads => &[],
        "sched_yield" => return Err(format!("{field} requires --threads").into()),
        _ => return Err(format!("unsupported WASIp1 field {field}").into()),
    };
    let results = (name != "proc_exit").then_some(I32);
    Ok(FuncType::new(params.iter().copied(), results))
}

pub(crate) fn check_interface(name: &str) -> Result<()> {
    // Match WIT package:interface/name with an optional version or path suffix.
    fn word(s: &str) -> bool {
        s.starts_with(|c: char| c.is_ascii_lowercase()) &&
            s.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == b'-')
    }
    let wit_name = name.strip_prefix("[export]").unwrap_or(name);
    let wit = wit_name.split_once(':').is_some_and(|(namespace, rest)| {
        rest.split_once('/').is_some_and(|(package, rest)| {
            word(namespace) && word(package) && word(rest.split(['@', '#', '/']).next().unwrap_or(""))
        })
    });
    if wit || matches!(name, "wasip2" | "wasip3" | "wasi_snapshot_preview2" | "wasi_snapshot_preview3")
        || ["wasi:", "cm32p2", "cm32p3", "cabi_", "canonical_abi", "[resource-new]", "[resource-drop]",
            "[resource-rep]", "[async-lower]", "[async-lift]"].iter().any(|prefix| name.starts_with(prefix)) {
        return Err(format!("WASI P2/P3 and Component Model interfaces are prohibited: {name}").into());
    }
    Ok(())
}

pub(crate) struct ImportPolicy<'a> {
    options: &'a Options,
    module: &'a str,
    authorized: BTreeMap<&'a str, &'a Value>,
    seen: BTreeSet<String>,
    remaining_wasip1: BTreeMap<&'a str, FuncType>,
    memory_index: u32,
    pub shared: bool,
    pub spawn: bool,
}

impl<'a> ImportPolicy<'a> {
    pub fn new(options: &'a Options, catalogue: &'a Value) -> Result<Self> {
        let module = catalogue["module"].as_str().ok_or("invalid ROSv2 module name")?;
        let mut authorized = BTreeMap::new();
        for row in catalogue["operations"].as_array().ok_or("invalid ROSv2 operation catalogue")? {
            let name = row["name"].as_str().ok_or("invalid ROSv2 operation name")?;
            if options.operations.contains(name) && authorized.insert(name, &row["wasm_signature"]).is_some() {
                return Err("duplicate ROSv2 catalogue operation".into());
            }
        }
        if options.operations.len() != authorized.len() {
            return Err("select distinct operations from the installed ROSv2 catalogue".into());
        }
        let mut remaining_wasip1 = BTreeMap::new();
        for field in &options.wasip1_imports {
            remaining_wasip1.insert(field.as_str(), wasip1_signature(field, options)?);
        }
        Ok(Self { options, module, authorized, seen: BTreeSet::new(), remaining_wasip1,
                  memory_index: 0, shared: false, spawn: false })
    }

    pub fn import(&mut self, import: Import<'_>, types: &Types, peers: &mut Bindings) -> Result<()> {
        let Import { module, name, ty } = import;
        if module == WASIP1 || module == "wasi" {
            if let TypeRef::Func(index) = ty {
                let id = types.as_ref().core_type_at_in_module(index);
                let function = types[id].unwrap_func();
                if module == WASIP1 && self.remaining_wasip1.remove(name).as_ref() == Some(function) {
                    return Ok(());
                }
                // UWVM's wasi.thread-spawn takes and returns i32 on both memory widths.
                if module == "wasi" && name == "thread-spawn" && self.options.threads && !self.spawn
                    && function.params() == [ValType::I32] && function.results() == [ValType::I32] {
                    self.spawn = true;
                    return Ok(());
                }
            }
            return Err(format!("unauthorized import or signature {module}.{name}").into());
        }
        if let TypeRef::Memory(memory) = ty {
            let from_peer = peers.memory(self.memory_index, module, name, memory)?;
            self.memory_index += 1;
            if self.options.threads &&
                self.options.shared.as_ref().is_some_and(|pair| pair[0] == module && pair[1] == name) {
                if self.shared { return Err("expected exactly one declared shared memory import".into()); }
                if !memory.shared || memory.maximum.is_none() || memory.memory64 != (self.options.address_bits() == 64) || memory.page_size_log2.is_some() {
                    return Err("selected owner must be a bounded shared memory of the configured address width".into());
                }
                self.shared = true;
                return Ok(());
            }
            if from_peer { return Ok(()); }
        }
        if let TypeRef::Func(index) = ty {
            // validate_all succeeded, so this index denotes a core function type.
            let id = types.as_ref().core_type_at_in_module(index);
            if peers.function(module, name, id)? { return Ok(()); }
            let function = types[id].unwrap_func();
            if module == self.module && self.authorized.get(name).is_some_and(|s| signature_matches(function, s))
                && self.seen.insert(name.to_owned()) {
                return Ok(());
            }
        }
        Err(format!("unauthorized import or signature {module}.{name}").into())
    }

    pub fn finish(&self) -> Result<()> {
        if let Some((name, _)) = self.remaining_wasip1.first_key_value() {
            return Err(format!("selected WASIp1 import {WASIP1}.{name} is absent from the module").into());
        }
        if self.seen != self.options.operations { return Err("the module must import each selected ROSv2 operation exactly once".into()); }
        if self.options.shared.is_some() && !self.shared { return Err("expected exactly one declared shared memory import".into()); }
        if self.spawn && !self.shared { return Err("thread-spawn requires an explicitly selected shared memory owner".into()); }
        Ok(())
    }
}

fn signature_matches(function: &FuncType, signature: &Value) -> bool {
    fn list_matches(types: &[ValType], names: &Value) -> bool {
        names.as_array().is_some_and(|names| names.len() == types.len() &&
            names.iter().zip(types).all(|(name, ty)| name.as_str().is_some_and(|s| s == ty.to_string())))
    }
    list_matches(function.params(), &signature["parameters"]) && list_matches(function.results(), &signature["results"])
}
