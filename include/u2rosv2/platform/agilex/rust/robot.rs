//! Complete agilex Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.agilex.v1";
pub const DEFAULT_VERSION: u32 = 771u32;
pub const DEFAULT_PROFILE_ID: u32 = 3566125322u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 20;
pub const PROFILE_COUNT: usize = 14;
pub const OFFICIAL_RECORD_COUNT: usize = 20;
pub const OFFICIAL_CONSTANT_COUNT: usize = 14;
pub const ROUTE_COUNT: usize = 89;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 66;
pub const COMMAND_ROUTE_COUNT: usize = 23;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_BUNKER_ROS2_0_1_0: u32 = 4088204024u32;
    pub const PROFILE_BUNKER_ROS_0_3_3: u32 = 1158266563u32;
    pub const PROFILE_HUNTER_ROS2_0_0_0: u32 = 602953770u32;
    pub const PROFILE_HUNTER_ROS_0_0_0: u32 = 2556491372u32;
    pub const PROFILE_LIMO_ROS2_0_0_1: u32 = 1803409470u32;
    pub const PROFILE_LIMO_ROS_0_0_0: u32 = 2011160489u32;
    pub const PROFILE_RANGER_ROS2_0_0_1: u32 = 3843848140u32;
    pub const PROFILE_RANGER_ROS_0_1_0: u32 = 1994716960u32;
    pub const PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3: u32 = 3115481864u32;
    pub const PROFILE_SCOUT_ROS2_0_1_0: u32 = 2966649747u32;
    pub const PROFILE_SCOUT_ROS_0_3_3: u32 = 3566125322u32;
    pub const PROFILE_TITAN_ROS_0_1_0: u32 = 371417601u32;
    pub const PROFILE_TRACER_ROS2_0_1_0: u32 = 3984242740u32;
    pub const PROFILE_TRACER_ROS_0_0_0: u32 = 1704217659u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS: u32 = 756478153u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS: u32 = 1545351409u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE: u32 = 1904982770u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE: u32 = 3246500489u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD: u32 = 3284720527u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE: u32 = 3772078606u32;
    pub const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS: u32 = 4263365726u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH: i32 = 2i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF: i32 = 0i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON: i32 = 1i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM: i32 = 3i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT: i32 = 0i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR: i32 = 1i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT: i32 = 1i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT: i32 = 0i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT: i32 = 3i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT: i32 = 2i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL: i32 = 0i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP: i32 = 1i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC: i32 = 0i32;
    pub const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN: i32 = 1i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.agilex.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.agilex.v1")]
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
pub const SAMPLE_FRAME: [u8; 44] = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 44],
    positions: [usize; 4],
    wire_len: usize,
    pub soc: f64,
    pub battery_voltage: f64,
    pub battery_current: f64,
    pub alarm_status_1: u8,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 44;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 44], wire_len: 0, positions: [0; 4],
            soc: 73.5f64,
            battery_voltage: 48.25f64,
            battery_current: -1.5f64,
            alarm_status_1: 2u8,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (0, 0),
            (2, 0),
            (3, 0),
            (5, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 44];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            soc: f64::from_bits(bits[0]),
            battery_voltage: f64::from_bits(bits[1]),
            battery_current: f64::from_bits(bits[2]),
            alarm_status_1: bits[3] as u8,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 0 } else { self.positions[0] };
        out[at0..at0 + 8].copy_from_slice(&self.soc.to_le_bytes());
        let at1 = if self.wire_len == 0 { 16 } else { self.positions[1] };
        out[at1..at1 + 8].copy_from_slice(&self.battery_voltage.to_le_bytes());
        let at2 = if self.wire_len == 0 { 24 } else { self.positions[2] };
        out[at2..at2 + 8].copy_from_slice(&self.battery_current.to_le_bytes());
        let at3 = if self.wire_len == 0 { 40 } else { self.positions[3] };
        out[at3..at3 + 1].copy_from_slice(&self.alarm_status_1.to_le_bytes());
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
        let mut raw = [0u8; 44];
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

pub const DOMAIN_DOF: usize = 6;
pub const DOMAIN_CONTROL_HZ: u32 = 200u32;
pub const AGILEX_CTRL_IDLE: i32 = 0;
pub const AGILEX_CTRL_CAN: i32 = 1;
pub const AGILEX_CTRL_RC: i32 = 2;
pub const AGILEX_LIGHT_CONST_ON: i32 = 1;
pub const AGILEX_LIGHT_BREATH: i32 = 2;
pub const AGILEX_PARK_OFF: i32 = 0;
pub const AGILEX_PARK_ON: i32 = 1;
pub const AGILEX_GRIPPER_ENABLE: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgilexChassisModeCmd {
    pub ctrl_mode_code: i32,
    pub park_brake_flag: i32,
    pub can_bus_idx: i32,
    pub base_state_req: i32,
    pub watchdog_ms: i32,
}
impl AgilexChassisModeCmd {
    pub const MAGIC: i32 = 1464992513;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            ctrl_mode_code: 1,
            park_brake_flag: 0,
            can_bus_idx: 0,
            base_state_req: 1,
            watchdog_ms: 100,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            ctrl_mode_code: 42,
            park_brake_flag: 0,
            can_bus_idx: 0,
            base_state_req: 1,
            watchdog_ms: 100,
        }
    }
    pub fn validate(&self) -> bool {
        if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 3 { return false; }
        if self.park_brake_flag < 0 || self.park_brake_flag > 1 { return false; }
        if self.can_bus_idx < 0 || self.can_bus_idx > 3 { return false; }
        if self.base_state_req < 0 || self.base_state_req > 4 { return false; }
        if self.watchdog_ms < 20 || self.watchdog_ms > 2000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.ctrl_mode_code);
        wros_write_i32_le(out, 8, self.park_brake_flag);
        wros_write_i32_le(out, 12, self.can_bus_idx);
        wros_write_i32_le(out, 16, self.base_state_req);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            ctrl_mode_code: wros_read_i32_le(data, 4),
            park_brake_flag: wros_read_i32_le(data, 8),
            can_bus_idx: wros_read_i32_le(data, 12),
            base_state_req: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgilexTwistArmCmd {
    pub drive_mode_code: i32,
    pub arm_joint_idx: i32,
    pub linear_x_mm_s: i32,
    pub angular_z_mrad_s: i32,
    pub joint_pos_mrad: i32,
}
impl AgilexTwistArmCmd {
    pub const MAGIC: i32 = 1464992514;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            drive_mode_code: 1,
            arm_joint_idx: 0,
            linear_x_mm_s: 600,
            angular_z_mrad_s: 300,
            joint_pos_mrad: 420,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            drive_mode_code: 15,
            arm_joint_idx: 0,
            linear_x_mm_s: 600,
            angular_z_mrad_s: 300,
            joint_pos_mrad: 420,
        }
    }
    pub fn validate(&self) -> bool {
        if self.drive_mode_code < 0 || self.drive_mode_code > 3 { return false; }
        if self.arm_joint_idx < 0 || self.arm_joint_idx > 5 { return false; }
        if self.linear_x_mm_s < -3000 || self.linear_x_mm_s > 3000 { return false; }
        if self.angular_z_mrad_s < -2500 || self.angular_z_mrad_s > 2500 { return false; }
        if self.joint_pos_mrad < -3142 || self.joint_pos_mrad > 3142 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.drive_mode_code);
        wros_write_i32_le(out, 8, self.arm_joint_idx);
        wros_write_i32_le(out, 12, self.linear_x_mm_s);
        wros_write_i32_le(out, 16, self.angular_z_mrad_s);
        wros_write_i32_le(out, 20, self.joint_pos_mrad);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            drive_mode_code: wros_read_i32_le(data, 4),
            arm_joint_idx: wros_read_i32_le(data, 8),
            linear_x_mm_s: wros_read_i32_le(data, 12),
            angular_z_mrad_s: wros_read_i32_le(data, 16),
            joint_pos_mrad: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgilexPiperGripperCmd {
    pub gripper_enable_flag: i32,
    pub stroke_um: i32,
    pub effort_mn: i32,
    pub light_mode_code: i32,
    pub light_pct: i32,
}
impl AgilexPiperGripperCmd {
    pub const MAGIC: i32 = 1464992515;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            gripper_enable_flag: 1,
            stroke_um: 35000,
            effort_mn: 15000,
            light_mode_code: 1,
            light_pct: 80,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            gripper_enable_flag: 5,
            stroke_um: 35000,
            effort_mn: 15000,
            light_mode_code: 1,
            light_pct: 80,
        }
    }
    pub fn validate(&self) -> bool {
        if self.gripper_enable_flag < 0 || self.gripper_enable_flag > 1 { return false; }
        if self.stroke_um < 0 || self.stroke_um > 70000 { return false; }
        if self.effort_mn < 500 || self.effort_mn > 50000 { return false; }
        if self.light_mode_code < 0 || self.light_mode_code > 3 { return false; }
        if self.light_pct < 0 || self.light_pct > 100 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.gripper_enable_flag);
        wros_write_i32_le(out, 8, self.stroke_um);
        wros_write_i32_le(out, 12, self.effort_mn);
        wros_write_i32_le(out, 16, self.light_mode_code);
        wros_write_i32_le(out, 20, self.light_pct);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            gripper_enable_flag: wros_read_i32_le(data, 4),
            stroke_um: wros_read_i32_le(data, 8),
            effort_mn: wros_read_i32_le(data, 12),
            light_mode_code: wros_read_i32_le(data, 16),
            light_pct: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgilexPlatformTelemetry {
    pub ctrl_mode_code: i32,
    pub bms_voltage_mv: i32,
    pub bms_current_ma: i32,
    pub meas_vel_mm_s: i32,
    pub fault_code_word: i32,
}
impl AgilexPlatformTelemetry {
    pub const MAGIC: i32 = 1464992516;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            ctrl_mode_code: 1,
            bms_voltage_mv: 26400,
            bms_current_ma: 3200,
            meas_vel_mm_s: 595,
            fault_code_word: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            ctrl_mode_code: 22,
            bms_voltage_mv: 26400,
            bms_current_ma: 3200,
            meas_vel_mm_s: 595,
            fault_code_word: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 3 { return false; }
        if self.bms_voltage_mv < 20000 || self.bms_voltage_mv > 30500 { return false; }
        if self.bms_current_ma < -50000 || self.bms_current_ma > 50000 { return false; }
        if self.meas_vel_mm_s < -3000 || self.meas_vel_mm_s > 3000 { return false; }
        if self.fault_code_word < 0 || self.fault_code_word > 65535 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.ctrl_mode_code);
        wros_write_i32_le(out, 8, self.bms_voltage_mv);
        wros_write_i32_le(out, 12, self.bms_current_ma);
        wros_write_i32_le(out, 16, self.meas_vel_mm_s);
        wros_write_i32_le(out, 20, self.fault_code_word);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            ctrl_mode_code: wros_read_i32_le(data, 4),
            bms_voltage_mv: wros_read_i32_le(data, 8),
            bms_current_ma: wros_read_i32_le(data, 12),
            meas_vel_mm_s: wros_read_i32_le(data, 16),
            fault_code_word: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AgilexChassisModeClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AgilexChassisModeClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn enable_can_control_mode_io(&mut self, cmd: &AgilexChassisModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn enable_can_control_mode(&mut self, cmd: &AgilexChassisModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.enable_can_control_mode_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AgilexMobilityArmClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AgilexMobilityArmClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_motion_twist_or_joint_io(&mut self, cmd: &AgilexTwistArmCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_motion_twist_or_joint(&mut self, cmd: &AgilexTwistArmCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_motion_twist_or_joint_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AgilexPiperGripperClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AgilexPiperGripperClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_gripper_and_lights_io(&mut self, cmd: &AgilexPiperGripperCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_gripper_and_lights(&mut self, cmd: &AgilexPiperGripperCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_gripper_and_lights_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AgilexPlatformTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AgilexPlatformTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_bms_and_motion_io(&mut self, cmd: &AgilexPlatformTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_bms_and_motion(&mut self, cmd: &AgilexPlatformTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_bms_and_motion_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",scout_msgs,piper_msgs,ugv_sdk,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "joint1";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 8;
pub const MUJOCO_NV: usize = 8;
pub const MUJOCO_NU: usize = 7;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -1698;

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
