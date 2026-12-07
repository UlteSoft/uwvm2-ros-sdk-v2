//! Bind selected imports to locally defined exports of an application guest.
use super::{MODULE_LIMIT, Result, module, read_bounded, sha};
use serde_json::{Value, json};
use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};
use std::io::ErrorKind;
use std::path::{Path, PathBuf};
use wasmparser::{ExternalKind, MemoryType, TypeRef, Validator, WasmFeatures, types::CoreTypeId};

#[derive(Default)]
pub(crate) struct Selections {
    modules: BTreeMap<String, SelectedModule>,
    memory_indices: BTreeSet<u32>,
}

struct SelectedModule {
    file: PathBuf,
    functions: BTreeSet<String>,
    memories: BTreeMap<u32, String>,
}

impl Selections {
    fn module(&mut self, alias: String, file: PathBuf) -> Result<&mut SelectedModule> {
        // UWVM reserves app.<id> for Wasm preload libraries.
        let valid_alias = alias.strip_prefix("app.").is_some_and(|id| {
            (1..=63).contains(&id.len()) && id.as_bytes()[0].is_ascii_lowercase() &&
                id.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || matches!(c, b'_' | b'-'))
        });
        if !valid_alias { return Err("guest module name must be app.<lowercase application id>".into()); }
        let path = file.canonicalize().map_err(|error| format!("guest provider {}: {error}", file.display()))?;
        if !path.is_file() { return Err(format!("guest provider must be a regular file: {}", path.display()).into()); }
        match self.modules.entry(alias) {
            Entry::Occupied(entry) => {
                if entry.get().file != path {
                    return Err(format!("select a single provider file for {}", entry.key()).into());
                }
                Ok(entry.into_mut())
            }
            Entry::Vacant(entry) => Ok(entry.insert(SelectedModule {
                file: path, functions: BTreeSet::new(), memories: BTreeMap::new(),
            })),
        }
    }

    pub fn functions(&mut self, alias: String, file: PathBuf, names: &str) -> Result<()> {
        let module = self.module(alias, file)?;
        for name in names.split(',') {
            if name.is_empty() || !module.functions.insert(name.to_owned()) {
                return Err("select distinct, nonempty guest function names".into());
            }
        }
        Ok(())
    }

    pub fn memory(&mut self, index: u32, alias: String, field: String, file: PathBuf) -> Result<()> {
        if !self.memory_indices.insert(index) {
            return Err(format!("duplicate guest memory selection at index {index}").into());
        }
        self.module(alias, file)?.memories.insert(index, field);
        Ok(())
    }

    pub fn validation_features(&self, consumer: WasmFeatures) -> WasmFeatures {
        if self.modules.is_empty() { return consumer; }
        WasmFeatures::WASM3 | WasmFeatures::THREADS | WasmFeatures::CUSTOM_PAGE_SIZES |
            WasmFeatures::ADM_EXTENSION | WasmFeatures::MEMTAG_EXTENSION
    }

    pub fn resolve(&self, validator: &mut Validator, destinations: [&Path; 2], receipt: bool) -> Result<Bindings> {
        let mut bindings = Bindings::default();
        if self.modules.is_empty() { return Ok(bindings); }
        let mut existing_destinations = Vec::new();
        for path in destinations {
            match path.canonicalize() {
                Ok(path) => existing_destinations.push(path),
                Err(error) if error.kind() == ErrorKind::NotFound => {}
                Err(error) => return Err(error.into()),
            }
        }
        let features = *validator.features();
        for (alias, selected) in &self.modules {
            if existing_destinations.contains(&selected.file) {
                return Err(format!("output aliases the guest provider for {alias}").into());
            }
            let bytes = read_bounded(&selected.file, MODULE_LIMIT)
                .map_err(|error| format!("guest provider {alias}: {error}"))?;
            let peer = module::inspect(&bytes, validator, features, false)
                .map_err(|error| format!("guest provider {alias}: {error}"))?;
            if peer.relocatable { return Err(format!("guest provider {alias} must be a linked Wasm module").into()); }
            let digest = receipt.then(|| sha(&bytes));
            let types = peer.types.as_ref();
            let mut imported_functions = 0;
            let mut imported_memories = 0;
            for import in &peer.imports {
                match import.ty {
                    TypeRef::Func(_) | TypeRef::FuncExact(_) => imported_functions += 1,
                    TypeRef::Memory(_) => imported_memories += 1,
                    _ => {}
                }
            }
            let mut receipt_types = BTreeMap::new();
            for name in &selected.functions {
                let export = peer.exports.get(name.as_str())
                    .filter(|e| e.kind == ExternalKind::Func && e.index >= imported_functions)
                    .ok_or_else(|| format!("provider lacks locally defined function export {alias}.{name}"))?;
                let id = types.core_function_at(export.index);
                bindings.functions.entry(alias.clone()).or_default().insert(name.clone(), Function { id, used: false });
                if receipt {
                    receipt_types.entry(id).or_insert_with(Vec::new).push((name.as_str(), export.index));
                }
            }
            if !receipt_types.is_empty() {
                let functions = function_receipts(&peer, receipt_types)?;
                bindings.guest_receipts.insert(alias.clone(), json!({"sha256": digest, "functions": functions}));
            }
            for (&index, name) in &selected.memories {
                let export = peer.exports.get(name.as_str())
                    .filter(|e| e.kind == ExternalKind::Memory && e.index >= imported_memories)
                    .ok_or_else(|| format!("provider lacks locally defined memory export {alias}.{name}"))?;
                let ty = types.memory_at(export.index);
                bindings.memories.insert(index, Memory { alias: alias.clone(), name: name.clone(), ty });
                if let Some(hash) = &digest {
                    bindings.memory_receipts.insert(index, json!({
                        "index": index, "module": alias, "name": name, "sha256": hash,
                        "memory": module::memory_type(ty)
                    }));
                }
            }
        }
        Ok(bindings)
    }
}

// Use the provider's type declarations for display. Raw reference indices are
// module-local and can be read back from the pinned binary.
fn function_receipts(peer: &module::Module<'_>, mut selected: BTreeMap<CoreTypeId, Vec<(&str, u32)>>) -> Result<Value> {
    let section = peer.type_section.clone().ok_or("missing provider function types")?;
    let mut functions = serde_json::Map::new();
    let mut index = 0;
    for group in section {
        for subtype in group?.into_types() {
            let id = peer.types.as_ref().core_type_at_in_module(index);
            index += 1;
            if let Some(fields) = selected.remove(&id) {
                let signature = subtype.unwrap_func();
                let params: Vec<_> = signature.params().iter().map(ToString::to_string).collect();
                let results: Vec<_> = signature.results().iter().map(ToString::to_string).collect();
                for (name, export_index) in fields {
                    functions.insert(name.to_owned(), json!({"params": params, "results": results, "export_index": export_index}));
                }
            }
        }
        if selected.is_empty() { break; }
    }
    Ok(Value::Object(functions))
}

struct Function {
    id: CoreTypeId,
    used: bool,
}

struct Memory {
    alias: String,
    name: String,
    ty: MemoryType,
}

#[derive(Default)]
pub(crate) struct Bindings {
    functions: BTreeMap<String, BTreeMap<String, Function>>,
    memories: BTreeMap<u32, Memory>,
    guest_receipts: BTreeMap<String, Value>,
    memory_receipts: BTreeMap<u32, Value>,
}

impl Bindings {
    pub fn function(&mut self, module: &str, name: &str, id: CoreTypeId) -> Result<bool> {
        let Some(expected) = self.functions.get_mut(module).and_then(|names| names.get_mut(name)) else {
            return Ok(false);
        };
        if expected.id != id {
            return Err(format!("function import {module}.{name} differs from its provider's Wasm type").into());
        }
        expected.used = true;
        Ok(true)
    }

    pub fn memory(&mut self, index: u32, module: &str, name: &str, ty: MemoryType) -> Result<bool> {
        let Some(expected) = self.memories.remove(&index) else { return Ok(false); };
        // Explicit defaults denote the same core type as their implicit forms.
        let normalize = |ty: MemoryType| MemoryType {
            adm_bits: Some(ty.adm_bits.unwrap_or(0)), page_size_log2: Some(ty.page_size_log2()), ..ty
        };
        if expected.alias != module || expected.name != name || normalize(expected.ty) != normalize(ty) {
            return Err(format!("memory import {index} ({module}.{name}) differs from the selected provider").into());
        }
        Ok(true)
    }

    pub fn finish(&self) -> Result<()> {
        for (module, names) in &self.functions {
            if let Some((name, _)) = names.iter().find(|(_, function)| !function.used) {
                return Err(format!("selected guest function {module}.{name} is absent from the imports").into());
            }
        }
        if let Some((index, memory)) = self.memories.first_key_value() {
            return Err(format!("selected guest memory {index} ({}.{}) is absent from the imports", memory.alias, memory.name).into());
        }
        Ok(())
    }

    pub fn add_to_receipt(self, receipt: &mut Value) {
        if !self.guest_receipts.is_empty() { receipt["guest_imports"] = json!(self.guest_receipts); }
        if !self.memory_receipts.is_empty() {
            receipt["memory_imports"] = Value::Array(self.memory_receipts.into_values().collect());
        }
    }
}
