//! Complete unitree Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.unitree.v1";
pub const DEFAULT_VERSION: u32 = 131072u32;
pub const DEFAULT_PROFILE_ID: u32 = 3146355910u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 3;
pub const PROFILE_COUNT: usize = 1;
pub const OFFICIAL_RECORD_COUNT: usize = 43;
pub const OFFICIAL_CONSTANT_COUNT: usize = 12;
pub const ROUTE_COUNT: usize = 3;
pub const ROUTE_SAMPLE_COUNT: usize = 3;
pub const FEEDBACK_ROUTE_COUNT: usize = 1;
pub const COMMAND_ROUTE_COUNT: usize = 2;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_UNITREE_ROS2_2_0_0: u32 = 3146355910u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_UNITREE_GO_BMSSTATE: u32 = 1u32;
    pub const WIRE_TYPE_UNITREE_GO_IMUSTATE: u32 = 2u32;
    pub const WIRE_TYPE_UNITREE_GO_AUXFLOAT32: u32 = 3u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES: i32 = 1054i32;
    pub const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES: i32 = 44i32;
    pub const CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT: i32 = 20i32;
    pub const CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES: i32 = 1987i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP: i32 = 1001i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND: i32 = 1002i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP: i32 = 1004i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN: i32 = 1005i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE: i32 = 1008i32;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT: i32 = 1009i32;
    pub const CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT: i32 = 20i32;
    pub const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT: i32 = 8i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/unitree/read,/unitree/call,/unitree/publish,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/unitree/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/unitree/call,/unitree/publish,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.unitree.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.unitree.v1")]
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
pub const SAMPLE_FRAME: [u8; 48] = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 51],
    positions: [usize; 4],
    wire_len: usize,
    pub soc: u8,
    pub current: i32,
    pub cycle: u16,
    pub cell_vol: u16,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 48;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 51], wire_len: 0, positions: [0; 4],
            soc: 85u8,
            current: -1250i32,
            cycle: 42u16,
            cell_vol: 3980u16,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (3, 0),
            (4, 0),
            (5, 0),
            (8, 1),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 51];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            soc: bits[0] as u8,
            current: bits[1] as i32,
            cycle: bits[2] as u16,
            cell_vol: bits[3] as u16,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 7 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.soc.to_le_bytes());
        let at1 = if self.wire_len == 0 { 8 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.current.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 4].reverse(); }
        let at2 = if self.wire_len == 0 { 12 } else { self.positions[2] };
        out[at2..at2 + 2].copy_from_slice(&self.cycle.to_le_bytes());
        if frame[1] == 0 { out[at2..at2 + 2].reverse(); }
        let at3 = if self.wire_len == 0 { 20 } else { self.positions[3] };
        out[at3..at3 + 2].copy_from_slice(&self.cell_vol.to_le_bytes());
        if frame[1] == 0 { out[at3..at3 + 2].reverse(); }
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
        let mut raw = [0u8; 51];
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

pub const DOMAIN_DOF: usize = 20;
pub const DOMAIN_CONTROL_HZ: u32 = 1000u32;
pub const UNITREE_SPORT_DAMP: i32 = 1001;
pub const UNITREE_SPORT_BALANCE_STAND: i32 = 1002;
pub const UNITREE_SPORT_STAND_UP: i32 = 1004;
pub const UNITREE_SPORT_SIT: i32 = 1009;
pub const UNITREE_SPORT_SPEED_LEVEL: i32 = 1015;
pub const UNITREE_MOTOR_POS_STOP: i32 = 21460000;
pub const UNITREE_VUI_GREEN: i32 = 2;
pub const UNITREE_BMS_ACTIVE: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UnitreeSportModeCmd {
    pub sport_api_id: i32,
    pub speed_level: i32,
    pub vx_mm_s: i32,
    pub vy_mm_s: i32,
    pub vyaw_mrad_s: i32,
}
impl UnitreeSportModeCmd {
    pub const MAGIC: i32 = 1465000193;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            sport_api_id: 1004,
            speed_level: 1,
            vx_mm_s: 800,
            vy_mm_s: 0,
            vyaw_mrad_s: 500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            sport_api_id: 9999,
            speed_level: 1,
            vx_mm_s: 800,
            vy_mm_s: 0,
            vyaw_mrad_s: 500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.sport_api_id < 1001 || self.sport_api_id > 1050 { return false; }
        if self.speed_level < -1 || self.speed_level > 1 { return false; }
        if self.vx_mm_s < -2500 || self.vx_mm_s > 3500 { return false; }
        if self.vy_mm_s < -1500 || self.vy_mm_s > 1500 { return false; }
        if self.vyaw_mrad_s < -4000 || self.vyaw_mrad_s > 4000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.sport_api_id);
        wros_write_i32_le(out, 8, self.speed_level);
        wros_write_i32_le(out, 12, self.vx_mm_s);
        wros_write_i32_le(out, 16, self.vy_mm_s);
        wros_write_i32_le(out, 20, self.vyaw_mrad_s);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            sport_api_id: wros_read_i32_le(data, 4),
            speed_level: wros_read_i32_le(data, 8),
            vx_mm_s: wros_read_i32_le(data, 12),
            vy_mm_s: wros_read_i32_le(data, 16),
            vyaw_mrad_s: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UnitreeLowMotorCmd {
    pub motor_index: i32,
    pub q_mrad: i32,
    pub dq_mrad_s: i32,
    pub tau_mnm: i32,
    pub kp_milli: i32,
}
impl UnitreeLowMotorCmd {
    pub const MAGIC: i32 = 1465000194;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            motor_index: 0,
            q_mrad: 125,
            dq_mrad_s: 600,
            tau_mnm: 3200,
            kp_milli: 20000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            motor_index: 48,
            q_mrad: 125,
            dq_mrad_s: 600,
            tau_mnm: 3200,
            kp_milli: 20000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.motor_index < 0 || self.motor_index > 19 { return false; }
        if self.q_mrad < -3142 || self.q_mrad > 3142 { return false; }
        if self.dq_mrad_s < -12000 || self.dq_mrad_s > 12000 { return false; }
        if self.tau_mnm < -45000 || self.tau_mnm > 45000 { return false; }
        if self.kp_milli < 0 || self.kp_milli > 200000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.motor_index);
        wros_write_i32_le(out, 8, self.q_mrad);
        wros_write_i32_le(out, 12, self.dq_mrad_s);
        wros_write_i32_le(out, 16, self.tau_mnm);
        wros_write_i32_le(out, 20, self.kp_milli);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            motor_index: wros_read_i32_le(data, 4),
            q_mrad: wros_read_i32_le(data, 8),
            dq_mrad_s: wros_read_i32_le(data, 12),
            tau_mnm: wros_read_i32_le(data, 16),
            kp_milli: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UnitreeVuiAvoidCmd {
    pub vui_volume_lvl: i32,
    pub led_brightness: i32,
    pub led_color_code: i32,
    pub avoid_enable_bit: i32,
    pub radar_freq_hz: i32,
}
impl UnitreeVuiAvoidCmd {
    pub const MAGIC: i32 = 1465000195;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            vui_volume_lvl: 6,
            led_brightness: 8,
            led_color_code: 2,
            avoid_enable_bit: 1,
            radar_freq_hz: 15,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            vui_volume_lvl: 42,
            led_brightness: 8,
            led_color_code: 2,
            avoid_enable_bit: 1,
            radar_freq_hz: 15,
        }
    }
    pub fn validate(&self) -> bool {
        if self.vui_volume_lvl < 0 || self.vui_volume_lvl > 10 { return false; }
        if self.led_brightness < 0 || self.led_brightness > 10 { return false; }
        if self.led_color_code < 0 || self.led_color_code > 6 { return false; }
        if self.avoid_enable_bit < 0 || self.avoid_enable_bit > 1 { return false; }
        if self.radar_freq_hz < 5 || self.radar_freq_hz > 30 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.vui_volume_lvl);
        wros_write_i32_le(out, 8, self.led_brightness);
        wros_write_i32_le(out, 12, self.led_color_code);
        wros_write_i32_le(out, 16, self.avoid_enable_bit);
        wros_write_i32_le(out, 20, self.radar_freq_hz);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            vui_volume_lvl: wros_read_i32_le(data, 4),
            led_brightness: wros_read_i32_le(data, 8),
            led_color_code: wros_read_i32_le(data, 12),
            avoid_enable_bit: wros_read_i32_le(data, 16),
            radar_freq_hz: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UnitreeBmsSportTelemetry {
    pub bms_soc_pct: i32,
    pub bms_current_ma: i32,
    pub bms_cycle_cnt: i32,
    pub cell_temp_c: i32,
    pub tick_ms: i32,
}
impl UnitreeBmsSportTelemetry {
    pub const MAGIC: i32 = 1465000196;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            bms_soc_pct: 92,
            bms_current_ma: -4200,
            bms_cycle_cnt: 38,
            cell_temp_c: 29,
            tick_ms: 41347,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            bms_soc_pct: 180,
            bms_current_ma: -4200,
            bms_cycle_cnt: 38,
            cell_temp_c: 29,
            tick_ms: 41347,
        }
    }
    pub fn validate(&self) -> bool {
        if self.bms_soc_pct < 0 || self.bms_soc_pct > 100 { return false; }
        if self.bms_current_ma < -60000 || self.bms_current_ma > 60000 { return false; }
        if self.bms_cycle_cnt < 0 || self.bms_cycle_cnt > 5000 { return false; }
        if self.cell_temp_c < -20 || self.cell_temp_c > 80 { return false; }
        if self.tick_ms < 0 || self.tick_ms > 10000000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.bms_soc_pct);
        wros_write_i32_le(out, 8, self.bms_current_ma);
        wros_write_i32_le(out, 12, self.bms_cycle_cnt);
        wros_write_i32_le(out, 16, self.cell_temp_c);
        wros_write_i32_le(out, 20, self.tick_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            bms_soc_pct: wros_read_i32_le(data, 4),
            bms_current_ma: wros_read_i32_le(data, 8),
            bms_cycle_cnt: wros_read_i32_le(data, 12),
            cell_temp_c: wros_read_i32_le(data, 16),
            tick_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UnitreeSportClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UnitreeSportClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn call_sport_api_command_io(&mut self, cmd: &UnitreeSportModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn call_sport_api_command(&mut self, cmd: &UnitreeSportModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.call_sport_api_command_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UnitreeLowLevelMotorClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UnitreeLowLevelMotorClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn publish_low_cmd_motor_io(&mut self, cmd: &UnitreeLowMotorCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn publish_low_cmd_motor(&mut self, cmd: &UnitreeLowMotorCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.publish_low_cmd_motor_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UnitreeVuiObstacleClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UnitreeVuiObstacleClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn configure_vui_and_avoidance_io(&mut self, cmd: &UnitreeVuiAvoidCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn configure_vui_and_avoidance(&mut self, cmd: &UnitreeVuiAvoidCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.configure_vui_and_avoidance_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UnitreeBmsTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UnitreeBmsTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_bms_and_sport_state_io(&mut self, cmd: &UnitreeBmsSportTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_bms_and_sport_state(&mut self, cmd: &UnitreeBmsSportTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_bms_and_sport_state_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",unitree_api,unitree_go,unitree_hg,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "FR_hip_joint";
pub const MUJOCO_ACTUATOR: &str = "FR_hip";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 19;
pub const MUJOCO_NV: usize = 18;
pub const MUJOCO_NU: usize = 12;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -62561;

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
