//! Complete wasi Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.wasi.v1";
pub const DEFAULT_VERSION: u32 = 256u32;
pub const DEFAULT_PROFILE_ID: u32 = 127807053u32;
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
pub const NATIVE_METHOD_COUNT: usize = 18;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_WASIP1_0_1_0: u32 = 127807053u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_WASI_FDSTAT_T: u32 = 1u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN: i32 = 0i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE: i32 = 1i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE: i32 = 2i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY: i32 = 3i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE: i32 = 4i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM: i32 = 5i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM: i32 = 6i32;
    pub const CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK: i32 = 7i32;
    pub const CONST_WASI_FDSTAT_T_FDFLAG_APPEND: i32 = 1i32;
    pub const CONST_WASI_FDSTAT_T_FDFLAG_DSYNC: i32 = 2i32;
    pub const CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK: i32 = 4i32;
    pub const CONST_WASI_FDSTAT_T_FDFLAG_RSYNC: i32 = 8i32;
    pub const CONST_WASI_FDSTAT_T_FDFLAG_SYNC: i32 = 16i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/wasi/read,/wasi/publish,/wasi/call,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/wasi/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/wasi/publish,/wasi/call,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.wasi.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.wasi.v1")]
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
pub const SAMPLE_FRAME: [u8; 24] = [
    0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 24],
    positions: [usize; 4],
    wire_len: usize,
    pub fs_filetype: u8,
    pub fs_flags: u16,
    pub fs_rights_base: u64,
    pub fs_rights_inheriting: u64,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 24;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 24], wire_len: 0, positions: [0; 4],
            fs_filetype: 4u8,
            fs_flags: 1u16,
            fs_rights_base: 66u64,
            fs_rights_inheriting: 4294967297u64,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (0, 0),
            (2, 0),
            (4, 0),
            (5, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 24];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            fs_filetype: bits[0] as u8,
            fs_flags: bits[1] as u16,
            fs_rights_base: bits[2],
            fs_rights_inheriting: bits[3],
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 0 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.fs_filetype.to_le_bytes());
        let at1 = if self.wire_len == 0 { 2 } else { self.positions[1] };
        out[at1..at1 + 2].copy_from_slice(&self.fs_flags.to_le_bytes());
        let at2 = if self.wire_len == 0 { 8 } else { self.positions[2] };
        out[at2..at2 + 8].copy_from_slice(&self.fs_rights_base.to_le_bytes());
        let at3 = if self.wire_len == 0 { 16 } else { self.positions[3] };
        out[at3..at3 + 8].copy_from_slice(&self.fs_rights_inheriting.to_le_bytes());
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
        let mut raw = [0u8; 24];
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

pub const DOMAIN_DOF: usize = 8;
pub const DOMAIN_CONTROL_HZ: u32 = 1000u32;
pub const WASI_RIGHT_FD_READ: i32 = 2;
pub const WASI_RIGHT_FD_SEEK: i32 = 4;
pub const WASI_RIGHT_FD_WRITE: i32 = 64;
pub const WASI_RIGHT_PATH_OPEN: i32 = 8192;
pub const WASI_CLOCK_REALTIME: i32 = 0;
pub const WASI_CLOCK_MONOTONIC: i32 = 1;
pub const WASI_EVENT_CLOCK: i32 = 0;
pub const WASI_ERRNO_SUCCESS: i32 = 0;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct WasiRightsModeCmd {
    pub fd_num: i32,
    pub filetype_code: i32,
    pub fdflags_mask: i32,
    pub rights_base_mask: i32,
    pub noinherit_env_bit: i32,
}
impl WasiRightsModeCmd {
    pub const MAGIC: i32 = 1465000705;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            fd_num: 3,
            filetype_code: 3,
            fdflags_mask: 4,
            rights_base_mask: 8198,
            noinherit_env_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            fd_num: 99999,
            filetype_code: 3,
            fdflags_mask: 4,
            rights_base_mask: 8198,
            noinherit_env_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.fd_num < 0 || self.fd_num > 1024 { return false; }
        if self.filetype_code < 0 || self.filetype_code > 7 { return false; }
        if self.fdflags_mask < 0 || self.fdflags_mask > 31 { return false; }
        if self.rights_base_mask < 0 || self.rights_base_mask > 65535 { return false; }
        if self.noinherit_env_bit < 0 || self.noinherit_env_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.fd_num);
        wros_write_i32_le(out, 8, self.filetype_code);
        wros_write_i32_le(out, 12, self.fdflags_mask);
        wros_write_i32_le(out, 16, self.rights_base_mask);
        wros_write_i32_le(out, 20, self.noinherit_env_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            fd_num: wros_read_i32_le(data, 4),
            filetype_code: wros_read_i32_le(data, 8),
            fdflags_mask: wros_read_i32_le(data, 12),
            rights_base_mask: wros_read_i32_le(data, 16),
            noinherit_env_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct WasiFdReadWriteCmd {
    pub fd_num: i32,
    pub io_op_code: i32,
    pub iov_len_bytes: i32,
    pub seek_whence_code: i32,
    pub seek_offset: i32,
}
impl WasiFdReadWriteCmd {
    pub const MAGIC: i32 = 1465000706;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            fd_num: 1,
            io_op_code: 1,
            iov_len_bytes: 4096,
            seek_whence_code: 0,
            seek_offset: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            fd_num: 99999,
            io_op_code: 1,
            iov_len_bytes: 4096,
            seek_whence_code: 0,
            seek_offset: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.fd_num < 0 || self.fd_num > 1024 { return false; }
        if self.io_op_code < 0 || self.io_op_code > 3 { return false; }
        if self.iov_len_bytes < 0 || self.iov_len_bytes > 1048576 { return false; }
        if self.seek_whence_code < 0 || self.seek_whence_code > 2 { return false; }
        if self.seek_offset < -1048576 || self.seek_offset > 1048576 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.fd_num);
        wros_write_i32_le(out, 8, self.io_op_code);
        wros_write_i32_le(out, 12, self.iov_len_bytes);
        wros_write_i32_le(out, 16, self.seek_whence_code);
        wros_write_i32_le(out, 20, self.seek_offset);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            fd_num: wros_read_i32_le(data, 4),
            io_op_code: wros_read_i32_le(data, 8),
            iov_len_bytes: wros_read_i32_le(data, 12),
            seek_whence_code: wros_read_i32_le(data, 16),
            seek_offset: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct WasiClockPollSubCmd {
    pub clock_id: i32,
    pub timeout_us: i32,
    pub precision_us: i32,
    pub abs_time_bit: i32,
    pub sub_tag_id: i32,
}
impl WasiClockPollSubCmd {
    pub const MAGIC: i32 = 1465000707;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            clock_id: 1,
            timeout_us: 10000,
            precision_us: 100,
            abs_time_bit: 0,
            sub_tag_id: 42,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            clock_id: 20,
            timeout_us: 10000,
            precision_us: 100,
            abs_time_bit: 0,
            sub_tag_id: 42,
        }
    }
    pub fn validate(&self) -> bool {
        if self.clock_id < 0 || self.clock_id > 3 { return false; }
        if self.timeout_us < 1 || self.timeout_us > 10000000 { return false; }
        if self.precision_us < 0 || self.precision_us > 100000 { return false; }
        if self.abs_time_bit < 0 || self.abs_time_bit > 1 { return false; }
        if self.sub_tag_id < 1 || self.sub_tag_id > 99999 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.clock_id);
        wros_write_i32_le(out, 8, self.timeout_us);
        wros_write_i32_le(out, 12, self.precision_us);
        wros_write_i32_le(out, 16, self.abs_time_bit);
        wros_write_i32_le(out, 20, self.sub_tag_id);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            clock_id: wros_read_i32_le(data, 4),
            timeout_us: wros_read_i32_le(data, 8),
            precision_us: wros_read_i32_le(data, 12),
            abs_time_bit: wros_read_i32_le(data, 16),
            sub_tag_id: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct WasiFdStatTelemetry {
    pub fs_filetype_code: i32,
    pub fs_flags_mask: i32,
    pub bytes_xferred: i32,
    pub errno_code: i32,
    pub monotonic_ticks_us: i32,
}
impl WasiFdStatTelemetry {
    pub const MAGIC: i32 = 1465000708;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            fs_filetype_code: 4,
            fs_flags_mask: 4,
            bytes_xferred: 4096,
            errno_code: 0,
            monotonic_ticks_us: 12500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            fs_filetype_code: 44,
            fs_flags_mask: 4,
            bytes_xferred: 4096,
            errno_code: 0,
            monotonic_ticks_us: 12500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.fs_filetype_code < 0 || self.fs_filetype_code > 7 { return false; }
        if self.fs_flags_mask < 0 || self.fs_flags_mask > 31 { return false; }
        if self.bytes_xferred < 0 || self.bytes_xferred > 10485760 { return false; }
        if self.errno_code < 0 || self.errno_code > 76 { return false; }
        if self.monotonic_ticks_us < 0 || self.monotonic_ticks_us > 10000000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.fs_filetype_code);
        wros_write_i32_le(out, 8, self.fs_flags_mask);
        wros_write_i32_le(out, 12, self.bytes_xferred);
        wros_write_i32_le(out, 16, self.errno_code);
        wros_write_i32_le(out, 20, self.monotonic_ticks_us);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            fs_filetype_code: wros_read_i32_le(data, 4),
            fs_flags_mask: wros_read_i32_le(data, 8),
            bytes_xferred: wros_read_i32_le(data, 12),
            errno_code: wros_read_i32_le(data, 16),
            monotonic_ticks_us: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct WasiCapabilityGrantClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl WasiCapabilityGrantClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn verify_preopen_fd_stat_io(&mut self, cmd: &WasiRightsModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn verify_preopen_fd_stat(&mut self, cmd: &WasiRightsModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.verify_preopen_fd_stat_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct WasiDescriptorIoClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl WasiDescriptorIoClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn execute_bounded_fd_io_io(&mut self, cmd: &WasiFdReadWriteCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn execute_bounded_fd_io(&mut self, cmd: &WasiFdReadWriteCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.execute_bounded_fd_io_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct WasiClockPollClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl WasiClockPollClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn sample_clock_and_poll_io(&mut self, cmd: &WasiClockPollSubCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn sample_clock_and_poll(&mut self, cmd: &WasiClockPollSubCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.sample_clock_and_poll_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct WasiFdStatTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl WasiFdStatTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_fd_stat_struct_io(&mut self, cmd: &WasiFdStatTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_fd_stat_struct(&mut self, cmd: &WasiFdStatTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_fd_stat_struct_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",wasi_snapshot_preview1,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 1;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "humanoid.xml";
pub const MUJOCO_JOINT: &str = "abdomen_z";
pub const MUJOCO_ACTUATOR: &str = "abdomen_z";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 28;
pub const MUJOCO_NV: usize = 27;
pub const MUJOCO_NU: usize = 21;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -74;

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
