//! Read-only projections of flexiv_msgs/Digital.
#![no_std]
#[path = "../../shared/reader.rs"]
mod reader;
use reader::Field;

const LAYOUT: &[Field] = &[
    Field(1, 1, 0), // pin
    Field(1, 1, 1), // state
];

/// Read pin.
pub fn read_pin(data: &[u8]) -> Option<u8> {
    let bits = reader::project(data, 1, LAYOUT, 0, 0)?;
    Some(bits as u8)
}

/// Read state.
pub fn read_state(data: &[u8]) -> Option<bool> {
    let bits = reader::project(data, 1, LAYOUT, 1, 0)?;
    Some(bits != 0)
}

#[allow(dead_code)]
pub(crate) fn project_batch_obs(data: &[u8], reqs: &[(usize, usize)], results: &mut [u64], positions: &mut [usize]) -> bool {
    reader::project_batch_at(data, 1, LAYOUT, reqs, results, Some(positions))
}

pub mod robot;
pub use robot::*;
