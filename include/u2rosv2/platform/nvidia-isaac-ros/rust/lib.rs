//! Read-only projections of isaac_ros_tensor_list_interfaces/TensorShape.
#![no_std]
#[path = "../../shared/reader.rs"]
mod reader;
use reader::Field;

const LAYOUT: &[Field] = &[
    Field(1, 1, 0), // rank
    Field(4, 0, 0), // dims
];

/// Read rank.
pub fn read_rank(data: &[u8]) -> Option<u8> {
    let bits = reader::project(data, 1, LAYOUT, 0, 0)?;
    Some(bits as u8)
}

/// Read dims at a zero-based index.
pub fn read_dims(data: &[u8], index: usize) -> Option<u32> {
    let bits = reader::project(data, 1, LAYOUT, 1, index)?;
    Some(bits as u32)
}

#[allow(dead_code)]
pub(crate) fn project_batch_obs(data: &[u8], reqs: &[(usize, usize)], results: &mut [u64], positions: &mut [usize]) -> bool {
    reader::project_batch_at(data, 1, LAYOUT, reqs, results, Some(positions))
}

pub mod robot;
pub use robot::*;
