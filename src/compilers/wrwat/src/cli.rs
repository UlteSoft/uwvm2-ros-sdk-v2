use super::{Result, peers::Selections};
use std::collections::BTreeSet;
use std::ffi::{OsStr, OsString};
use std::path::PathBuf;
use wasmparser::WasmFeatures;

const HELP: &str = "\
Usage: wrwat [OPTIONS] SOURCE.wat -o OUTPUT.wasm
Assemble and validate a core WebAssembly text module.

  -o, --output PATH            Output WebAssembly module
      --target PROFILE         Import ABI: wasm32 or wasm64, optional _admN (default wasm64_adm16)
      --memory64 | --no-memory64
                               Admit or reject 64-bit addresses (default on for wasm64)
      --adm | --no-adm         Admit per-memory address masking
      --custom-page-sizes      Admit explicit one-byte or 64 KiB Wasm pages
      --core mvp|3.0           Core feature profile (default 3.0)
      --eh | --no-eh           Enable or disable modern exception handling
      --threads                Enable shared memory and atomics
      --shared-memory MOD KEY  Select a bounded shared memory import
      --guest-import MOD PEER.wasm F[,G...]
                               Select function exports from an app.<id> Wasm guest
      --memory-import INDEX MOD FIELD PEER.wasm
                               Bind a memory index to a guest memory export
      --mte | --no-mte         Enable or disable WasmMTE (default enabled)
      --ros-operation NAME     Allow one exact ROSv2 import (repeatable)
      --wasip1-import NAME     Select an exact wasi_snapshot_preview1 field (repeatable)
      --build-receipt          Write OUTPUT.wasm.wros-wat.json
  -g                          Emit source-level DWARF
  -h, --help                  Show this help";

pub(crate) struct Options {
    pub source: PathBuf,
    pub output: PathBuf,
    memory64: Option<bool>,
    pub target_name: String,
    pub adm: bool,
    pub custom_pages: bool,
    pub mvp: bool,
    pub eh: Option<bool>,
    pub threads: bool,
    pub shared: Option<[String; 2]>,
    pub peers: Selections,
    pub mte: bool,
    pub operations: BTreeSet<String>,
    pub wasip1_imports: BTreeSet<String>,
    pub receipt: bool,
    pub debug: bool,
}

pub(crate) fn parse() -> Result<Option<Options>> {
    let mut args = std::env::args_os().skip(1);
    let mut options = Options {
        source: PathBuf::new(), output: PathBuf::new(), memory64: None, target_name: "wasm64_adm16".to_owned(), adm: true, custom_pages: false, mvp: false,
        eh: None, threads: false, shared: None, peers: Selections::default(), mte: true, operations: BTreeSet::new(),
        wasip1_imports: BTreeSet::new(), receipt: false, debug: false,
    };
    let mut positional = false;
    let mut target_selected = false;
    while let Some(arg) = args.next() {
        if positional || !arg.as_encoded_bytes().starts_with(b"-") || arg == "-" {
            if !options.source.as_os_str().is_empty() {
                return Err("expected exactly one WAT source".into());
            }
            options.source = PathBuf::from(arg);
            continue;
        }
        let arg = arg.to_str().ok_or("invalid option name")?;
        let (name, inline) = if let Some(rest) = arg.strip_prefix("-o").filter(|s| !s.is_empty()) {
            ("-o", Some(rest))
        } else if arg.starts_with("--") {
            arg.split_once('=').map_or((arg, None), |(k, v)| (k, Some(v)))
        } else {
            (arg, None)
        };
        if inline.is_some() && !matches!(name, "-o" | "--output" | "--core" | "--target" | "--ros-operation" | "--wasip1-import") {
            return Err(format!("unexpected attached value for {name}").into());
        }
        let mut value = || -> Result<OsString> {
            inline.map(OsString::from).or_else(|| args.next()).ok_or_else(|| format!("{name} needs a value").into())
        };
        let text = |v: OsString| v.into_string().map_err(|_| "a UTF-8 option value is required");
        match name {
            "-h" | "--help" => { println!("{HELP}"); return Ok(None); }
            "--" => positional = true,
            "-o" | "--output" => options.output = value()?.into(),
            "--target" => {
                let target = text(value()?)?;
                let (family, ignored) = target.split_once("_adm").map_or((target.as_str(), None),
                    |(family, bits)| (family, Some(bits)));
                let width = match family {
                    "wasm32" => 32, "wasm64" => 64, _ => return Err("unknown Wasm assembly profile".into()),
                };
                if let Some(bits) = ignored {
                    if bits.is_empty() || !bits.bytes().all(|c| c.is_ascii_digit()) ||
                        bits.len() > 1 && bits.starts_with('0') || !bits.parse::<u8>().is_ok_and(|n| n < width) {
                        return Err(format!("expected _admN with 0 <= N < {width}").into());
                    }
                }
                target_selected = true;
                options.target_name = target;
            }
            "--memory64" => options.memory64 = Some(true),
            "--no-memory64" => options.memory64 = Some(false),
            "--adm" => options.adm = true,
            "--no-adm" => options.adm = false,
            "--custom-page-sizes" => options.custom_pages = true,
            "--core" => options.mvp = match text(value()?)?.as_str() {
                "mvp" => true, "3.0" => false, _ => return Err("expected --core mvp or 3.0".into()),
            },
            "--eh" => options.eh = Some(true),
            "--no-eh" => options.eh = Some(false),
            "--threads" => options.threads = true,
            "--shared-memory" => options.shared = Some([text(value()?)?, text(value()?)?]),
            "--guest-import" => options.peers.functions(text(value()?)?, value()?.into(), &text(value()?)?)?,
            "--memory-import" => {
                let index = text(value()?)?.parse::<u32>().map_err(|_| "expected an unsigned memory import index")?;
                options.peers.memory(index, text(value()?)?, text(value()?)?, value()?.into())?;
            }
            "--mte" => options.mte = true,
            "--no-mte" => options.mte = false,
            "--ros-operation" => {
                if !options.operations.insert(text(value()?)?) {
                    return Err("select distinct operations from the installed ROSv2 catalogue".into());
                }
            }
            "--wasip1-import" => {
                let field = text(value()?)?;
                if !options.wasip1_imports.insert(field.clone()) {
                    return Err(format!("duplicate WASIp1 selection {field}").into());
                }
            }
            "--build-receipt" => options.receipt = true,
            "-g" => options.debug = true,
            _ => return Err(format!("unknown option {name}").into()),
        }
    }
    if options.source.extension() != Some(OsStr::new("wat")) || options.output.extension() != Some(OsStr::new("wasm")) {
        return Err("use a .wat source and a .wasm output".into());
    }
    if options.mvp && !target_selected {
        options.target_name = "wasm32".to_owned();
    }
    if options.mte && !options.adm && !options.mvp {
        return Err("WasmMTE requires WasmADM; use --no-mte with --no-adm".into());
    }
    if options.mvp && (options.custom_pages || options.address_bits() == 64 || options.memory64_enabled() || options.threads || options.eh == Some(true)) {
        return Err("MVP requires wasm32 without memory64, custom page sizes, EH or threads".into());
    }
    Ok(Some(options))
}

impl Options {
    pub fn target(&self) -> &str { &self.target_name }

    pub fn address_bits(&self) -> u8 {
        if self.target_name.starts_with("wasm64") { 64 } else { 32 }
    }

    pub fn memory64_enabled(&self) -> bool { self.memory64.unwrap_or(self.address_bits() == 64) }

    pub fn features(&self) -> WasmFeatures {
        let mut features = if self.mvp { WasmFeatures::MVP } else { WasmFeatures::WASM3 };
        features.set(WasmFeatures::EXCEPTIONS, !self.mvp && self.eh != Some(false));
        features.set(WasmFeatures::THREADS, self.threads);
        features.set(WasmFeatures::MEMORY64, self.memory64_enabled());
        features.set(WasmFeatures::ADM_EXTENSION, self.adm && !self.mvp);
        features.set(WasmFeatures::CUSTOM_PAGE_SIZES, self.custom_pages && !self.mvp);
        features.set(WasmFeatures::MEMTAG_EXTENSION, self.mte && !self.mvp);
        features
    }

    pub fn feature_names(&self) -> String {
        if self.mvp { return "mvp".to_owned(); }
        let mut names = vec!["wasm3", "-component-model", "-legacy-exceptions",
                             if self.threads { "threads" } else { "-threads" }];
        if !self.memory64_enabled() { names.push("-memory64"); }
        if self.eh == Some(false) { names.push("-exceptions"); }
        if self.adm { names.push("adm-extension"); }
        if self.custom_pages { names.push("custom-page-sizes"); }
        if self.mte { names.push("memtag-extension"); }
        names.join(",")
    }
}
