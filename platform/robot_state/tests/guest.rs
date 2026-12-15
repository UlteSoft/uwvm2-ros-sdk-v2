// Fixture metadata and monotonic deadline are patched before starting the VM.
#![no_std]

use wros_robot::{Result, Session, Workspace, MAX_BYTES};

static CONTRACT: [u32; 4] = [0x21694387, 0x93bdce79, 0xe3d92b71, 0x901af623];
static DEADLINE: u64 = 0x317edbad44325678;

#[link(wasm_import_module = "wasi_snapshot_preview1")]
extern "C" {
    #[cfg_attr(target_pointer_width = "64", link_name = "fd_read_wasm64")]
    #[cfg_attr(target_pointer_width = "32", link_name = "fd_read")]
    fn barrier(fd: u32, iov: usize, count: usize, used: usize) -> u32;
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! { wros_runtime::abort() }

// A failed check is a guest trap. Avoid pulling formatting and unwinding
// into the no_std fixture, especially on 32-bit emulated AOT hosts.
macro_rules! require {
    ($predicate:expr) => {
        if !($predicate) { wros_runtime::abort() }
    };
}

fn wait(mut operation: impl FnMut() -> Result<()>) {
    loop {
        match operation() {
            Ok(()) => return,
            Err(e) if e.status == 11 => continue,
            _ => wros_runtime::abort(),
        }
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn _start() {
    let [profile, kind, expected, memory] = unsafe { core::ptr::read_volatile(&CONTRACT) };
    let deadline = unsafe { core::ptr::read_volatile(&DEADLINE) };
    let workspace = if memory == 0 {
        Workspace::primary()
    } else {
        unsafe { Workspace::secondary(memory, 0x0fff_0000_0000_0400, 32768) }.unwrap_or_else(|_| wros_runtime::abort())
    };
    let mut session = Session::new(workspace, profile, "joint-state");
    require!(session.poll(deadline).is_err());
    wait(|| session.connect());
    require!(session.connect().is_err());
    let mut raw = [0; MAX_BYTES];
    let size = loop {
        let result = if deadline == wros_robot::NO_DEADLINE_NS {
            session.poll_unbounded()
        } else {
            session.poll(deadline)
        };
        match result {
            Ok(body) => {
                let dst = raw.get_mut(..body.len()).unwrap_or_else(|| wros_runtime::abort());
                dst.copy_from_slice(body);
                break body.len();
            }
            Err(e) if e.status == 11 => {
                require!(matches!(session.poll(deadline - 1), Err(e) if e.status == 22));
            }
            _ => wros_runtime::abort(),
        }
    };
    wait(|| session.disconnect());
    require!(session.poll(deadline).is_err());
    let mut storage = session.into_workspace().unwrap_or_else(|_| wros_runtime::abort());
    let raw = raw.get_mut(..size).unwrap_or_else(|| wros_runtime::abort());
    let truncated = raw.get(..size.saturating_sub(1)).unwrap_or_else(|| wros_runtime::abort());
    let mut decoded = [0; MAX_BYTES];
    require!(matches!(storage.decode(kind, truncated, &mut decoded), Err(e) if e.status == 22));
    require!(matches!(storage.decode(kind, raw, &mut []),
                     Err(e) if e.status == 90 && e.reported == size as u64));
    require!(storage.decode(kind, raw, &mut decoded) == Ok(size));
    raw.fill(0);
    let decoded = decoded.get(..size).unwrap_or_else(|| wros_runtime::abort());
    require!(storage.encode(kind, decoded, raw) == Ok(size));
    let mut hash = 2166136261u32;
    for &byte in raw.iter() {
        hash = (hash ^ byte as u32).wrapping_mul(16777619);
    }
    require!(hash == expected);
    let mut byte = 0u8;
    let mut used = 0usize;
    let iov = [&mut byte as *mut u8 as usize, 1];
    require!(unsafe { barrier(0, iov.as_ptr() as usize, 1, &mut used as *mut usize as usize) } == 0);
}
