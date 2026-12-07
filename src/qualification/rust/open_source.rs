//! Exercise unchanged upstream crates for search, math, compression and formatting.

use std::hint::black_box;

const INPUT: &[u8] = include_bytes!("input.bin");
const COMPRESSED: &[u8] = include_bytes!("input.zlib");
const MEASUREMENT_CLOCK: u32 = include!("clock_id.rs");
const WORKLOAD_REPETITIONS: usize = include!("repetitions.rs");

#[link(wasm_import_module = "wasi_snapshot_preview1")]
extern "C" {
    #[cfg_attr(target_pointer_width = "64", link_name = "clock_time_get_wasm64")]
    fn clock_time_get(clock: u32, precision: u64, out: *mut u64) -> u32;
}

fn time_ns() -> u64 {
    let mut value = 0;
    assert_eq!(unsafe { clock_time_get(MEASUREMENT_CLOCK, 0, &mut value) }, 0);
    value
}

fn measure(name: &str, count: usize, mut iteration: impl FnMut(usize) -> u64) -> (&str, usize, u64, u64, u64) {
    let start = time_ns();
    let mut checksum = 0_u64;
    for i in 0..count {
        checksum = checksum.wrapping_add(black_box(iteration(black_box(i))));
    }
    (name, count, checksum, start, time_ns())
}

fn workloads() {
    let data = INPUT.to_vec();
    let mut output = vec![0; data.len()];
    let tagged = (black_box(data.as_ptr()) as u64) >> 48 != 0;
    let search = measure("memchr", 192, |_| {
        memchr::memchr_iter(254, black_box(&data)).map(|pos| pos as u64 + 1).sum()
    });
    let math = measure("libm", 128, |round| {
        (0..512).map(|index| {
            let x = (index + round) as f64 / 128.0;
            ((libm::sin(x) + libm::cos(x) + libm::sqrt(x) + 2.0) * 1048576.0).round() as u64
        }).sum()
    });
    let inflate = measure("miniz_oxide", 128, |round| {
        let count = miniz_oxide::inflate::decompress_slice_iter_to_slice(
            black_box(&mut output), std::iter::once(black_box(COMPRESSED)), true, false,
        ).expect("valid zlib fixture");
        assert_eq!(count, data.len());
        count as u64 + u64::from(output[(round * 137) % count])
    });
    let formatting = measure("itoa", 96, |round| {
        let mut buffer = itoa::Buffer::new();
        (0..1024).fold(0_u64, |checksum, index| {
            let value = (index - 512) * 9_001_837_321_019_i64 + round as i64 + index;
            buffer.format(black_box(value)).bytes().fold(checksum, |sum, byte| {
                sum.wrapping_mul(31).wrapping_add(u64::from(byte))
            })
        })
    });
    assert_eq!(output, INPUT);
    println!("tagged={}", u8::from(tagged));
    for (name, items, checksum, start, stop) in [search, math, inflate, formatting] {
        println!("{name} items={items} checksum={checksum:016x} ns={} start={start} stop={stop}", stop - start);
    }
}

fn run_workloads() {
    for _ in 0..WORKLOAD_REPETITIONS {
        workloads();
    }
}

fn main() {
    #[cfg(panic = "unwind")]
    {
        std::panic::set_hook(Box::new(|_| {}));
        let unwind = std::panic::catch_unwind(|| std::panic::panic_any(2_u8));
        assert_eq!(unwind.unwrap_err().downcast_ref::<u8>(), Some(&2));
    }
    #[cfg(target_feature = "atomics")]
    std::thread::spawn(run_workloads).join().unwrap();
    #[cfg(not(target_feature = "atomics"))]
    run_workloads();
}
