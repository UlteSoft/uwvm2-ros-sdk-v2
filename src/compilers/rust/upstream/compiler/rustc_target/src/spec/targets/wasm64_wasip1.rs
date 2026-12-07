//! WROS: UWVM's memory64 extension to the WASI Preview 1 guest ABI.
use crate::spec::{Arch, Cc, CfgAbi, LinkerFlavor, Target, TargetMetadata};

pub(crate) fn target() -> Target {
    profile(false, false)
}

/// Select pointer ABI and thread lowering independently for the UWVM Preview 1 extension.
pub(super) fn profile(adm16: bool, threads: bool) -> Target {
    let mut target = super::wasm32_wasip1::target();
    target.pointer_width = 64;
    target.arch = Arch::Wasm64;
    target.llvm_target = "wasm64-wasip1".into();
    target.data_layout = super::wasm64_unknown_unknown::target().data_layout;
    target.metadata = TargetMetadata {
        description: Some("UWVM WebAssembly memory64 with extended WASI Preview 1".into()),
        tier: None, host_tools: Some(false), std: Some(true),
    };
    target.options.pre_link_args.remove(&LinkerFlavor::WasmLld(Cc::Yes));
    target.options.add_pre_link_args(LinkerFlavor::WasmLld(Cc::Yes), &["--target=wasm64-wasip1"]);
    target.options.add_pre_link_args(LinkerFlavor::WasmLld(Cc::No), &["-mwasm64"]);
    if threads {
        target.options.singlethread = false;
        target.options.features = "+atomics,+bulk-memory,+mutable-globals".into();
        target.options.add_pre_link_args(LinkerFlavor::WasmLld(Cc::No), &["--shared-memory", "--max-memory=1073741824"]);
    }
    if adm16 {
        target.options.cfg_abi = CfgAbi::WasmAdm16;
        target.options.add_pre_link_args(LinkerFlavor::WasmLld(Cc::No), &["--memory-adm-bits=16"]);
    }
    target
}


/// Dynamically construct another WROS ADM memory geometry. The width selects
/// the underlying Preview 1 ABI. The suffix determines upper address bits.
pub(in crate::spec) fn adm_target(name: &str) -> Option<Target> {
    let (name, threads) = name.strip_suffix("-threads").map_or((name, false), |n| (n, true));
    let (width, bits) = name.split_once("-wasip1-adm")?;
    let bits: u8 = bits.parse().ok()?;
    let pointer_width = match width {
        "wasm32" => 32,
        "wasm64" => 64,
        _ => return None,
    };
    if bits == 0 || bits >= pointer_width
        || name != format!("{width}-wasip1-adm{bits}")
    {
        return None;
    }
    let mut target = match (pointer_width, threads) {
        (64, _) => profile(false, threads),
        (_, true) => super::wasm32_wasip1_threads::target(),
        (_, false) => super::wasm32_wasip1::target(),
    };
    target.options.cfg_abi = CfgAbi::Other(format!("adm{bits}").into());
    let lld = LinkerFlavor::WasmLld(Cc::No);
    target.options.pre_link_args.entry(lld).or_default()
        .push(format!("--memory-adm-bits={bits}").into());
    Some(target)
}
