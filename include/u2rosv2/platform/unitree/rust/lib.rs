//! Read-only projections of unitree_go/BmsState.
#![no_std]
#[path = "../../shared/reader.rs"]
mod reader;
use reader::Field;

const LAYOUT: &[Field] = &[
    Field(1, 1, 0), // version_high
    Field(1, 1, 0), // version_low
    Field(1, 1, 0), // status
    Field(1, 1, 0), // soc
    Field(4, 1, 0), // current
    Field(2, 1, 0), // cycle
    Field(1, 2, 0), // bq_ntc
    Field(1, 2, 0), // mcu_ntc
    Field(2, 15, 0), // cell_vol
];

/// Read soc.
pub fn read_soc(data: &[u8]) -> Option<u8> {
    let bits = reader::project(data, 1, LAYOUT, 3, 0)?;
    Some(bits as u8)
}

/// Read current.
pub fn read_current(data: &[u8]) -> Option<i32> {
    let bits = reader::project(data, 1, LAYOUT, 4, 0)?;
    Some(bits as i32)
}

/// Read cycle.
pub fn read_cycle(data: &[u8]) -> Option<u16> {
    let bits = reader::project(data, 1, LAYOUT, 5, 0)?;
    Some(bits as u16)
}

/// Read cell_vol at a zero-based index.
pub fn read_cell_vol(data: &[u8], index: usize) -> Option<u16> {
    let bits = reader::project(data, 1, LAYOUT, 8, index)?;
    Some(bits as u16)
}

#[allow(dead_code)]
pub(crate) fn project_batch_obs(data: &[u8], reqs: &[(usize, usize)], results: &mut [u64], positions: &mut [usize]) -> bool {
    reader::project_batch_at(data, 1, LAYOUT, reqs, results, Some(positions))
}

pub mod robot;
pub use robot::*;

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct LowState {
    pub tick: u32,
    pub first_joint_position: f32,
}

/// Encode the complete driver.submit envelope for one 16-byte buffer.read.
pub fn encode_read(sequence: u64, deadline_ns: u64) -> [u8; 48] {
    let mut result = [0u8; 48];
    let words = [sequence, deadline_ns, 24, 1, 0, 16];
    for (destination, word) in result.chunks_exact_mut(8).zip(words) {
        destination.copy_from_slice(&word.to_le_bytes());
    }
    result
}

/// Decode the 40-byte successful driver.result and its finite joint position.
pub fn decode_result(frame: &[u8]) -> Option<LowState> {
    let frame = <&[u8; 40]>::try_from(frame).ok()?;
    let word = |offset: usize| u64::from_le_bytes(frame[offset..offset + 8].try_into().unwrap());
    if word(0) != 0 || word(8) != 24 || word(16) != 16 { return None; }
    let tick = u32::try_from(word(24)).ok()?;
    let position = f32::from_bits(u32::try_from(word(32)).ok()?);
    position.is_finite().then_some(LowState { tick, first_joint_position: position })
}
