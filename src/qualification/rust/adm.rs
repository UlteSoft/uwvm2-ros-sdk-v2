#![no_std]

use core::hint::black_box;
use core::panic::PanicInfo;

#[panic_handler]
fn panic(_: &PanicInfo) -> ! {
    loop {
        core::hint::spin_loop();
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn register_only(value: u32) -> u32 {
    value.wrapping_add(3)
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn read_wrapper(value: &mut u32) -> u32 {
    // The reference supplies provenance, but the volatile load must remain.
    unsafe { (value as *mut u32).read_volatile() }
}

#[unsafe(no_mangle)]
pub extern "C" fn _start() {
    let mut array = [17_u32, 25];
    let values = black_box(&mut array);
    let first = values.as_mut_ptr();
    // With MTE, the compiler supplies the tag. Otherwise exercise ADM with
    // an explicit upper address bit while retaining the original provenance.
    #[cfg(adm_without_mte)]
    let view = first.map_addr(|addr| addr | (1usize << (usize::BITS - 1)));
    #[cfg(not(adm_without_mte))]
    let view = first;
    let view = black_box(view);
    let difference = unsafe { first.add(1).offset_from(view) };
    let answer = unsafe { view.read_volatile() } + read_wrapper(&mut values[1]);
    assert_eq!(difference, 1);
    assert_eq!(register_only(answer), 45);
}
