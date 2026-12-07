use std::ffi::c_int;
use std::hint::black_box;

extern "C" {
    fn memcpy(dst: *mut u8, src: *const u8, count: usize) -> *mut u8;
    fn memmove(dst: *mut u8, src: *const u8, count: usize) -> *mut u8;
    fn memset(dst: *mut u8, byte: c_int, count: usize) -> *mut u8;
}

fn exercise() {
    // Keep the calls at the libc entry points even with optimizations enabled.
    type Copy = unsafe extern "C" fn(*mut u8, *const u8, usize) -> *mut u8;
    type Set = unsafe extern "C" fn(*mut u8, c_int, usize) -> *mut u8;
    let copy = black_box(memcpy as Copy);
    let move_bytes = black_box(memmove as Copy);
    let set = black_box(memset as Set);
    let original: Vec<_> = (0..160).map(|n| ((n * 79 + 17) % 251) as u8).collect();

    for count in [0, 1, 7, 8, 9, 15, 16, 17, 31, 63, 127] {
        for offset in [0, 1, 7, 15] {
            let mut destination = vec![0x95; original.len()];
            let ptr = unsafe { destination.as_mut_ptr().add(offset) };
            let src = unsafe { original.as_ptr().add(15 - offset) };
            assert_eq!(unsafe { copy(ptr, src, count) } as usize, ptr as usize);
            for (index, &byte) in destination.iter().enumerate() {
                let expected = if (offset..offset + count).contains(&index) {
                    original[15 - offset + index - offset]
                } else {
                    0x95
                };
                assert_eq!(byte, expected);
            }

            assert_eq!(unsafe { set(ptr, -241, count) } as usize, ptr as usize);
            for (index, &byte) in destination.iter().enumerate() {
                assert_eq!(byte, if (offset..offset + count).contains(&index) { 15 } else { 0x95 });
            }
        }
        for (src, dst) in [(3, 3), (3, 4), (4, 3), (7, 19), (19, 7)] {
            let mut overlapping = original.clone();
            let base = overlapping.as_mut_ptr();
            let ptr = unsafe { base.add(dst) };
            assert_eq!(unsafe { move_bytes(ptr, base.add(src), count) } as usize, ptr as usize);
            for (index, &byte) in overlapping.iter().enumerate() {
                let expected = if (dst..dst + count).contains(&index) {
                    original[src + index - dst]
                } else {
                    original[index]
                };
                assert_eq!(byte, expected);
            }
        }
    }

    let invalid = black_box(usize::MAX) as *mut u8;
    assert_eq!(unsafe { copy(invalid, invalid, 0) } as usize, invalid as usize);
    assert_eq!(unsafe { move_bytes(invalid, invalid, 0) } as usize, invalid as usize);
    assert_eq!(unsafe { set(invalid, 1, 0) } as usize, invalid as usize);
    println!("memory-primitives:ok");
}

fn main() {
    #[cfg(target_feature = "atomics")]
    std::thread::spawn(exercise).join().unwrap();
    #[cfg(not(target_feature = "atomics"))]
    exercise();
}
