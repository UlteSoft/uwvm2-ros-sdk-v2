//! Complete ros2 Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.ros2.v1";
pub const DEFAULT_VERSION: u32 = 131072u32;
pub const DEFAULT_PROFILE_ID: u32 = 1436092777u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 6;
pub const PROFILE_COUNT: usize = 4;
pub const OFFICIAL_RECORD_COUNT: usize = 21;
pub const OFFICIAL_CONSTANT_COUNT: usize = 13;
pub const ROUTE_COUNT: usize = 17;
pub const ROUTE_SAMPLE_COUNT: usize = 12;
pub const FEEDBACK_ROUTE_COUNT: usize = 13;
pub const COMMAND_ROUTE_COUNT: usize = 4;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_HUMBLE_2_0_0: u32 = 3154917560u32;
    pub const PROFILE_JAZZY_2_0_0: u32 = 1436092777u32;
    pub const PROFILE_KHI_ROS2_1_0_0: u32 = 2383469745u32;
    pub const PROFILE_MELFA_ROS2_1_0_0: u32 = 1090713434u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_BUILTIN_INTERFACES_DURATION: u32 = 1u32;
    pub const WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT: u32 = 391925530u32;
    pub const WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO: u32 = 1673698667u32;
    pub const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE: u32 = 3875915072u32;
    pub const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE: u32 = 3450438218u32;
    pub const WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE: u32 = 1865653082u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: i32 = 1i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: i32 = 2i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: i32 = 3i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: i32 = 4i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: i32 = 1i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: i32 = 4i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: i32 = 2i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/ros2/publish,/ros2/call,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.ros2.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.ros2.v1")]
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
pub const SAMPLE_FRAME: [u8; 12] = [
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 15],
    positions: [usize; 2],
    wire_len: usize,
    pub sec: i32,
    pub nanosec: u32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 12;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 15], wire_len: 0, positions: [0; 2],
            sec: -2i32,
            nanosec: 300000000u32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 2] = [
            (0, 0),
            (1, 0),
        ];
        let mut bits = [0u64; 2];
        let mut positions = [0usize; 2];
        let mut wire = [0u8; 15];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            sec: bits[0] as i32,
            nanosec: bits[1] as u32,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.sec.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 4].reverse(); }
        let at1 = if self.wire_len == 0 { 8 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.nanosec.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 4].reverse(); }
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
        let mut raw = [0u8; 15];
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
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const ROS2_LC_UNCONFIGURED: i32 = 1;
pub const ROS2_LC_INACTIVE: i32 = 2;
pub const ROS2_LC_ACTIVE: i32 = 3;
pub const ROS2_LC_FINALIZED: i32 = 4;
pub const ROS2_QOS_SYSTEM_DEFAULT: i32 = 0;
pub const ROS2_QOS_SENSOR_DATA: i32 = 1;
pub const ROS2_QOS_RELIABLE: i32 = 1;
pub const ROS2_ACTION_EXECUTING: i32 = 2;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct Ros2LifecycleTransitionCmd {
    pub transition_id: i32,
    pub target_state_id: i32,
    pub intra_process_bit: i32,
    pub executor_threads: i32,
    pub liveliness_ms: i32,
}
impl Ros2LifecycleTransitionCmd {
    pub const MAGIC: i32 = 1464999169;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            transition_id: 3,
            target_state_id: 3,
            intra_process_bit: 1,
            executor_threads: 1,
            liveliness_ms: 500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            transition_id: 99,
            target_state_id: 3,
            intra_process_bit: 1,
            executor_threads: 1,
            liveliness_ms: 500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.transition_id < 1 || self.transition_id > 7 { return false; }
        if self.target_state_id < 1 || self.target_state_id > 4 { return false; }
        if self.intra_process_bit < 0 || self.intra_process_bit > 1 { return false; }
        if self.executor_threads < 1 || self.executor_threads > 16 { return false; }
        if self.liveliness_ms < 10 || self.liveliness_ms > 10000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.transition_id);
        wros_write_i32_le(out, 8, self.target_state_id);
        wros_write_i32_le(out, 12, self.intra_process_bit);
        wros_write_i32_le(out, 16, self.executor_threads);
        wros_write_i32_le(out, 20, self.liveliness_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            transition_id: wros_read_i32_le(data, 4),
            target_state_id: wros_read_i32_le(data, 8),
            intra_process_bit: wros_read_i32_le(data, 12),
            executor_threads: wros_read_i32_le(data, 16),
            liveliness_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct Ros2QosPublishCmd {
    pub reliability_code: i32,
    pub durability_code: i32,
    pub history_depth: i32,
    pub deadline_ms: i32,
    pub duration_sec: i32,
}
impl Ros2QosPublishCmd {
    pub const MAGIC: i32 = 1464999170;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            reliability_code: 1,
            durability_code: 1,
            history_depth: 10,
            deadline_ms: 20,
            duration_sec: 2,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            reliability_code: 19,
            durability_code: 1,
            history_depth: 10,
            deadline_ms: 20,
            duration_sec: 2,
        }
    }
    pub fn validate(&self) -> bool {
        if self.reliability_code < 0 || self.reliability_code > 2 { return false; }
        if self.durability_code < 0 || self.durability_code > 2 { return false; }
        if self.history_depth < 1 || self.history_depth > 1024 { return false; }
        if self.deadline_ms < 1 || self.deadline_ms > 10000 { return false; }
        if self.duration_sec < 0 || self.duration_sec > 86400 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.reliability_code);
        wros_write_i32_le(out, 8, self.durability_code);
        wros_write_i32_le(out, 12, self.history_depth);
        wros_write_i32_le(out, 16, self.deadline_ms);
        wros_write_i32_le(out, 20, self.duration_sec);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            reliability_code: wros_read_i32_le(data, 4),
            durability_code: wros_read_i32_le(data, 8),
            history_depth: wros_read_i32_le(data, 12),
            deadline_ms: wros_read_i32_le(data, 16),
            duration_sec: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct Ros2ActionGoalCmd {
    pub goal_op_code: i32,
    pub uuid_tag_hi: i32,
    pub feedback_rate_hz: i32,
    pub timeout_ms: i32,
    pub cancel_all_bit: i32,
}
impl Ros2ActionGoalCmd {
    pub const MAGIC: i32 = 1464999171;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            goal_op_code: 1,
            uuid_tag_hi: 2048,
            feedback_rate_hz: 50,
            timeout_ms: 5000,
            cancel_all_bit: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            goal_op_code: 28,
            uuid_tag_hi: 2048,
            feedback_rate_hz: 50,
            timeout_ms: 5000,
            cancel_all_bit: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.goal_op_code < 1 || self.goal_op_code > 4 { return false; }
        if self.uuid_tag_hi < 1 || self.uuid_tag_hi > 999999 { return false; }
        if self.feedback_rate_hz < 1 || self.feedback_rate_hz > 500 { return false; }
        if self.timeout_ms < 10 || self.timeout_ms > 60000 { return false; }
        if self.cancel_all_bit < 0 || self.cancel_all_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.goal_op_code);
        wros_write_i32_le(out, 8, self.uuid_tag_hi);
        wros_write_i32_le(out, 12, self.feedback_rate_hz);
        wros_write_i32_le(out, 16, self.timeout_ms);
        wros_write_i32_le(out, 20, self.cancel_all_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            goal_op_code: wros_read_i32_le(data, 4),
            uuid_tag_hi: wros_read_i32_le(data, 8),
            feedback_rate_hz: wros_read_i32_le(data, 12),
            timeout_ms: wros_read_i32_le(data, 16),
            cancel_all_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct Ros2ExecutorTelemetry {
    pub lifecycle_state_id: i32,
    pub dur_sec: i32,
    pub dur_subsec_us: i32,
    pub qos_deadline_missed: i32,
    pub executor_jitter_us: i32,
}
impl Ros2ExecutorTelemetry {
    pub const MAGIC: i32 = 1464999172;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            lifecycle_state_id: 3,
            dur_sec: 4,
            dur_subsec_us: 50000,
            qos_deadline_missed: 0,
            executor_jitter_us: 42,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            lifecycle_state_id: 77,
            dur_sec: 4,
            dur_subsec_us: 50000,
            qos_deadline_missed: 0,
            executor_jitter_us: 42,
        }
    }
    pub fn validate(&self) -> bool {
        if self.lifecycle_state_id < 1 || self.lifecycle_state_id > 4 { return false; }
        if self.dur_sec < -1000000 || self.dur_sec > 1000000 { return false; }
        if self.dur_subsec_us < 0 || self.dur_subsec_us > 999999 { return false; }
        if self.qos_deadline_missed < 0 || self.qos_deadline_missed > 10000 { return false; }
        if self.executor_jitter_us < 0 || self.executor_jitter_us > 50000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.lifecycle_state_id);
        wros_write_i32_le(out, 8, self.dur_sec);
        wros_write_i32_le(out, 12, self.dur_subsec_us);
        wros_write_i32_le(out, 16, self.qos_deadline_missed);
        wros_write_i32_le(out, 20, self.executor_jitter_us);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            lifecycle_state_id: wros_read_i32_le(data, 4),
            dur_sec: wros_read_i32_le(data, 8),
            dur_subsec_us: wros_read_i32_le(data, 12),
            qos_deadline_missed: wros_read_i32_le(data, 16),
            executor_jitter_us: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct Ros2LifecycleNodeClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl Ros2LifecycleNodeClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn trigger_lifecycle_transition_io(&mut self, cmd: &Ros2LifecycleTransitionCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn trigger_lifecycle_transition(&mut self, cmd: &Ros2LifecycleTransitionCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.trigger_lifecycle_transition_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct Ros2QosPublisherClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl Ros2QosPublisherClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn publish_with_qos_profile_io(&mut self, cmd: &Ros2QosPublishCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn publish_with_qos_profile(&mut self, cmd: &Ros2QosPublishCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.publish_with_qos_profile_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct Ros2ActionServiceClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl Ros2ActionServiceClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_goal_or_cancel_action_io(&mut self, cmd: &Ros2ActionGoalCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_goal_or_cancel_action(&mut self, cmd: &Ros2ActionGoalCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_goal_or_cancel_action_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct Ros2ExecutorTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl Ros2ExecutorTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_duration_and_qos_metrics_io(&mut self, cmd: &Ros2ExecutorTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_duration_and_qos_metrics(&mut self, cmd: &Ros2ExecutorTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_duration_and_qos_metrics_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 4;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "act1";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 13;
pub const MUJOCO_NV: usize = 13;
pub const MUJOCO_NU: usize = 8;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 4649;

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
