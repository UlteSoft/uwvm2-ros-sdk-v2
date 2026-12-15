//! Allocation-free readers for the complete JointState and Digit contracts.
use crate::{profiles, Result, Session, INVALID, MAX_BYTES};

fn bytes<const N: usize>(data: &[u8], at: usize) -> Result<[u8; N]> {
    data.get(at..at + N)
        .ok_or(INVALID)?
        .try_into()
        .map_err(|_| INVALID)
}

fn text(data: &[u8]) -> Result<&str> {
    if data.contains(&0) {
        return Err(INVALID);
    }
    core::str::from_utf8(data).map_err(|_| INVALID)
}

fn value(data: &[u8], at: usize) -> Result<f64> {
    let v = f64::from_le_bytes(bytes(data, at)?);
    if !v.is_finite() {
        return Err(INVALID);
    }
    Ok(v)
}

/// Full JointState, including negative seconds, UTF-8 names and optional channels.
/// Each view borrows the frame until the next poll.
pub struct JointState<'a> {
    pub sec: i32,
    pub nanosec: u32,
    pub frame_id: &'a str,
    count: usize,
    names: [&'a str; 128],
    flags: u16,
    data: &'a [u8],
}

impl<'a> JointState<'a> {
    pub fn decode(profile: u32, frame: &'a [u8]) -> Result<Self> {
        if !(24..=MAX_BYTES).contains(&frame.len())
            || &frame[..4] != b"WRJ1"
            || !matches!(
                profile,
                profiles::AGILITY_DIGIT_SITE_FULL
                    | profiles::TESLA_OPTIMUS_SITE_FULL
                    | profiles::BOSTON_DYNAMICS_ATLAS_SITE_FULL
                    | profiles::BOSTON_DYNAMICS_STRETCH_SITE_FULL
            )
            || u32::from_le_bytes(bytes(frame, 4)?) != profile
        {
            return Err(INVALID);
        }
        let sec = i32::from_le_bytes(bytes(frame, 8)?);
        let nanosec = u32::from_le_bytes(bytes(frame, 12)?);
        let count = u16::from_le_bytes(bytes(frame, 16)?) as usize;
        let flags = u16::from_le_bytes(bytes(frame, 18)?);
        let n = u16::from_le_bytes(bytes(frame, 20)?) as usize;
        if nanosec >= 1_000_000_000
            || count > 128
            || flags > 7
            || (count == 0 && flags != 0)
            || n > 255
            || frame[22..24] != [0, 0]
        {
            return Err(INVALID);
        }
        let frame_id = text(frame.get(24..24 + n).ok_or(INVALID)?)?;
        let mut names = [""; 128];
        let mut at = 24 + n;
        for name in &mut names[..count] {
            let len = *frame.get(at).ok_or(INVALID)? as usize;
            if !(1..=95).contains(&len) {
                return Err(INVALID);
            }
            at += 1;
            *name = text(frame.get(at..at + len).ok_or(INVALID)?)?;
            at += len;
        }
        let data = &frame[at..];
        if data.len() != flags.count_ones() as usize * count * 8 {
            return Err(INVALID);
        }
        for pos in (0..data.len()).step_by(8) {
            value(data, pos)?;
        }
        Ok(Self {
            sec,
            nanosec,
            frame_id,
            count,
            names,
            flags,
            data,
        })
    }
    pub fn names(&self) -> &[&'a str] {
        &self.names[..self.count]
    }

    fn channel(&self, flag: u16, index: usize) -> Option<f64> {
        if index >= self.count || self.flags & flag == 0 {
            return None;
        }
        let previous = (self.flags & (flag - 1)).count_ones() as usize;
        value(self.data, 8 * (previous * self.count + index)).ok()
    }
    pub fn position(&self, index: usize) -> Option<f64> {
        self.channel(1, index)
    }
    pub fn velocity(&self, index: usize) -> Option<f64> {
        self.channel(2, index)
    }
    pub fn effort(&self, index: usize) -> Option<f64> {
        self.channel(4, index)
    }
}

/// Original LLAPI order in SI units. Quaternions are w, x, y, z.
pub struct DigitObservation {
    pub time: f64,
    pub error: bool,
    pub battery_charge: u16,
    pub base_translation: [f64; 3],
    pub base_orientation: [f64; 4],
    pub base_linear_velocity: [f64; 3],
    pub base_angular_velocity: [f64; 3],
    pub imu_orientation: [f64; 4],
    pub imu_angular_velocity: [f64; 3],
    pub imu_linear_acceleration: [f64; 3],
    pub imu_magnetic_field: [f64; 3],
    pub motor_position: [f64; 20],
    pub motor_velocity: [f64; 20],
    pub motor_torque: [f64; 20],
    pub joint_position: [f64; 10],
    pub joint_velocity: [f64; 10],
}

impl DigitObservation {
    pub fn decode(frame: &[u8]) -> Result<Self> {
        if frame.len() != 872
            || &frame[..4] != b"WDO1"
            || u32::from_le_bytes(bytes(frame, 4)?) != profiles::AGILITY_DIGIT_OBSERVATION
            || u16::from_le_bytes(bytes(frame, 8)?) > 1
            || u16::from_le_bytes(bytes(frame, 10)?) > 100
            || frame[12..16] != [0; 4]
            || frame[23] & 128 != 0
        {
            return Err(INVALID);
        }
        fn group<const N: usize>(data: &[u8], at: &mut usize) -> Result<[f64; N]> {
            let mut values = [0.0; N];
            for v in &mut values {
                *v = value(data, *at)?;
                *at += 8;
            }
            Ok(values)
        }
        let mut at = 24;
        let result = Self {
            time: value(frame, 16)?,
            error: frame[8] != 0,
            battery_charge: frame[10] as u16,
            base_translation: group(frame, &mut at)?,
            base_orientation: group(frame, &mut at)?,
            base_linear_velocity: group(frame, &mut at)?,
            base_angular_velocity: group(frame, &mut at)?,
            imu_orientation: group(frame, &mut at)?,
            imu_angular_velocity: group(frame, &mut at)?,
            imu_linear_acceleration: group(frame, &mut at)?,
            imu_magnetic_field: group(frame, &mut at)?,
            motor_position: group(frame, &mut at)?,
            motor_velocity: group(frame, &mut at)?,
            motor_torque: group(frame, &mut at)?,
            joint_position: group(frame, &mut at)?,
            joint_velocity: group(frame, &mut at)?,
        };
        if at != frame.len() {
            return Err(INVALID);
        }
        Ok(result)
    }
}

impl Session<'_> {
    /// A status of 11 means that the caller should retry with the same session.
    pub fn poll_joint_state(&mut self) -> Result<JointState<'_>> {
        let profile = self.profile;
        JointState::decode(profile, self.poll_unbounded()?)
    }
    pub fn poll_digit(&mut self) -> Result<DigitObservation> {
        if self.profile != profiles::AGILITY_DIGIT_OBSERVATION {
            return Err(INVALID);
        }
        DigitObservation::decode(self.poll_unbounded()?)
    }
}
