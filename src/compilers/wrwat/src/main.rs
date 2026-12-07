//! Core-only WAT parser and binary validator for the SDK's linear WasmMTE profile.
#![forbid(unsafe_code)]

mod cli;
mod module;
mod peers;
mod policy;

use serde_json::{Value, json};
use sha2::{Digest, Sha256};
use std::error::Error;
use std::fs::{self, File};
use std::io::{self, Read, Write};
use std::path::Path;
use wasmparser::Validator;
use wast::core::{EncodeOptions, GenerateDwarf};
use wast::parser::{ParseBuffer, parse};

type Result<T> = std::result::Result<T, Box<dyn Error>>;
const SOURCE_LIMIT: usize = 8 << 20;
const MODULE_LIMIT: usize = 64 << 20;

fn read_bounded(path: &Path, limit: usize) -> Result<Vec<u8>> {
    let mut data = Vec::new();
    File::open(path)?.take((limit + 1) as u64).read_to_end(&mut data)?;
    if data.is_empty() || data.len() > limit {
        return Err(format!("{} must contain 1 to {limit} bytes", path.display()).into());
    }
    Ok(data)
}

fn sha(data: &[u8]) -> String { format!("{:x}", Sha256::digest(data)) }

fn run() -> Result<()> {
    let Some(args) = cli::parse()? else { return Ok(()); };
    let executable = std::env::current_exe()?;
    let sdk = executable.parent().and_then(Path::parent).ok_or("expected installed bin/wrwat")?;
    let lock: Value = serde_json::from_slice(&read_bounded(&sdk.join("third-parties/wat-mte/release.json"), 16 << 10)?)?;
    let binary = read_bounded(Path::new("/proc/self/exe"), 32 << 20)?;
    let tool_digest = sha(&binary);
    if lock["binary_bytes"].as_u64() != Some(binary.len() as u64) || lock["binary_sha256"].as_str() != Some(&tool_digest) {
        return Err("WAT assembler differs from the pinned release".into());
    }
    let catalogue: Value = serde_json::from_slice(&read_bounded(&sdk.join("share/abi/ros.json"), 2 << 20)?)?;
    let source = read_bounded(&args.source, SOURCE_LIMIT)?;
    if source.starts_with(b"\0asm") { return Err("wrwat expects text input".into()); }
    let text = std::str::from_utf8(&source)?;
    let basename = Path::new(args.source.file_name().ok_or("missing WAT filename")?);
    let parse_buffer = ParseBuffer::new(text)?;
    let mut module = parse(&parse_buffer).map_err(|mut error| {
        error.set_path(basename);
        error
    })?;
    let mut options = EncodeOptions::new();
    if args.debug { options.dwarf(basename, text, GenerateDwarf::Full); }
    let bytes = options.encode_wat(&mut module).map_err(|mut error| {
        error.set_path(basename);
        error.set_text(text);
        error
    })?;
    if bytes.len() > MODULE_LIMIT { return Err("assembled module exceeds the output budget".into()); }
    let mut validator = Validator::new_with_features(args.peers.validation_features(args.features()));
    let sidecar = args.output.with_extension("wasm.wros-wat.json");
    let mut bindings = args.peers.resolve(&mut validator, [&args.output, &sidecar], args.receipt)?;
    let consumer = module::inspect(&bytes, &mut validator, args.features(), args.receipt)?;
    let mut policy = policy::ImportPolicy::new(&args, &catalogue)?;
    for import in &consumer.imports {
        policy.import(*import, &consumer.types, &mut bindings)?;
    }
    policy.finish()?;
    bindings.finish()?;
    let parent = args.output.parent().filter(|p| !p.as_os_str().is_empty()).unwrap_or(Path::new("."));
    let stage = tempfile::tempdir_in(parent)?;
    let guest = stage.path().join("guest.wasm");
    fs::write(&guest, &bytes)?;
    let proof = stage.path().join("receipt.json");
    if args.receipt {
        let mut receipt = json!({
            "language": "wat", "target": args.target(), "address_bits": args.address_bits(),
            "memory64": args.memory64_enabled(), "validation_features": args.feature_names(),
            "mte_requested": args.mte, "memories": consumer.memory_receipts(), "linear_memory_free": consumer.memory_free, "authored_tag_writes": consumer.tag_writes,
            "shared_memory": args.shared, "thread_spawn": policy.spawn, "ros_operations": args.operations,
            "wasip1_imports": args.wasip1_imports,
            "assembler_sha256": tool_digest, "source_sha256": sha(&source), "wasm_sha256": sha(&bytes)
        });
        bindings.add_to_receipt(&mut receipt);
        let mut file = File::create(&proof)?;
        serde_json::to_writer_pretty(&mut file, &receipt)?;
        file.write_all(b"\n")?;
    }
    // Serialize publication by cooperating compilers, including builds without a receipt.
    let directory = File::open(parent)?;
    directory.lock()?;
    if args.output.is_dir() { return Err("output must be a regular module path".into()); }
    if args.receipt {
        fs::rename(proof, sidecar)?;
    } else {
        match fs::remove_file(sidecar) {
            Err(e) if e.kind() != io::ErrorKind::NotFound => return Err(e.into()),
            _ => {}
        }
    }
    fs::rename(guest, &args.output)?;
    Ok(())
}

fn main() -> std::process::ExitCode {
    // Keep the same wall-time budget as the release assembler driver.
    std::thread::spawn(|| {
        std::thread::sleep(std::time::Duration::from_secs(60));
        eprintln!("wrwat: WAT assembly timed out");
        std::process::exit(1);
    });
    match run() {
        Ok(()) => std::process::ExitCode::SUCCESS,
        Err(error) => {
            let _ = writeln!(io::stderr().lock(), "wrwat: {error}");
            std::process::ExitCode::FAILURE
        }
    }
}
