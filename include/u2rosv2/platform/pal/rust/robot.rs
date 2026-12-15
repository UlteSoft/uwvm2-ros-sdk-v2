//! Complete pal Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.pal.v1";
pub const DEFAULT_VERSION: u32 = 3840u32;
pub const DEFAULT_PROFILE_ID: u32 = 3372065317u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 1;
pub const PROFILE_COUNT: usize = 2;
pub const OFFICIAL_RECORD_COUNT: usize = 18;
pub const OFFICIAL_CONSTANT_COUNT: usize = 13;
pub const ROUTE_COUNT: usize = 6;
pub const ROUTE_SAMPLE_COUNT: usize = 6;
pub const FEEDBACK_ROUTE_COUNT: usize = 2;
pub const COMMAND_ROUTE_COUNT: usize = 4;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_PAL_MSGS_0_15_0: u32 = 3372065317u32;
    pub const PROFILE_PAL_MSGS_ROS2_2_0_0: u32 = 3179888030u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE: u32 = 1u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL: i32 = 5i32;
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH: i32 = 4i32;
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM: i32 = 3i32;
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW: i32 = 2i32;
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW: i32 = 1i32;
    pub const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED: i32 = 1i32;
    pub const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND: i32 = -1i32;
    pub const CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE: i32 = 100i32;
    pub const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN: i32 = 0i32;
    pub const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT: i32 = -2i32;
    pub const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION: i32 = -3i32;
    pub const CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE: i32 = 10i32;
    pub const CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF: i32 = 7i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",pal_device_msgs/BatteryState,pal_device_msgs/msg/BatteryState,pal_device_msgs/msg/LedBlinkParams,pal_device_msgs/msg/LedDataArrayParams,pal_device_msgs/srv/TimedColourEffect_Request,pal_device_msgs/srv/TimedColourEffect_Response,play_motion_msgs/action/PlayMotion_Goal,play_motion_msgs/action/PlayMotion_Result,play_motion_msgs/action/PlayMotion_Feedback,pal_interaction_msgs/msg/TtsMark,pal_interaction_msgs/action/Tts_Goal,pal_interaction_msgs/action/Tts_Result,pal_control_msgs/msg/ActuatorCurrentLimit,pal_device_msgs/msg/BumperState,pal_device_msgs/msg/ShutdownAndWakeUpParams,pal_control_msgs/msg/MotionCurrentLimit,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/pal/read,/pal/read,/pal/call,/pal/publish,/pal/call,/pal/publish,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/pal/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/pal/call,/pal/publish,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.pal.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.pal.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 5] = [
    0x03, 0x00, 0x00, 0x87, 0x42
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 5],
    positions: [usize; 2],
    wire_len: usize,
    pub charge_state: i8,
    pub battery_percentage: f32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 5;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 5], wire_len: 0, positions: [0; 2],
            charge_state: 3i8,
            battery_percentage: 67.5f32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 2] = [
            (0, 0),
            (1, 0),
        ];
        let mut bits = [0u64; 2];
        let mut positions = [0usize; 2];
        let mut wire = [0u8; 5];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            charge_state: bits[0] as i8,
            battery_percentage: f32::from_bits(bits[1] as u32),
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 0 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.charge_state.to_le_bytes());
        let at1 = if self.wire_len == 0 { 1 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.battery_percentage.to_le_bytes());
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 5];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 14;
pub const DOMAIN_CONTROL_HZ: u32 = 200u32;
pub const PAL_CHARGE_FULL: i32 = 5;
pub const PAL_CHARGE_HIGH: i32 = 4;
pub const PAL_CHARGE_MEDIUM: i32 = 3;
pub const PAL_CHARGE_LOW: i32 = 2;
pub const PAL_MOTION_STOPPED: i32 = 0;
pub const PAL_MOTION_ACTIVE: i32 = 2;
pub const PAL_GRIPPER_OPEN: i32 = 1;
pub const PAL_TTS_EN: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct PalPlayMotionModeCmd {
    pub motion_preset_code: i32,
    pub skip_planning_bit: i32,
    pub controller_slot_idx: i32,
    pub activate_ctrl_bit: i32,
    pub watchdog_ms: i32,
}
impl PalPlayMotionModeCmd {
    pub const MAGIC: i32 = 1464997889;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            motion_preset_code: 2,
            skip_planning_bit: 0,
            controller_slot_idx: 1,
            activate_ctrl_bit: 1,
            watchdog_ms: 250,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            motion_preset_code: 99,
            skip_planning_bit: 0,
            controller_slot_idx: 1,
            activate_ctrl_bit: 1,
            watchdog_ms: 250,
        }
    }
    pub fn validate(&self) -> bool {
        if self.motion_preset_code < 0 || self.motion_preset_code > 12 { return false; }
        if self.skip_planning_bit < 0 || self.skip_planning_bit > 1 { return false; }
        if self.controller_slot_idx < 0 || self.controller_slot_idx > 7 { return false; }
        if self.activate_ctrl_bit < 0 || self.activate_ctrl_bit > 1 { return false; }
        if self.watchdog_ms < 20 || self.watchdog_ms > 5000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.motion_preset_code);
        wros_write_i32_le(out, 8, self.skip_planning_bit);
        wros_write_i32_le(out, 12, self.controller_slot_idx);
        wros_write_i32_le(out, 16, self.activate_ctrl_bit);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            motion_preset_code: wros_read_i32_le(data, 4),
            skip_planning_bit: wros_read_i32_le(data, 8),
            controller_slot_idx: wros_read_i32_le(data, 12),
            activate_ctrl_bit: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct PalWholeBodyJointCmd {
    pub group_idx: i32,
    pub joint_idx: i32,
    pub torso_lift_mm: i32,
    pub arm_q_mrad: i32,
    pub base_vx_mm_s: i32,
}
impl PalWholeBodyJointCmd {
    pub const MAGIC: i32 = 1464997890;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            group_idx: 1,
            joint_idx: 3,
            torso_lift_mm: 200,
            arm_q_mrad: 650,
            base_vx_mm_s: 300,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            group_idx: 12,
            joint_idx: 3,
            torso_lift_mm: 200,
            arm_q_mrad: 650,
            base_vx_mm_s: 300,
        }
    }
    pub fn validate(&self) -> bool {
        if self.group_idx < 0 || self.group_idx > 3 { return false; }
        if self.joint_idx < 0 || self.joint_idx > 13 { return false; }
        if self.torso_lift_mm < 0 || self.torso_lift_mm > 350 { return false; }
        if self.arm_q_mrad < -2749 || self.arm_q_mrad > 2749 { return false; }
        if self.base_vx_mm_s < -1000 || self.base_vx_mm_s > 1000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.group_idx);
        wros_write_i32_le(out, 8, self.joint_idx);
        wros_write_i32_le(out, 12, self.torso_lift_mm);
        wros_write_i32_le(out, 16, self.arm_q_mrad);
        wros_write_i32_le(out, 20, self.base_vx_mm_s);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            group_idx: wros_read_i32_le(data, 4),
            joint_idx: wros_read_i32_le(data, 8),
            torso_lift_mm: wros_read_i32_le(data, 12),
            arm_q_mrad: wros_read_i32_le(data, 16),
            base_vx_mm_s: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct PalGripperSpeechCmd {
    pub gripper_op_code: i32,
    pub finger_gap_um: i32,
    pub effort_mn: i32,
    pub tts_phrase_id: i32,
    pub head_tilt_mrad: i32,
}
impl PalGripperSpeechCmd {
    pub const MAGIC: i32 = 1464997891;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            gripper_op_code: 1,
            finger_gap_um: 45000,
            effort_mn: 18000,
            tts_phrase_id: 12,
            head_tilt_mrad: -200,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            gripper_op_code: 19,
            finger_gap_um: 45000,
            effort_mn: 18000,
            tts_phrase_id: 12,
            head_tilt_mrad: -200,
        }
    }
    pub fn validate(&self) -> bool {
        if self.gripper_op_code < 0 || self.gripper_op_code > 2 { return false; }
        if self.finger_gap_um < 0 || self.finger_gap_um > 90000 { return false; }
        if self.effort_mn < 500 || self.effort_mn > 45000 { return false; }
        if self.tts_phrase_id < 0 || self.tts_phrase_id > 1024 { return false; }
        if self.head_tilt_mrad < -980 || self.head_tilt_mrad > 790 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.gripper_op_code);
        wros_write_i32_le(out, 8, self.finger_gap_um);
        wros_write_i32_le(out, 12, self.effort_mn);
        wros_write_i32_le(out, 16, self.tts_phrase_id);
        wros_write_i32_le(out, 20, self.head_tilt_mrad);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            gripper_op_code: wros_read_i32_le(data, 4),
            finger_gap_um: wros_read_i32_le(data, 8),
            effort_mn: wros_read_i32_le(data, 12),
            tts_phrase_id: wros_read_i32_le(data, 16),
            head_tilt_mrad: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct PalControllerTelemetry {
    pub charge_level_code: i32,
    pub batt_voltage_mv: i32,
    pub torso_meas_mm: i32,
    pub arm_meas_mrad: i32,
    pub estop_active_bit: i32,
}
impl PalControllerTelemetry {
    pub const MAGIC: i32 = 1464997892;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            charge_level_code: 4,
            batt_voltage_mv: 25200,
            torso_meas_mm: 199,
            arm_meas_mrad: 648,
            estop_active_bit: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            charge_level_code: 88,
            batt_voltage_mv: 25200,
            torso_meas_mm: 199,
            arm_meas_mrad: 648,
            estop_active_bit: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.charge_level_code < 0 || self.charge_level_code > 5 { return false; }
        if self.batt_voltage_mv < 21000 || self.batt_voltage_mv > 29400 { return false; }
        if self.torso_meas_mm < 0 || self.torso_meas_mm > 350 { return false; }
        if self.arm_meas_mrad < -2749 || self.arm_meas_mrad > 2749 { return false; }
        if self.estop_active_bit < 0 || self.estop_active_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.charge_level_code);
        wros_write_i32_le(out, 8, self.batt_voltage_mv);
        wros_write_i32_le(out, 12, self.torso_meas_mm);
        wros_write_i32_le(out, 16, self.arm_meas_mrad);
        wros_write_i32_le(out, 20, self.estop_active_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            charge_level_code: wros_read_i32_le(data, 4),
            batt_voltage_mv: wros_read_i32_le(data, 8),
            torso_meas_mm: wros_read_i32_le(data, 12),
            arm_meas_mrad: wros_read_i32_le(data, 16),
            estop_active_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct PalMotionManagerClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl PalMotionManagerClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn execute_play_motion_preset_io(&mut self, cmd: &PalPlayMotionModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn execute_play_motion_preset(&mut self, cmd: &PalPlayMotionModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.execute_play_motion_preset_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct PalWholeBodyTrajClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl PalWholeBodyTrajClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_torso_and_arm_goal_io(&mut self, cmd: &PalWholeBodyJointCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_torso_and_arm_goal(&mut self, cmd: &PalWholeBodyJointCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_torso_and_arm_goal_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct PalGripperTtsClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl PalGripperTtsClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn command_gripper_and_tts_io(&mut self, cmd: &PalGripperSpeechCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn command_gripper_and_tts(&mut self, cmd: &PalGripperSpeechCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_gripper_and_tts_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct PalDiagnosticsClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl PalDiagnosticsClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_battery_and_diagnostics_io(&mut self, cmd: &PalControllerTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_battery_and_diagnostics(&mut self, cmd: &PalControllerTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_battery_and_diagnostics_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene_motor.xml";
pub const MUJOCO_JOINT: &str = "arm_1_joint";
pub const MUJOCO_ACTUATOR: &str = "arm_1_joint_motor";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 29;
pub const MUJOCO_NV: usize = 28;
pub const MUJOCO_NU: usize = 14;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 2;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
