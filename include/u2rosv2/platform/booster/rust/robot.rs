//! Complete booster Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.booster.v1";
pub const DEFAULT_VERSION: u32 = 0u32;
pub const DEFAULT_PROFILE_ID: u32 = 1381128135u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 44;
pub const PROFILE_COUNT: usize = 3;
pub const OFFICIAL_RECORD_COUNT: usize = 44;
pub const OFFICIAL_CONSTANT_COUNT: usize = 22;
pub const ROUTE_COUNT: usize = 256;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 77;
pub const COMMAND_ROUTE_COUNT: usize = 179;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_DDS_0_1_0: u32 = 2156572553u32;
    pub const PROFILE_ROBOCUP_0_0_0: u32 = 3719475107u32;
    pub const PROFILE_ROS2_0_0_0: u32 = 1381128135u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER: u32 = 133884411u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG: u32 = 921379441u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE: u32 = 1212298560u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND: u32 = 1328383740u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG: u32 = 1539807115u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE: u32 = 1566055396u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD: u32 = 1574650312u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE: u32 = 1590628540u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD: u32 = 1741710169u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG: u32 = 1759816953u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID: u32 = 1794595277u32;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS: u32 = 1896550415u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE: u32 = 1912194301u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS: u32 = 2035415419u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST: u32 = 2423911084u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG: u32 = 2625770875u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST: u32 = 2949663358u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG: u32 = 3202059037u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE: u32 = 3345205692u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM: u32 = 3398891788u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE: u32 = 3714408117u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE: u32 = 3785134926u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE: u32 = 3951959874u32;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG: u32 = 4207518768u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK: i32 = 1i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END: i32 = 1i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START: i32 = 1i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP: i32 = 1i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN: i32 = 2i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING: i32 = 1i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP: i32 = 3i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL: i32 = 0i32;
    pub const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.booster.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.booster.v1")]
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
pub const SAMPLE_FRAME: [u8; 40] = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41, 0x00, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 43],
    positions: [usize; 3],
    wire_len: usize,
    pub rpy: f32,
    pub gyro: f32,
    pub acc: f32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 40;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 43], wire_len: 0, positions: [0; 3],
            rpy: 0.25f32,
            gyro: -1.5f32,
            acc: 9.75f32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 3] = [
            (0, 1),
            (1, 1),
            (2, 1),
        ];
        let mut bits = [0u64; 3];
        let mut positions = [0usize; 3];
        let mut wire = [0u8; 43];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            rpy: f32::from_bits(bits[0] as u32),
            gyro: f32::from_bits(bits[1] as u32),
            acc: f32::from_bits(bits[2] as u32),
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 8 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.rpy.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 4].reverse(); }
        let at1 = if self.wire_len == 0 { 20 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.gyro.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 4].reverse(); }
        let at2 = if self.wire_len == 0 { 32 } else { self.positions[2] };
        out[at2..at2 + 4].copy_from_slice(&self.acc.to_le_bytes());
        if frame[1] == 0 { out[at2..at2 + 4].reverse(); }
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
        let mut raw = [0u8; 43];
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

pub const DOMAIN_DOF: usize = 23;
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const BOOSTER_MODE_DAMPING: i32 = 0;
pub const BOOSTER_MODE_PREPARE: i32 = 1;
pub const BOOSTER_MODE_WALKING: i32 = 2;
pub const BOOSTER_MODE_CUSTOM: i32 = 3;
pub const BOOSTER_HAND_LEFT: i32 = 0;
pub const BOOSTER_HAND_RIGHT: i32 = 1;
pub const BOOSTER_LED_READY: i32 = 2;
pub const BOOSTER_SUBTITLE_EN: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct BoosterLocoModeCmd {
    pub loco_mode_code: i32,
    pub prepare_height_mm: i32,
    pub gait_enable_bit: i32,
    pub recover_trigger_bit: i32,
    pub api_token_id: i32,
}
impl BoosterLocoModeCmd {
    pub const MAGIC: i32 = 1464992769;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            loco_mode_code: 2,
            prepare_height_mm: 680,
            gait_enable_bit: 1,
            recover_trigger_bit: 0,
            api_token_id: 2001,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            loco_mode_code: 77,
            prepare_height_mm: 680,
            gait_enable_bit: 1,
            recover_trigger_bit: 0,
            api_token_id: 2001,
        }
    }
    pub fn validate(&self) -> bool {
        if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false; }
        if self.prepare_height_mm < 200 || self.prepare_height_mm > 900 { return false; }
        if self.gait_enable_bit < 0 || self.gait_enable_bit > 1 { return false; }
        if self.recover_trigger_bit < 0 || self.recover_trigger_bit > 1 { return false; }
        if self.api_token_id < 1000 || self.api_token_id > 9999 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.loco_mode_code);
        wros_write_i32_le(out, 8, self.prepare_height_mm);
        wros_write_i32_le(out, 12, self.gait_enable_bit);
        wros_write_i32_le(out, 16, self.recover_trigger_bit);
        wros_write_i32_le(out, 20, self.api_token_id);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            loco_mode_code: wros_read_i32_le(data, 4),
            prepare_height_mm: wros_read_i32_le(data, 8),
            gait_enable_bit: wros_read_i32_le(data, 12),
            recover_trigger_bit: wros_read_i32_le(data, 16),
            api_token_id: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct BoosterLowMotorCmd {
    pub motor_slot_idx: i32,
    pub pos_q_mrad: i32,
    pub vel_dq_mrad_s: i32,
    pub kp_gain_milli: i32,
    pub kd_gain_milli: i32,
}
impl BoosterLowMotorCmd {
    pub const MAGIC: i32 = 1464992770;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            motor_slot_idx: 4,
            pos_q_mrad: 350,
            vel_dq_mrad_s: 900,
            kp_gain_milli: 45000,
            kd_gain_milli: 2500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            motor_slot_idx: 48,
            pos_q_mrad: 350,
            vel_dq_mrad_s: 900,
            kp_gain_milli: 45000,
            kd_gain_milli: 2500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.motor_slot_idx < 0 || self.motor_slot_idx > 22 { return false; }
        if self.pos_q_mrad < -3142 || self.pos_q_mrad > 3142 { return false; }
        if self.vel_dq_mrad_s < -8000 || self.vel_dq_mrad_s > 8000 { return false; }
        if self.kp_gain_milli < 0 || self.kp_gain_milli > 500000 { return false; }
        if self.kd_gain_milli < 0 || self.kd_gain_milli > 50000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.motor_slot_idx);
        wros_write_i32_le(out, 8, self.pos_q_mrad);
        wros_write_i32_le(out, 12, self.vel_dq_mrad_s);
        wros_write_i32_le(out, 16, self.kp_gain_milli);
        wros_write_i32_le(out, 20, self.kd_gain_milli);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            motor_slot_idx: wros_read_i32_le(data, 4),
            pos_q_mrad: wros_read_i32_le(data, 8),
            vel_dq_mrad_s: wros_read_i32_le(data, 12),
            kp_gain_milli: wros_read_i32_le(data, 16),
            kd_gain_milli: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct BoosterHeadHandAuxCmd {
    pub hand_side_code: i32,
    pub head_pitch_mrad: i32,
    pub head_yaw_mrad: i32,
    pub hand_close_permille: i32,
    pub led_pattern_code: i32,
}
impl BoosterHeadHandAuxCmd {
    pub const MAGIC: i32 = 1464992771;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            hand_side_code: 0,
            head_pitch_mrad: 150,
            head_yaw_mrad: -100,
            hand_close_permille: 500,
            led_pattern_code: 2,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            hand_side_code: 4,
            head_pitch_mrad: 150,
            head_yaw_mrad: -100,
            hand_close_permille: 500,
            led_pattern_code: 2,
        }
    }
    pub fn validate(&self) -> bool {
        if self.hand_side_code < 0 || self.hand_side_code > 1 { return false; }
        if self.head_pitch_mrad < -600 || self.head_pitch_mrad > 600 { return false; }
        if self.head_yaw_mrad < -1200 || self.head_yaw_mrad > 1200 { return false; }
        if self.hand_close_permille < 0 || self.hand_close_permille > 1000 { return false; }
        if self.led_pattern_code < 0 || self.led_pattern_code > 7 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.hand_side_code);
        wros_write_i32_le(out, 8, self.head_pitch_mrad);
        wros_write_i32_le(out, 12, self.head_yaw_mrad);
        wros_write_i32_le(out, 16, self.hand_close_permille);
        wros_write_i32_le(out, 20, self.led_pattern_code);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            hand_side_code: wros_read_i32_le(data, 4),
            head_pitch_mrad: wros_read_i32_le(data, 8),
            head_yaw_mrad: wros_read_i32_le(data, 12),
            hand_close_permille: wros_read_i32_le(data, 16),
            led_pattern_code: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct BoosterDiagTelemetry {
    pub loco_mode_code: i32,
    pub imu_pitch_mrad: i32,
    pub body_vx_mm_s: i32,
    pub batt_soc_pct: i32,
    pub temp_max_mc: i32,
}
impl BoosterDiagTelemetry {
    pub const MAGIC: i32 = 1464992772;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            loco_mode_code: 2,
            imu_pitch_mrad: 12,
            body_vx_mm_s: 800,
            batt_soc_pct: 89,
            temp_max_mc: 41200,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            loco_mode_code: 88,
            imu_pitch_mrad: 12,
            body_vx_mm_s: 800,
            batt_soc_pct: 89,
            temp_max_mc: 41200,
        }
    }
    pub fn validate(&self) -> bool {
        if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false; }
        if self.imu_pitch_mrad < -1570 || self.imu_pitch_mrad > 1570 { return false; }
        if self.body_vx_mm_s < -2000 || self.body_vx_mm_s > 2500 { return false; }
        if self.batt_soc_pct < 0 || self.batt_soc_pct > 100 { return false; }
        if self.temp_max_mc < -10000 || self.temp_max_mc > 95000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.loco_mode_code);
        wros_write_i32_le(out, 8, self.imu_pitch_mrad);
        wros_write_i32_le(out, 12, self.body_vx_mm_s);
        wros_write_i32_le(out, 16, self.batt_soc_pct);
        wros_write_i32_le(out, 20, self.temp_max_mc);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            loco_mode_code: wros_read_i32_le(data, 4),
            imu_pitch_mrad: wros_read_i32_le(data, 8),
            body_vx_mm_s: wros_read_i32_le(data, 12),
            batt_soc_pct: wros_read_i32_le(data, 16),
            temp_max_mc: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct BoosterLocoModeClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl BoosterLocoModeClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn change_locomotion_mode_io(&mut self, cmd: &BoosterLocoModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn change_locomotion_mode(&mut self, cmd: &BoosterLocoModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.change_locomotion_mode_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct BoosterLowMotorClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl BoosterLowMotorClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn publish_low_level_motor_cmd_io(&mut self, cmd: &BoosterLowMotorCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn publish_low_level_motor_cmd(&mut self, cmd: &BoosterLowMotorCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.publish_low_level_motor_cmd_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct BoosterHeadHandAuxClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl BoosterHeadHandAuxClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn rotate_head_and_control_hand_io(&mut self, cmd: &BoosterHeadHandAuxCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn rotate_head_and_control_hand(&mut self, cmd: &BoosterHeadHandAuxCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.rotate_head_and_control_hand_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct BoosterDiagTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl BoosterDiagTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_imu_and_motor_diag_io(&mut self, cmd: &BoosterDiagTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_imu_and_motor_diag(&mut self, cmd: &BoosterDiagTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_imu_and_motor_diag_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",booster_interface,booster_robotics_sdk,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 2;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "AAHead_yaw";
pub const MUJOCO_ACTUATOR: &str = "AAHead_yaw";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 30;
pub const MUJOCO_NV: usize = 29;
pub const MUJOCO_NU: usize = 23;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 255504;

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
