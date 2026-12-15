module uwrosv2.fourier.robot;
public import uwrosv2.fourier.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1";
enum uint DEFAULT_VERSION = 262401u;
enum uint DEFAULT_PROFILE_ID = 2370013281u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 45;
enum size_t PROFILE_COUNT = 107;
enum size_t OFFICIAL_RECORD_COUNT = 45;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 7172;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 229;
enum size_t COMMAND_ROUTE_COUNT = 6943;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_AURORA_CLIENT_0_1_1 = 2892376631u;
enum uint PROFILE_AURORA_CLIENT_0_1_8 = 2741378060u;
enum uint PROFILE_AURORA_1_3_0 = 2011830247u;
enum uint PROFILE_AURORA_1_3_0_MAIN = 2376261751u;
enum uint PROFILE_AURORA_4_0_6 = 3978289731u;
enum uint PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892u;
enum uint PROFILE_AURORA_4_1_0 = 2353235662u;
enum uint PROFILE_AURORA_4_1_1 = 2370013281u;
enum uint PROFILE_AURORA_4_1_1_PREMERGE = 3803469215u;
enum uint PROFILE_DEXHAND_0_2_2 = 2943553531u;
enum uint PROFILE_DEXHAND_0_2_4 = 3044219245u;
enum uint PROFILE_DHX_0_0_2 = 1420821209u;
enum uint PROFILE_DYNALINK_GR1_0_0_0 = 1436029982u;
enum uint PROFILE_DYNALINK_GR2_0_0_0 = 1218649427u;
enum uint PROFILE_DYNALINK_M4_0_0_0 = 1017925311u;
enum uint PROFILE_DYNALINK_N1_4_0_0 = 3786196247u;
enum uint PROFILE_FSA_CPP_2_0_0_2 = 1514622335u;
enum uint PROFILE_FSA_CPP_3_0_0_15 = 411255628u;
enum uint PROFILE_FSA_0_1_1 = 578879137u;
enum uint PROFILE_FSA_0_2_4 = 3668693491u;
enum uint PROFILE_FSA_0_2_6 = 3702248729u;
enum uint PROFILE_FSA_0_2_7 = 3685471110u;
enum uint PROFILE_FSA_0_2_8 = 3870024919u;
enum uint PROFILE_FSA_0_2_9 = 3853247300u;
enum uint PROFILE_FSA_0_3_1 = 4174293867u;
enum uint PROFILE_FSA_0_3_10 = 139968577u;
enum uint PROFILE_FSA_0_3_11 = 123190958u;
enum uint PROFILE_FSA_0_3_12 = 106413339u;
enum uint PROFILE_FSA_0_3_13 = 89635720u;
enum uint PROFILE_FSA_0_3_14 = 207079053u;
enum uint PROFILE_FSA_0_3_15 = 190301434u;
enum uint PROFILE_FSA_0_3_16 = 173523815u;
enum uint PROFILE_FSA_0_3_17 = 156746196u;
enum uint PROFILE_FSA_0_3_2 = 4191071486u;
enum uint PROFILE_FSA_0_3_3 = 4207849105u;
enum uint PROFILE_FSA_0_3_6 = 4258181962u;
enum uint PROFILE_FSA_0_3_7 = 4274959581u;
enum uint PROFILE_FSA_0_3_8 = 4023295296u;
enum uint PROFILE_FSA_0_3_9 = 4040072915u;
enum uint PROFILE_GRX_CLIENT_0_1_0 = 2637727115u;
enum uint PROFILE_GRX_CLIENT_0_1_1 = 2620949496u;
enum uint PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543u;
enum uint PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448u;
enum uint PROFILE_GRX_CLIENT_0_1_2 = 2671282353u;
enum uint PROFILE_GRX_CLIENT_0_1_3 = 2654504734u;
enum uint PROFILE_GRX_CLIENT_0_1_4 = 2704837591u;
enum uint PROFILE_GRX_CLIENT_0_1_5 = 2688059972u;
enum uint PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493u;
enum uint PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320u;
enum uint PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136u;
enum uint PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374u;
enum uint PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231u;
enum uint PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612u;
enum uint PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469u;
enum uint PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850u;
enum uint PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707u;
enum uint PROFILE_GRX_DDS_0_1_0B0 = 89502285u;
enum uint PROFILE_GRX_DDS_0_1_2B0 = 3666791687u;
enum uint PROFILE_GRX_DDS_0_1_3B0 = 3818782136u;
enum uint PROFILE_GRX_DDS_0_1_4B0 = 1216222561u;
enum uint PROFILE_GRX_DDS_0_1_5B0 = 3795812666u;
enum uint PROFILE_GRX_DDS_0_1_6B0 = 2645976731u;
enum uint PROFILE_GRX_DDS_0_1_7B0 = 660877708u;
enum uint PROFILE_GRX_DDS_0_1_8B0 = 2353285429u;
enum uint PROFILE_GRX_DDS_0_1_9B0 = 627565646u;
enum uint PROFILE_GRX_DDS_0_2_1A0 = 2549930728u;
enum uint PROFILE_GRX_DDS_0_2_2A0 = 1206630649u;
enum uint PROFILE_GRX_DDS_0_2_3A0 = 986543986u;
enum uint PROFILE_GRX_DDS_0_2_3B0 = 885731177u;
enum uint PROFILE_GRX_DDS_0_2_4A0 = 1643297115u;
enum uint PROFILE_GRX_DDS_0_2_4B0 = 3488290752u;
enum uint PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059u;
enum uint PROFILE_GRX_DDS_0_2_5B0 = 1178422479u;
enum uint PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604u;
enum uint PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461u;
enum uint PROFILE_GRX_DDS_0_2_6B0 = 2328258414u;
enum uint PROFILE_GRX_DDS_0_2_7A0 = 2007358942u;
enum uint PROFILE_GRX_DDS_0_2_7B0 = 1906546133u;
enum uint PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290u;
enum uint PROFILE_GRX_DDS_0_2_8A0 = 2622535367u;
enum uint PROFILE_GRX_DDS_0_2_8B0 = 172561708u;
enum uint PROFILE_GRX_DEPLOY_0_0_0 = 1209231448u;
enum uint PROFILE_NOETIC_0_0_0 = 2478883527u;
enum uint PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993u;
enum uint PROFILE_ROCS_1_1_3 = 2261680913u;
enum uint PROFILE_ROCS_1_1_4 = 2278458532u;
enum uint PROFILE_ROCS_1_2_0 = 341653109u;
enum uint PROFILE_ROCS_1_2_1 = 324875490u;
enum uint PROFILE_ROCS_1_2_2 = 308097871u;
enum uint PROFILE_ROCS_1_2_3 = 291320252u;
enum uint PROFILE_ROCS_1_2_4 = 274542633u;
enum uint PROFILE_ROCS_1_2_6 = 240987395u;
enum uint PROFILE_ROCS_1_2_7 = 224209776u;
enum uint PROFILE_ROCS_1_2_8 = 475874061u;
enum uint PROFILE_ROCS_1_3_0 = 2910900622u;
enum uint PROFILE_ROCS_1_3_1 = 2927678241u;
enum uint PROFILE_ROCS_1_3_10 = 3318498243u;
enum uint PROFILE_ROCS_1_3_11 = 3301720624u;
enum uint PROFILE_ROCS_1_3_2 = 2877345384u;
enum uint PROFILE_ROCS_1_3_3 = 2894123003u;
enum uint PROFILE_ROCS_1_3_4 = 2978011098u;
enum uint PROFILE_ROCS_1_3_5 = 2994788717u;
enum uint PROFILE_ROCS_1_3_6 = 2944455860u;
enum uint PROFILE_ROCS_1_3_7 = 2961233479u;
enum uint PROFILE_ROCS_1_3_8 = 2776679670u;
enum uint PROFILE_ROCS_1_3_9 = 2793457289u;
enum uint PROFILE_WEBOTS_0_0_1 = 2437704512u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799u;
enum uint WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350u;
enum uint WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106u;
enum uint WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324u;
enum int CONST_FOURIER_FSMSTATE_PASSIVE = 0;
enum int CONST_FOURIER_FSMSTATE_PD_STAND = 1;
enum int CONST_FOURIER_FSMSTATE_WALK = 2;
enum int CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10;
enum int CONST_FOURIER_UPPERBODYMODE_IDLE = 0;
enum int CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1;
enum int CONST_FOURIER_HANDSIDE_LEFT = 0;
enum int CONST_FOURIER_HANDSIDE_RIGHT = 1;
enum int CONST_FOURIER_CONTROLMODE_TORQUE = 0;
enum int CONST_FOURIER_CONTROLMODE_VELOCITY = 1;
enum int CONST_FOURIER_CONTROLMODE_POSITION = 2;
enum int CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3;
enum int CONST_FOURIER_AURORASTATUS_OK = 0;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,"
    ];
    static immutable string[1] cmd = [
        ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_fourier_version();
    uint uwrosv2_d_plat_fourier_profile();
    uint uwrosv2_d_plat_fourier_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_fourier_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_fourier_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fourier_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fourier_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fourier_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[5] positions;
    private size_t wireSize;
    long timestamp;
    double q;
    double q_dot;
    double lf_touch;
    double rf_touch;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.timestamp = 4294967302L;
        rec.q = -0.125;
        rec.q_dot = 0.5;
        rec.lf_touch = 0.25;
        rec.rf_touch = 0.75;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_timestamp(data, rec.timestamp, &rec.positions[0])) return false;
        if (!read_q(data, 1, rec.q, &rec.positions[1])) return false;
        if (!read_q_dot(data, 1, rec.q_dot, &rec.positions[2])) return false;
        if (!read_lf_touch(data, rec.lf_touch, &rec.positions[3])) return false;
        if (!read_rf_touch(data, rec.rf_touch, &rec.positions[4])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 8;
        {
            ulong rawB = cast(ulong)timestamp;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 56) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at0 + 4] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at0 + 5] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 6] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 7] = cast(ubyte)((rawB >> 0) & 0xffUL);
        }
        size_t at1 = wireSize ? positions[1] : 28;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = q; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 56) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at1 + 4] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at1 + 5] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 6] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 7] = cast(ubyte)((rawB >> 0) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 44;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = q_dot; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 56) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at2 + 4] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at2 + 5] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 6] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 7] = cast(ubyte)((rawB >> 0) & 0xffUL);
        }
        size_t at3 = wireSize ? positions[3] : 132;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = lf_touch; ulong rawB = cv.u;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 56) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at3 + 4] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at3 + 5] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 6] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 7] = cast(ubyte)((rawB >> 0) & 0xffUL);
        }
        size_t at4 = wireSize ? positions[4] : 140;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = rf_touch; ulong rawB = cv.u;
            outBuf[at4 + 0] = cast(ubyte)((rawB >> 56) & 0xffUL);
            outBuf[at4 + 1] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at4 + 2] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at4 + 3] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at4 + 4] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at4 + 5] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at4 + 6] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at4 + 7] = cast(ubyte)((rawB >> 0) & 0xffUL);
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_fourier_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_fourier_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fourier_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[2048] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 32;
enum uint DOMAIN_CONTROL_HZ = 500u;
enum int FOURIER_FSM_PASSIVE = 0;
enum int FOURIER_FSM_STAND_UP = 1;
enum int FOURIER_FSM_WALK = 2;
enum int FOURIER_FSM_RL_CONTROL = 10;
enum int FOURIER_PD_LOW_LEVEL = 1;
enum int FOURIER_HAND_LEFT = 0;
enum int FOURIER_HAND_RIGHT = 1;
enum int FOURIER_UPPER_ACTIVE = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct FourierFsmStateCmd {
    enum int MAGIC = 1464995073;
    int fsmStateCode;
    int upperModeCode;
    int vxCmdMmS;
    int vyawMradS;
    int safetyStandBit;
    @nogc nothrow static FourierFsmStateCmd sample() {
        FourierFsmStateCmd r;
        r.fsmStateCode = 2;
        r.upperModeCode = 1;
        r.vxCmdMmS = 500;
        r.vyawMradS = 0;
        r.safetyStandBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (fsmStateCode < 0 || fsmStateCode > 12) return false;
        if (upperModeCode < 0 || upperModeCode > 4) return false;
        if (vxCmdMmS < -1500 || vxCmdMmS > 2000) return false;
        if (vyawMradS < -1500 || vyawMradS > 1500) return false;
        if (safetyStandBit < 0 || safetyStandBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, fsmStateCode);
        wrosWriteI32Le(outBuf, 8, upperModeCode);
        wrosWriteI32Le(outBuf, 12, vxCmdMmS);
        wrosWriteI32Le(outBuf, 16, vyawMradS);
        wrosWriteI32Le(outBuf, 20, safetyStandBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FourierFsmStateCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.fsmStateCode = wrosReadI32Le(data, 4);
        outRec.upperModeCode = wrosReadI32Le(data, 8);
        outRec.vxCmdMmS = wrosReadI32Le(data, 12);
        outRec.vyawMradS = wrosReadI32Le(data, 16);
        outRec.safetyStandBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FourierWholeBodyPdCmd {
    enum int MAGIC = 1464995074;
    int bodySegmentCode;
    int jointIndex;
    int qDesMrad;
    int dqDesMradS;
    int kpGainMilli;
    @nogc nothrow static FourierWholeBodyPdCmd sample() {
        FourierWholeBodyPdCmd r;
        r.bodySegmentCode = 0;
        r.jointIndex = 5;
        r.qDesMrad = 250;
        r.dqDesMradS = 400;
        r.kpGainMilli = 120000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (bodySegmentCode < 0 || bodySegmentCode > 4) return false;
        if (jointIndex < 0 || jointIndex > 31) return false;
        if (qDesMrad < -3142 || qDesMrad > 3142) return false;
        if (dqDesMradS < -8000 || dqDesMradS > 8000) return false;
        if (kpGainMilli < 0 || kpGainMilli > 600000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, bodySegmentCode);
        wrosWriteI32Le(outBuf, 8, jointIndex);
        wrosWriteI32Le(outBuf, 12, qDesMrad);
        wrosWriteI32Le(outBuf, 16, dqDesMradS);
        wrosWriteI32Le(outBuf, 20, kpGainMilli);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FourierWholeBodyPdCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.bodySegmentCode = wrosReadI32Le(data, 4);
        outRec.jointIndex = wrosReadI32Le(data, 8);
        outRec.qDesMrad = wrosReadI32Le(data, 12);
        outRec.dqDesMradS = wrosReadI32Le(data, 16);
        outRec.kpGainMilli = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FourierDexHandCmd {
    enum int MAGIC = 1464995075;
    int handSideCode;
    int fingerIdx;
    int anglePermille;
    int forceCapMn;
    int speedPermille;
    @nogc nothrow static FourierDexHandCmd sample() {
        FourierDexHandCmd r;
        r.handSideCode = 1;
        r.fingerIdx = 0;
        r.anglePermille = 650;
        r.forceCapMn = 6000;
        r.speedPermille = 500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (handSideCode < 0 || handSideCode > 1) return false;
        if (fingerIdx < 0 || fingerIdx > 5) return false;
        if (anglePermille < 0 || anglePermille > 1000) return false;
        if (forceCapMn < 200 || forceCapMn > 20000) return false;
        if (speedPermille < 10 || speedPermille > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, handSideCode);
        wrosWriteI32Le(outBuf, 8, fingerIdx);
        wrosWriteI32Le(outBuf, 12, anglePermille);
        wrosWriteI32Le(outBuf, 16, forceCapMn);
        wrosWriteI32Le(outBuf, 20, speedPermille);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FourierDexHandCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.handSideCode = wrosReadI32Le(data, 4);
        outRec.fingerIdx = wrosReadI32Le(data, 8);
        outRec.anglePermille = wrosReadI32Le(data, 12);
        outRec.forceCapMn = wrosReadI32Le(data, 16);
        outRec.speedPermille = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FourierAuroraTelemetry {
    enum int MAGIC = 1464995076;
    int fsmStateCode;
    int baseVxMmS;
    int jointQMrad;
    int imuPitchMrad;
    int battSocPct;
    @nogc nothrow static FourierAuroraTelemetry sample() {
        FourierAuroraTelemetry r;
        r.fsmStateCode = 2;
        r.baseVxMmS = 495;
        r.jointQMrad = 248;
        r.imuPitchMrad = 15;
        r.battSocPct = 91;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (fsmStateCode < 0 || fsmStateCode > 12) return false;
        if (baseVxMmS < -2000 || baseVxMmS > 2500) return false;
        if (jointQMrad < -3142 || jointQMrad > 3142) return false;
        if (imuPitchMrad < -1570 || imuPitchMrad > 1570) return false;
        if (battSocPct < 0 || battSocPct > 100) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, fsmStateCode);
        wrosWriteI32Le(outBuf, 8, baseVxMmS);
        wrosWriteI32Le(outBuf, 12, jointQMrad);
        wrosWriteI32Le(outBuf, 16, imuPitchMrad);
        wrosWriteI32Le(outBuf, 20, battSocPct);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FourierAuroraTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.fsmStateCode = wrosReadI32Le(data, 4);
        outRec.baseVxMmS = wrosReadI32Le(data, 8);
        outRec.jointQMrad = wrosReadI32Le(data, 12);
        outRec.imuPitchMrad = wrosReadI32Le(data, 16);
        outRec.battSocPct = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FourierFsmLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setAuroraFsmState(ref const FourierFsmStateCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FourierWholeBodyPdClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setJointPdCommand(ref const FourierWholeBodyPdCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FourierDexHandClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setDexHandFingers(ref const FourierDexHandCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FourierAuroraTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeAuroraState(ref const FourierAuroraTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "left_hip_pitch_joint";
enum string MUJOCO_ACTUATOR = "left_hip_pitch_link";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 30;
enum size_t MUJOCO_NV = 29;
enum size_t MUJOCO_NU = 23;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",fourier_aurora,lcm_wire,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
