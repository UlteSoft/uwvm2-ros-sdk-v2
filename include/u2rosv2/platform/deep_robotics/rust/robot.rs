//! Complete deep_robotics Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
pub const DEFAULT_VERSION: u32 = 65792u32;
pub const DEFAULT_PROFILE_ID: u32 = 247606524u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 44;
pub const PROFILE_COUNT: usize = 21;
pub const OFFICIAL_RECORD_COUNT: usize = 44;
pub const OFFICIAL_CONSTANT_COUNT: usize = 14;
pub const ROUTE_COUNT: usize = 435;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 197;
pub const COMMAND_ROUTE_COUNT: usize = 238;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_DR02_MONITOR_1_0_0: u32 = 1560655757u32;
    pub const PROFILE_DR02_PRO_SIM_1_2_0: u32 = 4030549708u32;
    pub const PROFILE_DR02_PRO_1_4_0: u32 = 2278995488u32;
    pub const PROFILE_DR02_STD_SIM_1_2_0: u32 = 4005795130u32;
    pub const PROFILE_DR02_STD_1_3_0: u32 = 2332643467u32;
    pub const PROFILE_DRDDS_1_1_0: u32 = 247606524u32;
    pub const PROFILE_LITE3_TRANSFER_0_0_0: u32 = 3410881450u32;
    pub const PROFILE_LITE3_UDP_0_1_0: u32 = 2832499959u32;
    pub const PROFILE_LITE3_1_3_0: u32 = 3602970516u32;
    pub const PROFILE_M20_MONITOR_1_0_0: u32 = 2963382702u32;
    pub const PROFILE_M20_PRO_1_4_1: u32 = 2960084068u32;
    pub const PROFILE_M20_1_4_1: u32 = 1139889934u32;
    pub const PROFILE_M20S_MONITOR_1_0_0: u32 = 3213968151u32;
    pub const PROFILE_M20S_1_4_1: u32 = 13283751u32;
    pub const PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0: u32 = 749285645u32;
    pub const PROFILE_S10_MONITOR_1_0_0: u32 = 3586260183u32;
    pub const PROFILE_S10_PIPER_1_0_0: u32 = 1476170863u32;
    pub const PROFILE_S10_1_4_1: u32 = 422194407u32;
    pub const PROFILE_X30_MONITOR_3_0_26: u32 = 4011931858u32;
    pub const PROFILE_X30_ROS1_4_0_0: u32 = 3741754872u32;
    pub const PROFILE_X30_UDP_2_2_90: u32 = 83968907u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD: u32 = 6503542u32;
    pub const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE: u32 = 88451506u32;
    pub const WIRE_TYPE_DRDDS_MSG_NAVSAT: u32 = 320355540u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE: u32 = 455343043u32;
    pub const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT: u32 = 500446598u32;
    pub const WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE: u32 = 898730677u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY: u32 = 1169682312u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074u32;
    pub const WIRE_TYPE_DRDDS_MSG_IMUDATA: u32 = 1833565664u32;
    pub const WIRE_TYPE_DRDDS_MSG_MOTIONINFO: u32 = 2075917733u32;
    pub const WIRE_TYPE_DRDDS_MSG_GAITVALUE: u32 = 2079150903u32;
    pub const WIRE_TYPE_DRDDS_MSG_STDMSGINT32: u32 = 2207489839u32;
    pub const WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE: u32 = 2261145161u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTSCMD: u32 = 2305776406u32;
    pub const WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE: u32 = 2431855057u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTS: u32 = 2447685958u32;
    pub const WIRE_TYPE_DRDDS_MSG_STEERVALUE: u32 = 2508219293u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTDATACMD: u32 = 2528055727u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTSDATA: u32 = 2828764262u32;
    pub const WIRE_TYPE_DRDDS_MSG_STEER: u32 = 2889427812u32;
    pub const WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32: u32 = 2891988608u32;
    pub const WIRE_TYPE_DRDDS_MSG_BATTERYDATA: u32 = 2960186268u32;
    pub const WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE: u32 = 2985065866u32;
    pub const WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE: u32 = 3040727479u32;
    pub const WIRE_TYPE_DRDDS_MSG_NAVSATVALUE: u32 = 3047259309u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE: u32 = 3090543092u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTDATA: u32 = 3199845825u32;
    pub const WIRE_TYPE_DRDDS_MSG_STDSTATUS: u32 = 3224625190u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTVALUE: u32 = 3412194622u32;
    pub const WIRE_TYPE_DRDDS_MSG_NAVCMD: u32 = 3535129880u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_DRDDS_MSG_FAULTEVENT: u32 = 3551257139u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE: u32 = 3644397911u32;
    pub const WIRE_TYPE_DRDDS_MSG_GAIT: u32 = 3723199382u32;
    pub const WIRE_TYPE_DRDDS_MSG_METATYPE: u32 = 3852858626u32;
    pub const WIRE_TYPE_DRDDS_MSG_MOTIONSTATE: u32 = 3862930198u32;
    pub const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST: u32 = 3865500445u32;
    pub const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE: u32 = 3920556359u32;
    pub const WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE: u32 = 4030343271u32;
    pub const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST: u32 = 4082438254u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT: i32 = 6i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL: i32 = 5i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG: i32 = 0i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG: i32 = 7i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR: i32 = 4i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO: i32 = 1i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE: i32 = 2i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN: i32 = 3i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_TYPE_START: i32 = 1i32;
    pub const CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP: i32 = 2i32;
    pub const CONST_DRDDS_MSG_GAIT_GAIT_TROT: i32 = 1i32;
    pub const CONST_DRDDS_MSG_GAIT_GAIT_PRONK: i32 = 2i32;
    pub const CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND: i32 = 1i32;
    pub const CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING: i32 = 0i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.deep_robotics.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.deep_robotics.v1")]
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
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 43],
    positions: [usize; 4],
    wire_len: usize,
    pub roll: f32,
    pub yaw: f32,
    pub omega_z: f32,
    pub acc_z: f32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 40;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 43], wire_len: 0, positions: [0; 4],
            roll: 0.25f32,
            yaw: -0.75f32,
            omega_z: 1.5f32,
            acc_z: 9.5f32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (0, 0),
            (2, 0),
            (5, 0),
            (8, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 43];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            roll: f32::from_bits(bits[0] as u32),
            yaw: f32::from_bits(bits[1] as u32),
            omega_z: f32::from_bits(bits[2] as u32),
            acc_z: f32::from_bits(bits[3] as u32),
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.roll.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 4].reverse(); }
        let at1 = if self.wire_len == 0 { 12 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.yaw.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 4].reverse(); }
        let at2 = if self.wire_len == 0 { 24 } else { self.positions[2] };
        out[at2..at2 + 4].copy_from_slice(&self.omega_z.to_le_bytes());
        if frame[1] == 0 { out[at2..at2 + 4].reverse(); }
        let at3 = if self.wire_len == 0 { 36 } else { self.positions[3] };
        out[at3..at3 + 4].copy_from_slice(&self.acc_z.to_le_bytes());
        if frame[1] == 0 { out[at3..at3 + 4].reverse(); }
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

pub const DOMAIN_DOF: usize = 12;
pub const DOMAIN_CONTROL_HZ: u32 = 1000u32;
pub const DR_MODE_PASSIVE: i32 = 0;
pub const DR_MODE_STAND_UP: i32 = 1;
pub const DR_MODE_TROT: i32 = 2;
pub const DR_MODE_JOINT_RT: i32 = 4;
pub const DR_GAIT_NORMAL: i32 = 0;
pub const DR_GAIT_STAIRS: i32 = 1;
pub const DR_PAYLOAD_POWER_ON: i32 = 1;
pub const DR_IMU_NOMINAL: i32 = 0;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DeepRoboticsGaitModeCmd {
    pub robot_mode_code: i32,
    pub gait_type_code: i32,
    pub body_height_mm: i32,
    pub stand_enable_bit: i32,
    pub watchdog_ms: i32,
}
impl DeepRoboticsGaitModeCmd {
    pub const MAGIC: i32 = 1464993537;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            robot_mode_code: 2,
            gait_type_code: 1,
            body_height_mm: 320,
            stand_enable_bit: 1,
            watchdog_ms: 100,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            robot_mode_code: 99,
            gait_type_code: 1,
            body_height_mm: 320,
            stand_enable_bit: 1,
            watchdog_ms: 100,
        }
    }
    pub fn validate(&self) -> bool {
        if self.robot_mode_code < 0 || self.robot_mode_code > 6 { return false; }
        if self.gait_type_code < 0 || self.gait_type_code > 4 { return false; }
        if self.body_height_mm < 180 || self.body_height_mm > 480 { return false; }
        if self.stand_enable_bit < 0 || self.stand_enable_bit > 1 { return false; }
        if self.watchdog_ms < 10 || self.watchdog_ms > 2000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.robot_mode_code);
        wros_write_i32_le(out, 8, self.gait_type_code);
        wros_write_i32_le(out, 12, self.body_height_mm);
        wros_write_i32_le(out, 16, self.stand_enable_bit);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            robot_mode_code: wros_read_i32_le(data, 4),
            gait_type_code: wros_read_i32_le(data, 8),
            body_height_mm: wros_read_i32_le(data, 12),
            stand_enable_bit: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DeepRoboticsJointTorqueCmd {
    pub leg_index: i32,
    pub joint_index: i32,
    pub pos_q_mrad: i32,
    pub vel_dq_mrad_s: i32,
    pub torque_ff_mnm: i32,
}
impl DeepRoboticsJointTorqueCmd {
    pub const MAGIC: i32 = 1464993538;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            leg_index: 0,
            joint_index: 2,
            pos_q_mrad: -780,
            vel_dq_mrad_s: 1500,
            torque_ff_mnm: 12000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            leg_index: 12,
            joint_index: 2,
            pos_q_mrad: -780,
            vel_dq_mrad_s: 1500,
            torque_ff_mnm: 12000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.leg_index < 0 || self.leg_index > 3 { return false; }
        if self.joint_index < 0 || self.joint_index > 11 { return false; }
        if self.pos_q_mrad < -3142 || self.pos_q_mrad > 3142 { return false; }
        if self.vel_dq_mrad_s < -12000 || self.vel_dq_mrad_s > 12000 { return false; }
        if self.torque_ff_mnm < -80000 || self.torque_ff_mnm > 80000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.leg_index);
        wros_write_i32_le(out, 8, self.joint_index);
        wros_write_i32_le(out, 12, self.pos_q_mrad);
        wros_write_i32_le(out, 16, self.vel_dq_mrad_s);
        wros_write_i32_le(out, 20, self.torque_ff_mnm);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            leg_index: wros_read_i32_le(data, 4),
            joint_index: wros_read_i32_le(data, 8),
            pos_q_mrad: wros_read_i32_le(data, 12),
            vel_dq_mrad_s: wros_read_i32_le(data, 16),
            torque_ff_mnm: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DeepRoboticsPayloadIoCmd {
    pub payload_rail_bit: i32,
    pub lidar_power_bit: i32,
    pub headlight_pct: i32,
    pub gait_step_height_mm: i32,
    pub aux_port_idx: i32,
}
impl DeepRoboticsPayloadIoCmd {
    pub const MAGIC: i32 = 1464993539;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            payload_rail_bit: 1,
            lidar_power_bit: 1,
            headlight_pct: 75,
            gait_step_height_mm: 90,
            aux_port_idx: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            payload_rail_bit: 6,
            lidar_power_bit: 1,
            headlight_pct: 75,
            gait_step_height_mm: 90,
            aux_port_idx: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.payload_rail_bit < 0 || self.payload_rail_bit > 1 { return false; }
        if self.lidar_power_bit < 0 || self.lidar_power_bit > 1 { return false; }
        if self.headlight_pct < 0 || self.headlight_pct > 100 { return false; }
        if self.gait_step_height_mm < 20 || self.gait_step_height_mm > 180 { return false; }
        if self.aux_port_idx < 0 || self.aux_port_idx > 7 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.payload_rail_bit);
        wros_write_i32_le(out, 8, self.lidar_power_bit);
        wros_write_i32_le(out, 12, self.headlight_pct);
        wros_write_i32_le(out, 16, self.gait_step_height_mm);
        wros_write_i32_le(out, 20, self.aux_port_idx);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            payload_rail_bit: wros_read_i32_le(data, 4),
            lidar_power_bit: wros_read_i32_le(data, 8),
            headlight_pct: wros_read_i32_le(data, 12),
            gait_step_height_mm: wros_read_i32_le(data, 16),
            aux_port_idx: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DeepRoboticsStateTelemetry {
    pub robot_mode_code: i32,
    pub imu_roll_mrad: i32,
    pub foot_contact_mask: i32,
    pub batt_voltage_mv: i32,
    pub joint_temp_mc: i32,
}
impl DeepRoboticsStateTelemetry {
    pub const MAGIC: i32 = 1464993540;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            robot_mode_code: 2,
            imu_roll_mrad: 8,
            foot_contact_mask: 10,
            batt_voltage_mv: 49500,
            joint_temp_mc: 43000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            robot_mode_code: 77,
            imu_roll_mrad: 8,
            foot_contact_mask: 10,
            batt_voltage_mv: 49500,
            joint_temp_mc: 43000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.robot_mode_code < 0 || self.robot_mode_code > 6 { return false; }
        if self.imu_roll_mrad < -1570 || self.imu_roll_mrad > 1570 { return false; }
        if self.foot_contact_mask < 0 || self.foot_contact_mask > 15 { return false; }
        if self.batt_voltage_mv < 36000 || self.batt_voltage_mv > 58800 { return false; }
        if self.joint_temp_mc < -10000 || self.joint_temp_mc > 95000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.robot_mode_code);
        wros_write_i32_le(out, 8, self.imu_roll_mrad);
        wros_write_i32_le(out, 12, self.foot_contact_mask);
        wros_write_i32_le(out, 16, self.batt_voltage_mv);
        wros_write_i32_le(out, 20, self.joint_temp_mc);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            robot_mode_code: wros_read_i32_le(data, 4),
            imu_roll_mrad: wros_read_i32_le(data, 8),
            foot_contact_mask: wros_read_i32_le(data, 12),
            batt_voltage_mv: wros_read_i32_le(data, 16),
            joint_temp_mc: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DeepRoboticsGaitModeClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DeepRoboticsGaitModeClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_locomotion_gait_io(&mut self, cmd: &DeepRoboticsGaitModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_locomotion_gait(&mut self, cmd: &DeepRoboticsGaitModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_locomotion_gait_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DeepRoboticsJointTorqueClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DeepRoboticsJointTorqueClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_leg_joint_command_io(&mut self, cmd: &DeepRoboticsJointTorqueCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_leg_joint_command(&mut self, cmd: &DeepRoboticsJointTorqueCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_leg_joint_command_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DeepRoboticsPayloadIoClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DeepRoboticsPayloadIoClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn configure_payload_rails_io(&mut self, cmd: &DeepRoboticsPayloadIoCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn configure_payload_rails(&mut self, cmd: &DeepRoboticsPayloadIoCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.configure_payload_rails_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DeepRoboticsStateTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DeepRoboticsStateTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_imu_and_contact_io(&mut self, cmd: &DeepRoboticsStateTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_imu_and_contact(&mut self, cmd: &DeepRoboticsStateTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_imu_and_contact_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",drdds,dr_sdk,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 2;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "Lite3.xml";
pub const MUJOCO_JOINT: &str = "FL_HipX_joint";
pub const MUJOCO_ACTUATOR: &str = "FL_HipX_joint_ctrl";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 19;
pub const MUJOCO_NV: usize = 18;
pub const MUJOCO_NU: usize = 12;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 42705;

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
