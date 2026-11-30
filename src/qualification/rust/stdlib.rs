use std::hint::black_box;
use std::io::{self, Write};

#[cfg(panic = "unwind")]
use std::sync::atomic::{AtomicU32, Ordering};

#[cfg(panic = "unwind")]
static DROPS: AtomicU32 = AtomicU32::new(0);
#[cfg(panic = "unwind")]
struct DropCounter;
#[cfg(panic = "unwind")]
impl Drop for DropCounter {
    fn drop(&mut self) {
        DROPS.fetch_add(1, Ordering::Relaxed);
    }
}

#[inline(never)]
fn proved_in_registers(left: u64, right: u64) -> u64 {
    left.wrapping_add(right)
}

#[inline(never)]
fn safe_wrapper(value: &mut u64) -> u64 {
    // This safe API uses a raw pointer for a volatile memory read.
    unsafe { (value as *mut u64).read_volatile() }
}

#[inline(never)]
fn observe_frame(seed: u64) -> (u64, usize) {
    let mut local = [seed, 25, 5];
    let values = black_box(&mut local);
    let base = values.as_ptr();
    assert_eq!(unsafe { base.add(2).offset_from(base) }, 2);
    assert_eq!(unsafe { base.offset_from(base.add(2)) }, -2);
    let sum = proved_in_registers(safe_wrapper(&mut values[0]), values[1]) + values[2];
    (sum, base as usize)
}

fn main() {
    let mut data = vec![black_box(17u64), 25];
    data.push(5);
    let (sum, stack_ptr) = observe_frame(data[0]);
    assert_eq!(sum, 47);
    assert_eq!(data.iter().sum::<u64>(), 47);
    assert_eq!(uwrosv2::abi(), 2);
    assert!(std::time::Instant::now().elapsed().as_secs() < 60);
    #[cfg(panic = "unwind")]
    {
        std::panic::set_hook(Box::new(|_| {}));
        let thrown = std::panic::catch_unwind(|| {
            let _counter = DropCounter;
            std::panic::panic_any(61usize);
        }).expect_err("expected Rust unwind");
        assert_eq!(thrown.downcast_ref::<usize>(), Some(&61));
        assert_eq!(DROPS.load(Ordering::Relaxed), 1);
    }
    #[cfg(target_feature = "atomics")]
    {
        let joined = std::thread::spawn(|| observe_frame(17).0).join().unwrap();
        assert_eq!(joined, 47);
    }
    let width = usize::BITS;
    let heap_high = (black_box(data.as_ptr()) as u64) >> 48 != 0;
    let stack_high = (black_box(stack_ptr) as u64) >> 48 != 0;
    writeln!(io::stdout(), "rust-stdlib:47 pointer:{width} unwind:{} threads:{} heap_tag:{heap_high} stack_tag:{stack_high}",
             cfg!(panic = "unwind"), cfg!(target_feature = "atomics")).unwrap();
}
