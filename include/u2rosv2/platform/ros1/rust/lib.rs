//! Read-only projections of std_msgs/Time.
#![no_std]
#[path = "../../shared/reader.rs"]
mod reader;
use reader::Field;

const LAYOUT: &[Field] = &[
    Field(4, 1, 0), // data_sec
    Field(4, 1, 0), // data_nsec
];

/// Read data_sec.
pub fn read_data_sec(data: &[u8]) -> Option<u32> {
    let bits = reader::project(data, 0, LAYOUT, 0, 0)?;
    Some(bits as u32)
}

/// Read data_nsec.
pub fn read_data_nsec(data: &[u8]) -> Option<u32> {
    let bits = reader::project(data, 0, LAYOUT, 1, 0)?;
    Some(bits as u32)
}

#[allow(dead_code)]
pub(crate) fn project_batch_obs(data: &[u8], reqs: &[(usize, usize)], results: &mut [u64], positions: &mut [usize]) -> bool {
    reader::project_batch_at(data, 0, LAYOUT, reqs, results, Some(positions))
}

pub mod robot;
pub use robot::*;
