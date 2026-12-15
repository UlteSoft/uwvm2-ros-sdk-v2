//! Complete fourier Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.fourier.v1";
pub const DEFAULT_VERSION: u32 = 262401u32;
pub const DEFAULT_PROFILE_ID: u32 = 2370013281u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 45;
pub const PROFILE_COUNT: usize = 107;
pub const OFFICIAL_RECORD_COUNT: usize = 45;
pub const OFFICIAL_CONSTANT_COUNT: usize = 13;
pub const ROUTE_COUNT: usize = 7172;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 229;
pub const COMMAND_ROUTE_COUNT: usize = 6943;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_AURORA_CLIENT_0_1_1: u32 = 2892376631u32;
    pub const PROFILE_AURORA_CLIENT_0_1_8: u32 = 2741378060u32;
    pub const PROFILE_AURORA_1_3_0: u32 = 2011830247u32;
    pub const PROFILE_AURORA_1_3_0_MAIN: u32 = 2376261751u32;
    pub const PROFILE_AURORA_4_0_6: u32 = 3978289731u32;
    pub const PROFILE_AURORA_4_0_6_INTEGRATION: u32 = 4240708892u32;
    pub const PROFILE_AURORA_4_1_0: u32 = 2353235662u32;
    pub const PROFILE_AURORA_4_1_1: u32 = 2370013281u32;
    pub const PROFILE_AURORA_4_1_1_PREMERGE: u32 = 3803469215u32;
    pub const PROFILE_DEXHAND_0_2_2: u32 = 2943553531u32;
    pub const PROFILE_DEXHAND_0_2_4: u32 = 3044219245u32;
    pub const PROFILE_DHX_0_0_2: u32 = 1420821209u32;
    pub const PROFILE_DYNALINK_GR1_0_0_0: u32 = 1436029982u32;
    pub const PROFILE_DYNALINK_GR2_0_0_0: u32 = 1218649427u32;
    pub const PROFILE_DYNALINK_M4_0_0_0: u32 = 1017925311u32;
    pub const PROFILE_DYNALINK_N1_4_0_0: u32 = 3786196247u32;
    pub const PROFILE_FSA_CPP_2_0_0_2: u32 = 1514622335u32;
    pub const PROFILE_FSA_CPP_3_0_0_15: u32 = 411255628u32;
    pub const PROFILE_FSA_0_1_1: u32 = 578879137u32;
    pub const PROFILE_FSA_0_2_4: u32 = 3668693491u32;
    pub const PROFILE_FSA_0_2_6: u32 = 3702248729u32;
    pub const PROFILE_FSA_0_2_7: u32 = 3685471110u32;
    pub const PROFILE_FSA_0_2_8: u32 = 3870024919u32;
    pub const PROFILE_FSA_0_2_9: u32 = 3853247300u32;
    pub const PROFILE_FSA_0_3_1: u32 = 4174293867u32;
    pub const PROFILE_FSA_0_3_10: u32 = 139968577u32;
    pub const PROFILE_FSA_0_3_11: u32 = 123190958u32;
    pub const PROFILE_FSA_0_3_12: u32 = 106413339u32;
    pub const PROFILE_FSA_0_3_13: u32 = 89635720u32;
    pub const PROFILE_FSA_0_3_14: u32 = 207079053u32;
    pub const PROFILE_FSA_0_3_15: u32 = 190301434u32;
    pub const PROFILE_FSA_0_3_16: u32 = 173523815u32;
    pub const PROFILE_FSA_0_3_17: u32 = 156746196u32;
    pub const PROFILE_FSA_0_3_2: u32 = 4191071486u32;
    pub const PROFILE_FSA_0_3_3: u32 = 4207849105u32;
    pub const PROFILE_FSA_0_3_6: u32 = 4258181962u32;
    pub const PROFILE_FSA_0_3_7: u32 = 4274959581u32;
    pub const PROFILE_FSA_0_3_8: u32 = 4023295296u32;
    pub const PROFILE_FSA_0_3_9: u32 = 4040072915u32;
    pub const PROFILE_GRX_CLIENT_0_1_0: u32 = 2637727115u32;
    pub const PROFILE_GRX_CLIENT_0_1_1: u32 = 2620949496u32;
    pub const PROFILE_GRX_CLIENT_0_1_1_RC_3: u32 = 3537502543u32;
    pub const PROFILE_GRX_CLIENT_0_1_1_RC_6: u32 = 3453614448u32;
    pub const PROFILE_GRX_CLIENT_0_1_2: u32 = 2671282353u32;
    pub const PROFILE_GRX_CLIENT_0_1_3: u32 = 2654504734u32;
    pub const PROFILE_GRX_CLIENT_0_1_4: u32 = 2704837591u32;
    pub const PROFILE_GRX_CLIENT_0_1_5: u32 = 2688059972u32;
    pub const PROFILE_GRX_CLIENT_0_2_0_DEVEL: u32 = 2570195493u32;
    pub const PROFILE_GRX_CLIENT_0_2_0_MAIN: u32 = 4250951320u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A1: u32 = 2055065136u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A3: u32 = 2088620374u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A4: u32 = 2138953231u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A5: u32 = 2122175612u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A6: u32 = 2172508469u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A7: u32 = 2155730850u32;
    pub const PROFILE_GRX_CLIENT_0_2_0A8: u32 = 2206063707u32;
    pub const PROFILE_GRX_DDS_0_1_0B0: u32 = 89502285u32;
    pub const PROFILE_GRX_DDS_0_1_2B0: u32 = 3666791687u32;
    pub const PROFILE_GRX_DDS_0_1_3B0: u32 = 3818782136u32;
    pub const PROFILE_GRX_DDS_0_1_4B0: u32 = 1216222561u32;
    pub const PROFILE_GRX_DDS_0_1_5B0: u32 = 3795812666u32;
    pub const PROFILE_GRX_DDS_0_1_6B0: u32 = 2645976731u32;
    pub const PROFILE_GRX_DDS_0_1_7B0: u32 = 660877708u32;
    pub const PROFILE_GRX_DDS_0_1_8B0: u32 = 2353285429u32;
    pub const PROFILE_GRX_DDS_0_1_9B0: u32 = 627565646u32;
    pub const PROFILE_GRX_DDS_0_2_1A0: u32 = 2549930728u32;
    pub const PROFILE_GRX_DDS_0_2_2A0: u32 = 1206630649u32;
    pub const PROFILE_GRX_DDS_0_2_3A0: u32 = 986543986u32;
    pub const PROFILE_GRX_DDS_0_2_3B0: u32 = 885731177u32;
    pub const PROFILE_GRX_DDS_0_2_4A0: u32 = 1643297115u32;
    pub const PROFILE_GRX_DDS_0_2_4B0: u32 = 3488290752u32;
    pub const PROFILE_GRX_DDS_0_2_5_DEV1: u32 = 3026990059u32;
    pub const PROFILE_GRX_DDS_0_2_5B0: u32 = 1178422479u32;
    pub const PROFILE_GRX_DDS_0_2_6_DEV1: u32 = 3331445604u32;
    pub const PROFILE_GRX_DDS_0_2_6_DEV2: u32 = 3381778461u32;
    pub const PROFILE_GRX_DDS_0_2_6B0: u32 = 2328258414u32;
    pub const PROFILE_GRX_DDS_0_2_7A0: u32 = 2007358942u32;
    pub const PROFILE_GRX_DDS_0_2_7B0: u32 = 1906546133u32;
    pub const PROFILE_GRX_DDS_0_2_8_DEV1: u32 = 962966290u32;
    pub const PROFILE_GRX_DDS_0_2_8A0: u32 = 2622535367u32;
    pub const PROFILE_GRX_DDS_0_2_8B0: u32 = 172561708u32;
    pub const PROFILE_GRX_DEPLOY_0_0_0: u32 = 1209231448u32;
    pub const PROFILE_NOETIC_0_0_0: u32 = 2478883527u32;
    pub const PROFILE_NOETIC_0_0_0_FEATURE_STAND: u32 = 3090560993u32;
    pub const PROFILE_ROCS_1_1_3: u32 = 2261680913u32;
    pub const PROFILE_ROCS_1_1_4: u32 = 2278458532u32;
    pub const PROFILE_ROCS_1_2_0: u32 = 341653109u32;
    pub const PROFILE_ROCS_1_2_1: u32 = 324875490u32;
    pub const PROFILE_ROCS_1_2_2: u32 = 308097871u32;
    pub const PROFILE_ROCS_1_2_3: u32 = 291320252u32;
    pub const PROFILE_ROCS_1_2_4: u32 = 274542633u32;
    pub const PROFILE_ROCS_1_2_6: u32 = 240987395u32;
    pub const PROFILE_ROCS_1_2_7: u32 = 224209776u32;
    pub const PROFILE_ROCS_1_2_8: u32 = 475874061u32;
    pub const PROFILE_ROCS_1_3_0: u32 = 2910900622u32;
    pub const PROFILE_ROCS_1_3_1: u32 = 2927678241u32;
    pub const PROFILE_ROCS_1_3_10: u32 = 3318498243u32;
    pub const PROFILE_ROCS_1_3_11: u32 = 3301720624u32;
    pub const PROFILE_ROCS_1_3_2: u32 = 2877345384u32;
    pub const PROFILE_ROCS_1_3_3: u32 = 2894123003u32;
    pub const PROFILE_ROCS_1_3_4: u32 = 2978011098u32;
    pub const PROFILE_ROCS_1_3_5: u32 = 2994788717u32;
    pub const PROFILE_ROCS_1_3_6: u32 = 2944455860u32;
    pub const PROFILE_ROCS_1_3_7: u32 = 2961233479u32;
    pub const PROFILE_ROCS_1_3_8: u32 = 2776679670u32;
    pub const PROFILE_ROCS_1_3_9: u32 = 2793457289u32;
    pub const PROFILE_WEBOTS_0_0_1: u32 = 2437704512u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: u32 = 55612778u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: u32 = 266683178u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: u32 = 291363906u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: u32 = 330320585u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: u32 = 365132990u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: u32 = 439292324u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: u32 = 533032029u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: u32 = 576723152u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: u32 = 769455799u32;
    pub const WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: u32 = 869664793u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: u32 = 995209720u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: u32 = 1180376929u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: u32 = 1188020143u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: u32 = 1201726192u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: u32 = 1260248895u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: u32 = 1520577427u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: u32 = 1602578552u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: u32 = 1616528380u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: u32 = 1764886989u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: u32 = 1799113704u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: u32 = 1983510070u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: u32 = 2112844464u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: u32 = 2245434116u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: u32 = 2283311854u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: u32 = 2375212114u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: u32 = 2486149816u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: u32 = 2565791024u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: u32 = 2728161305u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: u32 = 2734410941u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: u32 = 2788916863u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: u32 = 2954359500u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: u32 = 3088926404u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: u32 = 3236017369u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: u32 = 3236428031u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: u32 = 3326552388u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: u32 = 3355762774u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: u32 = 3577675531u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: u32 = 3627151910u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: u32 = 4017605162u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: u32 = 4069950077u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: u32 = 4158059459u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: u32 = 4186617398u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: u32 = 4189478350u32;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: u32 = 4255332106u32;
    pub const WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: u32 = 4294830324u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_FOURIER_FSMSTATE_PASSIVE: i32 = 0i32;
    pub const CONST_FOURIER_FSMSTATE_PD_STAND: i32 = 1i32;
    pub const CONST_FOURIER_FSMSTATE_WALK: i32 = 2i32;
    pub const CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: i32 = 10i32;
    pub const CONST_FOURIER_UPPERBODYMODE_IDLE: i32 = 0i32;
    pub const CONST_FOURIER_UPPERBODYMODE_ACTUATED: i32 = 1i32;
    pub const CONST_FOURIER_HANDSIDE_LEFT: i32 = 0i32;
    pub const CONST_FOURIER_HANDSIDE_RIGHT: i32 = 1i32;
    pub const CONST_FOURIER_CONTROLMODE_TORQUE: i32 = 0i32;
    pub const CONST_FOURIER_CONTROLMODE_VELOCITY: i32 = 1i32;
    pub const CONST_FOURIER_CONTROLMODE_POSITION: i32 = 2i32;
    pub const CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: i32 = 3i32;
    pub const CONST_FOURIER_AURORASTATUS_OK: i32 = 0i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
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
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.fourier.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.fourier.v1")]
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
pub const SAMPLE_FRAME: [u8; 196] = [
    0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 2048],
    positions: [usize; 5],
    wire_len: usize,
    pub timestamp: i64,
    pub q: f64,
    pub q_dot: f64,
    pub lf_touch: f64,
    pub rf_touch: f64,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 196;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 2048], wire_len: 0, positions: [0; 5],
            timestamp: 4294967302i64,
            q: -0.125f64,
            q_dot: 0.5f64,
            lf_touch: 0.25f64,
            rf_touch: 0.75f64,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 5] = [
            (0, 0),
            (2, 1),
            (3, 1),
            (7, 0),
            (8, 0),
        ];
        let mut bits = [0u64; 5];
        let mut positions = [0usize; 5];
        let mut wire = [0u8; 2048];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            timestamp: bits[0] as i64,
            q: f64::from_bits(bits[1]),
            q_dot: f64::from_bits(bits[2]),
            lf_touch: f64::from_bits(bits[3]),
            rf_touch: f64::from_bits(bits[4]),
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 8 } else { self.positions[0] };
        out[at0..at0 + 8].copy_from_slice(&self.timestamp.to_be_bytes());
        let at1 = if self.wire_len == 0 { 28 } else { self.positions[1] };
        out[at1..at1 + 8].copy_from_slice(&self.q.to_be_bytes());
        let at2 = if self.wire_len == 0 { 44 } else { self.positions[2] };
        out[at2..at2 + 8].copy_from_slice(&self.q_dot.to_be_bytes());
        let at3 = if self.wire_len == 0 { 132 } else { self.positions[3] };
        out[at3..at3 + 8].copy_from_slice(&self.lf_touch.to_be_bytes());
        let at4 = if self.wire_len == 0 { 140 } else { self.positions[4] };
        out[at4..at4 + 8].copy_from_slice(&self.rf_touch.to_be_bytes());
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

pub const DOMAIN_DOF: usize = 32;
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const FOURIER_FSM_PASSIVE: i32 = 0;
pub const FOURIER_FSM_STAND_UP: i32 = 1;
pub const FOURIER_FSM_WALK: i32 = 2;
pub const FOURIER_FSM_RL_CONTROL: i32 = 10;
pub const FOURIER_PD_LOW_LEVEL: i32 = 1;
pub const FOURIER_HAND_LEFT: i32 = 0;
pub const FOURIER_HAND_RIGHT: i32 = 1;
pub const FOURIER_UPPER_ACTIVE: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FourierFsmStateCmd {
    pub fsm_state_code: i32,
    pub upper_mode_code: i32,
    pub vx_cmd_mm_s: i32,
    pub vyaw_mrad_s: i32,
    pub safety_stand_bit: i32,
}
impl FourierFsmStateCmd {
    pub const MAGIC: i32 = 1464995073;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            fsm_state_code: 2,
            upper_mode_code: 1,
            vx_cmd_mm_s: 500,
            vyaw_mrad_s: 0,
            safety_stand_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            fsm_state_code: 99,
            upper_mode_code: 1,
            vx_cmd_mm_s: 500,
            vyaw_mrad_s: 0,
            safety_stand_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.fsm_state_code < 0 || self.fsm_state_code > 12 { return false; }
        if self.upper_mode_code < 0 || self.upper_mode_code > 4 { return false; }
        if self.vx_cmd_mm_s < -1500 || self.vx_cmd_mm_s > 2000 { return false; }
        if self.vyaw_mrad_s < -1500 || self.vyaw_mrad_s > 1500 { return false; }
        if self.safety_stand_bit < 0 || self.safety_stand_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.fsm_state_code);
        wros_write_i32_le(out, 8, self.upper_mode_code);
        wros_write_i32_le(out, 12, self.vx_cmd_mm_s);
        wros_write_i32_le(out, 16, self.vyaw_mrad_s);
        wros_write_i32_le(out, 20, self.safety_stand_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            fsm_state_code: wros_read_i32_le(data, 4),
            upper_mode_code: wros_read_i32_le(data, 8),
            vx_cmd_mm_s: wros_read_i32_le(data, 12),
            vyaw_mrad_s: wros_read_i32_le(data, 16),
            safety_stand_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FourierWholeBodyPdCmd {
    pub body_segment_code: i32,
    pub joint_index: i32,
    pub q_des_mrad: i32,
    pub dq_des_mrad_s: i32,
    pub kp_gain_milli: i32,
}
impl FourierWholeBodyPdCmd {
    pub const MAGIC: i32 = 1464995074;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            body_segment_code: 0,
            joint_index: 5,
            q_des_mrad: 250,
            dq_des_mrad_s: 400,
            kp_gain_milli: 120000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            body_segment_code: 18,
            joint_index: 5,
            q_des_mrad: 250,
            dq_des_mrad_s: 400,
            kp_gain_milli: 120000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.body_segment_code < 0 || self.body_segment_code > 4 { return false; }
        if self.joint_index < 0 || self.joint_index > 31 { return false; }
        if self.q_des_mrad < -3142 || self.q_des_mrad > 3142 { return false; }
        if self.dq_des_mrad_s < -8000 || self.dq_des_mrad_s > 8000 { return false; }
        if self.kp_gain_milli < 0 || self.kp_gain_milli > 600000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.body_segment_code);
        wros_write_i32_le(out, 8, self.joint_index);
        wros_write_i32_le(out, 12, self.q_des_mrad);
        wros_write_i32_le(out, 16, self.dq_des_mrad_s);
        wros_write_i32_le(out, 20, self.kp_gain_milli);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            body_segment_code: wros_read_i32_le(data, 4),
            joint_index: wros_read_i32_le(data, 8),
            q_des_mrad: wros_read_i32_le(data, 12),
            dq_des_mrad_s: wros_read_i32_le(data, 16),
            kp_gain_milli: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FourierDexHandCmd {
    pub hand_side_code: i32,
    pub finger_idx: i32,
    pub angle_permille: i32,
    pub force_cap_mn: i32,
    pub speed_permille: i32,
}
impl FourierDexHandCmd {
    pub const MAGIC: i32 = 1464995075;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            hand_side_code: 1,
            finger_idx: 0,
            angle_permille: 650,
            force_cap_mn: 6000,
            speed_permille: 500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            hand_side_code: 6,
            finger_idx: 0,
            angle_permille: 650,
            force_cap_mn: 6000,
            speed_permille: 500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.hand_side_code < 0 || self.hand_side_code > 1 { return false; }
        if self.finger_idx < 0 || self.finger_idx > 5 { return false; }
        if self.angle_permille < 0 || self.angle_permille > 1000 { return false; }
        if self.force_cap_mn < 200 || self.force_cap_mn > 20000 { return false; }
        if self.speed_permille < 10 || self.speed_permille > 1000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.hand_side_code);
        wros_write_i32_le(out, 8, self.finger_idx);
        wros_write_i32_le(out, 12, self.angle_permille);
        wros_write_i32_le(out, 16, self.force_cap_mn);
        wros_write_i32_le(out, 20, self.speed_permille);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            hand_side_code: wros_read_i32_le(data, 4),
            finger_idx: wros_read_i32_le(data, 8),
            angle_permille: wros_read_i32_le(data, 12),
            force_cap_mn: wros_read_i32_le(data, 16),
            speed_permille: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FourierAuroraTelemetry {
    pub fsm_state_code: i32,
    pub base_vx_mm_s: i32,
    pub joint_q_mrad: i32,
    pub imu_pitch_mrad: i32,
    pub batt_soc_pct: i32,
}
impl FourierAuroraTelemetry {
    pub const MAGIC: i32 = 1464995076;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            fsm_state_code: 2,
            base_vx_mm_s: 495,
            joint_q_mrad: 248,
            imu_pitch_mrad: 15,
            batt_soc_pct: 91,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            fsm_state_code: 88,
            base_vx_mm_s: 495,
            joint_q_mrad: 248,
            imu_pitch_mrad: 15,
            batt_soc_pct: 91,
        }
    }
    pub fn validate(&self) -> bool {
        if self.fsm_state_code < 0 || self.fsm_state_code > 12 { return false; }
        if self.base_vx_mm_s < -2000 || self.base_vx_mm_s > 2500 { return false; }
        if self.joint_q_mrad < -3142 || self.joint_q_mrad > 3142 { return false; }
        if self.imu_pitch_mrad < -1570 || self.imu_pitch_mrad > 1570 { return false; }
        if self.batt_soc_pct < 0 || self.batt_soc_pct > 100 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.fsm_state_code);
        wros_write_i32_le(out, 8, self.base_vx_mm_s);
        wros_write_i32_le(out, 12, self.joint_q_mrad);
        wros_write_i32_le(out, 16, self.imu_pitch_mrad);
        wros_write_i32_le(out, 20, self.batt_soc_pct);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            fsm_state_code: wros_read_i32_le(data, 4),
            base_vx_mm_s: wros_read_i32_le(data, 8),
            joint_q_mrad: wros_read_i32_le(data, 12),
            imu_pitch_mrad: wros_read_i32_le(data, 16),
            batt_soc_pct: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FourierFsmLifecycleClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FourierFsmLifecycleClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_aurora_fsm_state_io(&mut self, cmd: &FourierFsmStateCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_aurora_fsm_state(&mut self, cmd: &FourierFsmStateCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_aurora_fsm_state_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FourierWholeBodyPdClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FourierWholeBodyPdClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_joint_pd_command_io(&mut self, cmd: &FourierWholeBodyPdCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_joint_pd_command(&mut self, cmd: &FourierWholeBodyPdCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_joint_pd_command_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FourierDexHandClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FourierDexHandClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_dex_hand_fingers_io(&mut self, cmd: &FourierDexHandCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_dex_hand_fingers(&mut self, cmd: &FourierDexHandCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_dex_hand_fingers_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FourierAuroraTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FourierAuroraTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_aurora_state_io(&mut self, cmd: &FourierAuroraTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_aurora_state(&mut self, cmd: &FourierAuroraTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_aurora_state_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",fourier_aurora,lcm_wire,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 2;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "left_hip_pitch_joint";
pub const MUJOCO_ACTUATOR: &str = "left_hip_pitch_link";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 30;
pub const MUJOCO_NV: usize = 29;
pub const MUJOCO_NU: usize = 23;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -82745;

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
