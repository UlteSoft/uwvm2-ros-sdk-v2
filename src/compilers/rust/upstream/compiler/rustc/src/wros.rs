//! Public WROS entry for the native Rust compiler. The installed driver
//! selects one prebuilt Rust sysroot and invokes this ELF as rustc.
use std::env;
use std::os::unix::process::CommandExt;
use std::path::Path;
use std::process::{Command, ExitCode};

pub(super) fn main() -> ExitCode {
    let exe = match env::current_exe() {
        Ok(path) => path,
        Err(err) => { eprintln!("wrrs: {err}"); return ExitCode::FAILURE; }
    };
    let Some(root) = exe.parent().and_then(Path::parent) else {
        eprintln!("wrrs: cannot resolve SDK prefix");
        return ExitCode::FAILURE;
    };
    let error = Command::new("python3").args(["-I", "-B"])
        .arg(root.join("src/compilers/rust/driver.py")).args(env::args_os().skip(1)).exec();
    eprintln!("wrrs: {error}");
    ExitCode::FAILURE
}
