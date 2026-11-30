use std::hint::black_box;

fn main() {
    let mut readings = vec![black_box(17u64), 25];
    readings.push(5);
    assert_eq!(readings.iter().sum::<u64>(), 47);
    assert_eq!(uwrosv2::abi(), 2);
    println!("rust-stdlib:47");
}
