//! Core module validation shared by the assembler and its peer export reader.
use super::{policy::check_interface, Result};
use serde_json::{Value, json};
use std::collections::BTreeMap;
use wasmparser::{BinaryReader, Export, Import, MemoryType, Operator, Parser, Payload, TypeRef, TypeSectionReader, Validator, WasmFeatures, types::Types};

pub(crate) struct Module<'a> {
    pub types: Types,
    pub type_section: Option<TypeSectionReader<'a>>,
    pub imports: Vec<Import<'a>>,
    pub exports: BTreeMap<&'a str, Export<'a>>,
    pub relocatable: bool,
    pub memory_free: bool,
    pub tag_writes: usize,
}

pub(crate) fn memory_type(ty: MemoryType) -> Value {
    json!({
        "width": if ty.memory64 { 64 } else { 32 }, "adm_bits": ty.adm_bits.unwrap_or(0),
        "tagged": ty.memtag, "page_shift": ty.page_size_log2(), "shared": ty.shared,
        "minimum": ty.initial, "maximum": ty.maximum
    })
}

impl Module<'_> {
    pub fn memory_receipts(&self) -> Vec<Value> {
        let mut imports = self.imports.iter().filter(|i| matches!(i.ty, TypeRef::Memory(_)));
        let types = self.types.as_ref();
        (0..types.memory_count()).map(|index| {
            let ty = types.memory_at(index);
            let mut row = json!({"index": index, "kind": "defined", "memory": memory_type(ty),
                                 "explicit_adm": ty.adm_bits.is_some(), "explicit_page_size": ty.page_size_log2.is_some()});
            if let Some(import) = imports.next() {
                row["kind"] = json!("import");
                row["module"] = json!(import.module);
                row["name"] = json!(import.name);
            }
            row
        }).collect()
    }
}

fn check_globals(data: &[u8], types: &Types) -> Result<()> {
    let mut input = BinaryReader::new(data, 0);
    if input.read_var_u64()? != 2 {
        return Err("expected WasmMTE globals version 2".into());
    }
    let count = input.read_var_u64()?;
    if count > (input.bytes_remaining() / 3) as u64 {
        return Err("truncated WasmMTE globals descriptors".into());
    }
    let mut ranges = Vec::new();
    for _ in 0..count {
        let index = input.read_var_u32()?;
        let address = input.read_var_u64()?;
        let length = input.read_var_u64()?;
        if index >= types.as_ref().memory_count() {
            return Err("invalid WasmMTE globals memory index".into());
        }
        let memory = types.as_ref().memory_at(index);
        if !memory.memtag { return Err("WasmMTE globals require a tagged ADM memory".into()); }
        let end = address.checked_add(length).ok_or("WasmMTE globals range overflows")?;
        let capacity = (memory.initial as u128) << memory.page_size_log2();
        if end as u128 > capacity {
            return Err("WasmMTE globals range exceeds minimum memory size".into());
        }
        if length != 0 {
            ranges.push((index, address / 16, (end - 1) / 16));
        }
    }
    if !input.eof() {
        return Err("trailing WasmMTE globals descriptor bytes".into());
    }
    ranges.sort_unstable();
    if ranges.windows(2).any(|pair| pair[0].0 == pair[1].0 && pair[0].2 >= pair[1].1) {
        return Err("overlapping WasmMTE globals granules".into());
    }
    Ok(())
}

pub(crate) fn inspect<'a>(bytes: &'a [u8], validator: &mut Validator, features: WasmFeatures,
                          count_writes: bool) -> Result<Module<'a>> {
    if !Parser::is_core_wasm(bytes) {
        return Err("expected a core WebAssembly module".into());
    }
    // A provider can use features outside the consumer's profile. Keep the
    // consumer's own feature checks while sharing canonical type IDs for linking.
    if features != *validator.features() {
        Validator::new_with_features(features).validate_all(bytes)?;
    }
    let types = validator.validate_all(bytes)?;
    validator.reset();
    if types.as_ref().core_type_count_in_module() > 100_000 { return Err("expanded Wasm type budget exceeded".into()); }
    let mut memory_free = types.as_ref().memory_count() == 0;
    let mut tag_writes = 0;
    let mut type_section = None;
    let mut imports = Vec::new();
    let mut exports = BTreeMap::new();
    let mut relocatable = false;
    let mut globals = None;
    let mut parser = Parser::new(0);
    parser.set_features(features);
    for payload in parser.parse_all(bytes) {
        match payload? {
            Payload::TypeSection(section) => type_section = Some(section),
            Payload::ImportSection(section) => {
                for import in section.into_imports() {
                    if imports.len() >= 100_000 { return Err("Wasm import budget exceeded".into()); }
                    let import = import?;
                    check_interface(import.module)?;
                    check_interface(import.name)?;
                    imports.push(import);
                }
            }
            Payload::ExportSection(section) => {
                if section.count() > 100_000 { return Err("Wasm export budget exceeded".into()); }
                for export in section {
                    let export = export?;
                    check_interface(export.name)?;
                    exports.insert(export.name, export);
                }
            }
            Payload::CustomSection(section) if matches!(section.name(), "linking" | "wros.sdk.object") => {
                relocatable = true;
            }
            Payload::DataSection(section) => memory_free &= section.count() == 0,
            Payload::DataCountSection { count, .. } => memory_free &= count == 0,
            Payload::CustomSection(section) if section.name().starts_with("component-type") || section.name() == "component-name" => {
                return Err(format!("Component Model custom sections are prohibited: {}", section.name()).into());
            }
            Payload::CodeSectionEntry(body) if count_writes => {
                let mut ops = body.get_operators_reader()?;
                while !ops.eof() {
                    if matches!(
                        ops.read()?,
                        Operator::MemtagStore { .. }
                            | Operator::MemtagStorez { .. }
                            | Operator::MemtagUntagstore { .. }
                            | Operator::MemtagUntagstorez { .. }
                            | Operator::MemtagRandomstore { .. }
                            | Operator::MemtagRandomstorez { .. }
                            | Operator::MemtagHintstore { .. }
                            | Operator::MemtagHintstorez { .. }
                            | Operator::MemtagClaim { .. }
                            | Operator::MemtagClaimz { .. }
                            | Operator::MemtagActivate { .. }
                    ) {
                        tag_writes += 1;
                    }
                }
            }
            Payload::CustomSection(section) if section.name() == "memtag.globals" => {
                return Err("obsolete WasmMTE globals section".into());
            }
            Payload::CustomSection(section) if section.name() == "uwvm.memtag.linear.globals" => {
                if !features.contains(WasmFeatures::MEMTAG_EXTENSION) {
                    return Err("WasmMTE globals requires the MTE feature".into());
                }
                if globals.replace(section.data()).is_some() {
                    return Err("duplicate WasmMTE globals sections".into());
                }
            }
            _ => {}
        }
    }
    if let Some(data) = globals {
        check_globals(data, &types)?;
    }
    Ok(Module { types, type_section, imports, exports, relocatable, memory_free, tag_writes })
}
