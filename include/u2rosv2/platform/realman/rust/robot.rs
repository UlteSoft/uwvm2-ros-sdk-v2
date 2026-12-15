//! Complete realman Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.realman.v1";
pub const DEFAULT_VERSION: u32 = 131584u32;
pub const DEFAULT_PROFILE_ID: u32 = 1788676199u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 1;
pub const PROFILE_COUNT: usize = 1;
pub const OFFICIAL_RECORD_COUNT: usize = 18;
pub const OFFICIAL_CONSTANT_COUNT: usize = 13;
pub const ROUTE_COUNT: usize = 3;
pub const ROUTE_SAMPLE_COUNT: usize = 3;
pub const FEEDBACK_ROUTE_COUNT: usize = 1;
pub const COMMAND_ROUTE_COUNT: usize = 2;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_RM_ROS2_2_2_0: u32 = 1788676199u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE: u32 = 1u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65: i32 = 6i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75: i32 = 7i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT: i32 = 100i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE: i32 = 350i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN: i32 = 1i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP: i32 = 2i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2: i32 = 2i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT: i32 = 1i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT: i32 = 20i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED: i32 = 500i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5: i32 = 5i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10: i32 = 10i32;
    pub const CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP: i32 = 0i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/realman/read,/realman/call,/realman/publish,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/realman/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/realman/call,/realman/publish,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.realman.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.realman.v1")]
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
pub const SAMPLE_FRAME: [u8; 13] = [
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x02
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 2048],
    positions: [usize; 2],
    wire_len: usize,
    pub joint_error: u16,
    pub dof: u8,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 13;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 2048], wire_len: 0, positions: [0; 2],
            joint_error: 258u16,
            dof: 2u8,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 2] = [
            (0, 1),
            (1, 0),
        ];
        let mut bits = [0u64; 2];
        let mut positions = [0usize; 2];
        let mut wire = [0u8; 2048];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            joint_error: bits[0] as u16,
            dof: bits[1] as u8,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 10 } else { self.positions[0] };
        out[at0..at0 + 2].copy_from_slice(&self.joint_error.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 2].reverse(); }
        let at1 = if self.wire_len == 0 { 12 } else { self.positions[1] };
        out[at1..at1 + 1].copy_from_slice(&self.dof.to_le_bytes());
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
        let mut raw = [0u8; 2048];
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

pub const DOMAIN_DOF: usize = 7;
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const REALMAN_ARM_DISABLED: i32 = 0;
pub const REALMAN_ARM_ENABLED: i32 = 1;
pub const REALMAN_MOVE_JOINT: i32 = 1;
pub const REALMAN_MOVE_CANFD: i32 = 2;
pub const REALMAN_GRIPPER_RELEASE: i32 = 0;
pub const REALMAN_GRIPPER_PICK: i32 = 1;
pub const REALMAN_COLLISION_STAGE_2: i32 = 2;
pub const REALMAN_ERR_NONE: i32 = 0;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct RealmanArmEnableCmd {
    pub arm_enable_bit: i32,
    pub clear_err_bit: i32,
    pub collision_stage: i32,
    pub work_frame_idx: i32,
    pub tool_frame_idx: i32,
}
impl RealmanArmEnableCmd {
    pub const MAGIC: i32 = 1464998145;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            arm_enable_bit: 1,
            clear_err_bit: 1,
            collision_stage: 3,
            work_frame_idx: 0,
            tool_frame_idx: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            arm_enable_bit: 8,
            clear_err_bit: 1,
            collision_stage: 3,
            work_frame_idx: 0,
            tool_frame_idx: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.arm_enable_bit < 0 || self.arm_enable_bit > 1 { return false; }
        if self.clear_err_bit < 0 || self.clear_err_bit > 1 { return false; }
        if self.collision_stage < 0 || self.collision_stage > 8 { return false; }
        if self.work_frame_idx < 0 || self.work_frame_idx > 10 { return false; }
        if self.tool_frame_idx < 0 || self.tool_frame_idx > 10 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.arm_enable_bit);
        wros_write_i32_le(out, 8, self.clear_err_bit);
        wros_write_i32_le(out, 12, self.collision_stage);
        wros_write_i32_le(out, 16, self.work_frame_idx);
        wros_write_i32_le(out, 20, self.tool_frame_idx);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            arm_enable_bit: wros_read_i32_le(data, 4),
            clear_err_bit: wros_read_i32_le(data, 8),
            collision_stage: wros_read_i32_le(data, 12),
            work_frame_idx: wros_read_i32_le(data, 16),
            tool_frame_idx: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct RealmanMoveJServoCmd {
    pub cmd_kind_code: i32,
    pub joint_idx: i32,
    pub angle_mdeg: i32,
    pub speed_pct: i32,
    pub follow_flag_bit: i32,
}
impl RealmanMoveJServoCmd {
    pub const MAGIC: i32 = 1464998146;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            cmd_kind_code: 2,
            joint_idx: 2,
            angle_mdeg: 45000,
            speed_pct: 40,
            follow_flag_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            cmd_kind_code: 18,
            joint_idx: 2,
            angle_mdeg: 45000,
            speed_pct: 40,
            follow_flag_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.cmd_kind_code < 1 || self.cmd_kind_code > 3 { return false; }
        if self.joint_idx < 0 || self.joint_idx > 6 { return false; }
        if self.angle_mdeg < -360000 || self.angle_mdeg > 360000 { return false; }
        if self.speed_pct < 1 || self.speed_pct > 100 { return false; }
        if self.follow_flag_bit < 0 || self.follow_flag_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.cmd_kind_code);
        wros_write_i32_le(out, 8, self.joint_idx);
        wros_write_i32_le(out, 12, self.angle_mdeg);
        wros_write_i32_le(out, 16, self.speed_pct);
        wros_write_i32_le(out, 20, self.follow_flag_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            cmd_kind_code: wros_read_i32_le(data, 4),
            joint_idx: wros_read_i32_le(data, 8),
            angle_mdeg: wros_read_i32_le(data, 12),
            speed_pct: wros_read_i32_le(data, 16),
            follow_flag_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct RealmanForceGripperCmd {
    pub effector_op_code: i32,
    pub gripper_speed_u16: i32,
    pub gripper_force_u16: i32,
    pub force_zero_bit: i32,
    pub hand_posture_idx: i32,
}
impl RealmanForceGripperCmd {
    pub const MAGIC: i32 = 1464998147;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            effector_op_code: 1,
            gripper_speed_u16: 500,
            gripper_force_u16: 350,
            force_zero_bit: 1,
            hand_posture_idx: 2,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            effector_op_code: 15,
            gripper_speed_u16: 500,
            gripper_force_u16: 350,
            force_zero_bit: 1,
            hand_posture_idx: 2,
        }
    }
    pub fn validate(&self) -> bool {
        if self.effector_op_code < 0 || self.effector_op_code > 3 { return false; }
        if self.gripper_speed_u16 < 1 || self.gripper_speed_u16 > 1000 { return false; }
        if self.gripper_force_u16 < 50 || self.gripper_force_u16 > 1000 { return false; }
        if self.force_zero_bit < 0 || self.force_zero_bit > 1 { return false; }
        if self.hand_posture_idx < 0 || self.hand_posture_idx > 40 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.effector_op_code);
        wros_write_i32_le(out, 8, self.gripper_speed_u16);
        wros_write_i32_le(out, 12, self.gripper_force_u16);
        wros_write_i32_le(out, 16, self.force_zero_bit);
        wros_write_i32_le(out, 20, self.hand_posture_idx);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            effector_op_code: wros_read_i32_le(data, 4),
            gripper_speed_u16: wros_read_i32_le(data, 8),
            gripper_force_u16: wros_read_i32_le(data, 12),
            force_zero_bit: wros_read_i32_le(data, 16),
            hand_posture_idx: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct RealmanArmTelemetry {
    pub arm_err_code: i32,
    pub joint_err_mask: i32,
    pub meas_angle_mdeg: i32,
    pub joint_current_ma: i32,
    pub force_fz_mn: i32,
}
impl RealmanArmTelemetry {
    pub const MAGIC: i32 = 1464998148;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            arm_err_code: 0,
            joint_err_mask: 0,
            meas_angle_mdeg: 44990,
            joint_current_ma: 1600,
            force_fz_mn: 2400,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            arm_err_code: 99999,
            joint_err_mask: 0,
            meas_angle_mdeg: 44990,
            joint_current_ma: 1600,
            force_fz_mn: 2400,
        }
    }
    pub fn validate(&self) -> bool {
        if self.arm_err_code < 0 || self.arm_err_code > 65535 { return false; }
        if self.joint_err_mask < 0 || self.joint_err_mask > 255 { return false; }
        if self.meas_angle_mdeg < -360000 || self.meas_angle_mdeg > 360000 { return false; }
        if self.joint_current_ma < -20000 || self.joint_current_ma > 20000 { return false; }
        if self.force_fz_mn < -200000 || self.force_fz_mn > 200000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.arm_err_code);
        wros_write_i32_le(out, 8, self.joint_err_mask);
        wros_write_i32_le(out, 12, self.meas_angle_mdeg);
        wros_write_i32_le(out, 16, self.joint_current_ma);
        wros_write_i32_le(out, 20, self.force_fz_mn);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            arm_err_code: wros_read_i32_le(data, 4),
            joint_err_mask: wros_read_i32_le(data, 8),
            meas_angle_mdeg: wros_read_i32_le(data, 12),
            joint_current_ma: wros_read_i32_le(data, 16),
            force_fz_mn: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct RealmanArmStateClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl RealmanArmStateClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_arm_power_and_collision_io(&mut self, cmd: &RealmanArmEnableCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_arm_power_and_collision(&mut self, cmd: &RealmanArmEnableCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_arm_power_and_collision_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct RealmanCanfdMoveClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl RealmanCanfdMoveClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_movej_canfd_io(&mut self, cmd: &RealmanMoveJServoCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_movej_canfd(&mut self, cmd: &RealmanMoveJServoCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_movej_canfd_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct RealmanForceGripperClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl RealmanForceGripperClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn pick_gripper_and_zero_force_io(&mut self, cmd: &RealmanForceGripperCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn pick_gripper_and_zero_force(&mut self, cmd: &RealmanForceGripperCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.pick_gripper_and_zero_force_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct RealmanRealtimeTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl RealmanRealtimeTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_joint_error_and_state_io(&mut self, cmd: &RealmanArmTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_joint_error_and_state(&mut self, cmd: &RealmanArmTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_joint_error_and_state_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",rm_ros_interfaces,rm_driver,rm_control,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "urdf/rm_65.urdf";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "";
pub const MUJOCO_ACTUATION: &str = "urdf-joint-effort";
pub const MUJOCO_NQ: usize = 6;
pub const MUJOCO_NV: usize = 6;
pub const MUJOCO_NU: usize = 0;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 42;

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
