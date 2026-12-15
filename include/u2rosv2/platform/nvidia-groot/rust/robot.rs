//! Complete nvidia-groot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
pub const DEFAULT_VERSION: u32 = 65536u32;
pub const DEFAULT_PROFILE_ID: u32 = 3366076661u32;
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
    pub const PROFILE_GROOT_1_0_0: u32 = 3366076661u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_DROID_OBSERVATION_STATE: u32 = 1u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_GR00T_EMBODIMENTTAG_GR1: i32 = 1i32;
    pub const CONST_GR00T_EMBODIMENTTAG_OXE_DROID: i32 = 2i32;
    pub const CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT: i32 = 31i32;
    pub const CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON: i32 = 16i32;
    pub const CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST: i32 = 4i32;
    pub const CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES: i32 = 68i32;
    pub const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE: i32 = 1i32;
    pub const CONST_GR00T_ACTIONCHUNK_MAX_DOF: i32 = 32i32;
    pub const CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID: i32 = 24i32;
    pub const CONST_GR00T_EMBODIMENTTAG_UNITREE_G1: i32 = 28i32;
    pub const CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS: i32 = 16i32;
    pub const CONST_GR00T_POLICYMETADATA_INFERENCE_HZ: i32 = 50i32;
    pub const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE: i32 = 0i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/nvidia_groot/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/nvidia_groot/publish,/nvidia_groot/call,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.nvidia-groot.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.nvidia-groot.v1")]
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
pub const SAMPLE_FRAME: [u8; 68] = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 68],
    positions: [usize; 3],
    wire_len: usize,
    pub eef_9d: f32,
    pub gripper_position: f32,
    pub joint_position: f32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 68;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 68], wire_len: 0, positions: [0; 3],
            eef_9d: 0.125f32,
            gripper_position: 0.75f32,
            joint_position: -0.25f32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 3] = [
            (0, 1),
            (1, 0),
            (2, 1),
        ];
        let mut bits = [0u64; 3];
        let mut positions = [0usize; 3];
        let mut wire = [0u8; 68];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            eef_9d: f32::from_bits(bits[0] as u32),
            gripper_position: f32::from_bits(bits[1] as u32),
            joint_position: f32::from_bits(bits[2] as u32),
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.eef_9d.to_le_bytes());
        let at1 = if self.wire_len == 0 { 36 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.gripper_position.to_le_bytes());
        let at2 = if self.wire_len == 0 { 44 } else { self.positions[2] };
        out[at2..at2 + 4].copy_from_slice(&self.joint_position.to_le_bytes());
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
        let mut raw = [0u8; 68];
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

pub const DOMAIN_DOF: usize = 16;
pub const DOMAIN_CONTROL_HZ: u32 = 100u32;
pub const GROOT_POLICY_IDLE: i32 = 0;
pub const GROOT_POLICY_WARMUP: i32 = 1;
pub const GROOT_POLICY_INFER: i32 = 2;
pub const GROOT_EMBODIMENT_GR1: i32 = 1;
pub const GROOT_EMBODIMENT_FRANKA: i32 = 2;
pub const GROOT_DIFFUSION_STEPS_4: i32 = 4;
pub const GROOT_CHUNK_READY: i32 = 1;
pub const GROOT_SAFETY_CLAMP_ON: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct GrootPolicyConfigCmd {
    pub policy_mode_code: i32,
    pub embodiment_id: i32,
    pub denoising_steps: i32,
    pub action_horizon: i32,
    pub safety_clamp_bit: i32,
}
impl GrootPolicyConfigCmd {
    pub const MAGIC: i32 = 1464997121;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            policy_mode_code: 2,
            embodiment_id: 1,
            denoising_steps: 4,
            action_horizon: 16,
            safety_clamp_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            policy_mode_code: 77,
            embodiment_id: 1,
            denoising_steps: 4,
            action_horizon: 16,
            safety_clamp_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.policy_mode_code < 0 || self.policy_mode_code > 3 { return false; }
        if self.embodiment_id < 1 || self.embodiment_id > 16 { return false; }
        if self.denoising_steps < 1 || self.denoising_steps > 16 { return false; }
        if self.action_horizon < 1 || self.action_horizon > 32 { return false; }
        if self.safety_clamp_bit < 0 || self.safety_clamp_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.policy_mode_code);
        wros_write_i32_le(out, 8, self.embodiment_id);
        wros_write_i32_le(out, 12, self.denoising_steps);
        wros_write_i32_le(out, 16, self.action_horizon);
        wros_write_i32_le(out, 20, self.safety_clamp_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            policy_mode_code: wros_read_i32_le(data, 4),
            embodiment_id: wros_read_i32_le(data, 8),
            denoising_steps: wros_read_i32_le(data, 12),
            action_horizon: wros_read_i32_le(data, 16),
            safety_clamp_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct GrootActionChunkCmd {
    pub horizon_step_idx: i32,
    pub dof_channel_idx: i32,
    pub delta_q_mrad: i32,
    pub eef_vel_mm_s: i32,
    pub confidence_permille: i32,
}
impl GrootActionChunkCmd {
    pub const MAGIC: i32 = 1464997122;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            horizon_step_idx: 0,
            dof_channel_idx: 2,
            delta_q_mrad: 85,
            eef_vel_mm_s: 220,
            confidence_permille: 940,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            horizon_step_idx: 64,
            dof_channel_idx: 2,
            delta_q_mrad: 85,
            eef_vel_mm_s: 220,
            confidence_permille: 940,
        }
    }
    pub fn validate(&self) -> bool {
        if self.horizon_step_idx < 0 || self.horizon_step_idx > 15 { return false; }
        if self.dof_channel_idx < 0 || self.dof_channel_idx > 15 { return false; }
        if self.delta_q_mrad < -500 || self.delta_q_mrad > 500 { return false; }
        if self.eef_vel_mm_s < -800 || self.eef_vel_mm_s > 800 { return false; }
        if self.confidence_permille < 100 || self.confidence_permille > 1000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.horizon_step_idx);
        wros_write_i32_le(out, 8, self.dof_channel_idx);
        wros_write_i32_le(out, 12, self.delta_q_mrad);
        wros_write_i32_le(out, 16, self.eef_vel_mm_s);
        wros_write_i32_le(out, 20, self.confidence_permille);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            horizon_step_idx: wros_read_i32_le(data, 4),
            dof_channel_idx: wros_read_i32_le(data, 8),
            delta_q_mrad: wros_read_i32_le(data, 12),
            eef_vel_mm_s: wros_read_i32_le(data, 16),
            confidence_permille: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct GrootObservationTokenCmd {
    pub camera_rig_mask: i32,
    pub img_width_px: i32,
    pub img_height_px: i32,
    pub proprio_dim: i32,
    pub prompt_hash_id: i32,
}
impl GrootObservationTokenCmd {
    pub const MAGIC: i32 = 1464997123;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            camera_rig_mask: 3,
            img_width_px: 224,
            img_height_px: 224,
            proprio_dim: 17,
            prompt_hash_id: 4201,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            camera_rig_mask: 128,
            img_width_px: 224,
            img_height_px: 224,
            proprio_dim: 17,
            prompt_hash_id: 4201,
        }
    }
    pub fn validate(&self) -> bool {
        if self.camera_rig_mask < 1 || self.camera_rig_mask > 15 { return false; }
        if self.img_width_px < 64 || self.img_width_px > 1280 { return false; }
        if self.img_height_px < 64 || self.img_height_px > 720 { return false; }
        if self.proprio_dim < 7 || self.proprio_dim > 64 { return false; }
        if self.prompt_hash_id < 1 || self.prompt_hash_id > 999999 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.camera_rig_mask);
        wros_write_i32_le(out, 8, self.img_width_px);
        wros_write_i32_le(out, 12, self.img_height_px);
        wros_write_i32_le(out, 16, self.proprio_dim);
        wros_write_i32_le(out, 20, self.prompt_hash_id);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            camera_rig_mask: wros_read_i32_le(data, 4),
            img_width_px: wros_read_i32_le(data, 8),
            img_height_px: wros_read_i32_le(data, 12),
            proprio_dim: wros_read_i32_le(data, 16),
            prompt_hash_id: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct GrootInferenceTelemetry {
    pub policy_state_code: i32,
    pub infer_latency_us: i32,
    pub active_horizon_len: i32,
    pub proprio_q_mrad: i32,
    pub clamp_triggered_bit: i32,
}
impl GrootInferenceTelemetry {
    pub const MAGIC: i32 = 1464997124;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            policy_state_code: 2,
            infer_latency_us: 14500,
            active_horizon_len: 16,
            proprio_q_mrad: 410,
            clamp_triggered_bit: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            policy_state_code: 66,
            infer_latency_us: 14500,
            active_horizon_len: 16,
            proprio_q_mrad: 410,
            clamp_triggered_bit: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.policy_state_code < 0 || self.policy_state_code > 3 { return false; }
        if self.infer_latency_us < 100 || self.infer_latency_us > 100000 { return false; }
        if self.active_horizon_len < 1 || self.active_horizon_len > 32 { return false; }
        if self.proprio_q_mrad < -3142 || self.proprio_q_mrad > 3142 { return false; }
        if self.clamp_triggered_bit < 0 || self.clamp_triggered_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.policy_state_code);
        wros_write_i32_le(out, 8, self.infer_latency_us);
        wros_write_i32_le(out, 12, self.active_horizon_len);
        wros_write_i32_le(out, 16, self.proprio_q_mrad);
        wros_write_i32_le(out, 20, self.clamp_triggered_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            policy_state_code: wros_read_i32_le(data, 4),
            infer_latency_us: wros_read_i32_le(data, 8),
            active_horizon_len: wros_read_i32_le(data, 12),
            proprio_q_mrad: wros_read_i32_le(data, 16),
            clamp_triggered_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct GrootPolicyLifecycleClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl GrootPolicyLifecycleClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn load_and_warmup_policy_io(&mut self, cmd: &GrootPolicyConfigCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn load_and_warmup_policy(&mut self, cmd: &GrootPolicyConfigCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.load_and_warmup_policy_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct GrootActionChunkClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl GrootActionChunkClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn validate_and_dispatch_action_chunk_io(&mut self, cmd: &GrootActionChunkCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn validate_and_dispatch_action_chunk(&mut self, cmd: &GrootActionChunkCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.validate_and_dispatch_action_chunk_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct GrootObservationTokenClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl GrootObservationTokenClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn encode_multi_modal_observation_io(&mut self, cmd: &GrootObservationTokenCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn encode_multi_modal_observation(&mut self, cmd: &GrootObservationTokenCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.encode_multi_modal_observation_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct GrootInferenceTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl GrootInferenceTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn monitor_policy_latency_io(&mut self, cmd: &GrootInferenceTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn monitor_policy_latency(&mut self, cmd: &GrootInferenceTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.monitor_policy_latency_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",gr00t.model.policy,gr00t.eval.service,DROID,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "left_hip_pitch_joint";
pub const MUJOCO_ACTUATOR: &str = "left_hip_pitch_joint";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 36;
pub const MUJOCO_NV: usize = 35;
pub const MUJOCO_NU: usize = 29;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -7201;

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
