//! Signed, read-only site example. Select the expected profile at build time.
#![no_std]

use wros_robot::{profiles, Result, Session, Workspace};
const PROFILE: u32 = profiles::TESLA_OPTIMUS_SITE_FULL;

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! { wros_runtime::abort() }

fn ready(mut call: impl FnMut() -> Result<()>) {
    loop {
        match call() {
            Ok(()) => return,
            Err(e) if e.status == 11 => core::hint::spin_loop(),
            Err(_) => wros_runtime::abort(),
        }
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn _start() {
    let mut site = Session::new(Workspace::primary(), PROFILE, "joint-state");
    ready(|| site.connect());
    if PROFILE == profiles::AGILITY_DIGIT_OBSERVATION {
        ready(|| site.poll_digit().map(|data| {
            core::hint::black_box((data.time, data.battery_charge, data.motor_position));
        }));
    } else {
        ready(|| site.poll_joint_state().map(|data| {
            core::hint::black_box((data.sec, data.names(), data.position(0)));
        }));
    }
    ready(|| site.disconnect());
}
