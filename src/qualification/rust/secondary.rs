// Reuse the standard WASIp1, EH and thread assertions with a mixed module.
mod standard {
    include!("stdlib.rs");
    pub fn check() { main() }
}

fn main() {
    use uwrosv2::secondary::{read, write};
    let mut output = [0; 4];
    unsafe {
        for (memory, base) in [(1, 0x0fff_0000_0000_0100u64), (2, 0u64)] {
            assert_eq!(write(memory, base, &[1, 2, 3, 4]), 0);
            assert_eq!(read(memory, base, &mut output), 0);
            assert_eq!(output, [1, 2, 3, 4]);
            assert_eq!(write(memory, base, &[5, 6, 7, 8]), 0);
            assert_eq!(read(memory, 65533, &mut output), 22);
            assert_eq!(output, [1, 2, 3, 4]);
        }
        assert_eq!(write(0, 0, &output), 22);
        assert_eq!(read(3, 0, &mut output), 22);
        assert_eq!(read(2, 1u64 << 32, &mut output), 22);
    }
    standard::check();
    unsafe {
        for (memory, base) in [(1, 0x0fff_0000_0000_0100u64), (2, 0u64)] {
            assert_eq!(read(memory, base, &mut output), 0);
            assert_eq!(output, [5, 6, 7, 8]);
        }
    }
}
