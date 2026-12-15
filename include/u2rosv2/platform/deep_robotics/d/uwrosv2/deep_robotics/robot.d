module uwrosv2.deep_robotics.robot;
public import uwrosv2.deep_robotics.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
enum uint DEFAULT_VERSION = 65792u;
enum uint DEFAULT_PROFILE_ID = 247606524u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 44;
enum size_t PROFILE_COUNT = 21;
enum size_t OFFICIAL_RECORD_COUNT = 44;
enum size_t OFFICIAL_CONSTANT_COUNT = 14;
enum size_t ROUTE_COUNT = 435;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 197;
enum size_t COMMAND_ROUTE_COUNT = 238;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_DR02_MONITOR_1_0_0 = 1560655757u;
enum uint PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708u;
enum uint PROFILE_DR02_PRO_1_4_0 = 2278995488u;
enum uint PROFILE_DR02_STD_SIM_1_2_0 = 4005795130u;
enum uint PROFILE_DR02_STD_1_3_0 = 2332643467u;
enum uint PROFILE_DRDDS_1_1_0 = 247606524u;
enum uint PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450u;
enum uint PROFILE_LITE3_UDP_0_1_0 = 2832499959u;
enum uint PROFILE_LITE3_1_3_0 = 3602970516u;
enum uint PROFILE_M20_MONITOR_1_0_0 = 2963382702u;
enum uint PROFILE_M20_PRO_1_4_1 = 2960084068u;
enum uint PROFILE_M20_1_4_1 = 1139889934u;
enum uint PROFILE_M20S_MONITOR_1_0_0 = 3213968151u;
enum uint PROFILE_M20S_1_4_1 = 13283751u;
enum uint PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645u;
enum uint PROFILE_S10_MONITOR_1_0_0 = 3586260183u;
enum uint PROFILE_S10_PIPER_1_0_0 = 1476170863u;
enum uint PROFILE_S10_1_4_1 = 422194407u;
enum uint PROFILE_X30_MONITOR_3_0_26 = 4011931858u;
enum uint PROFILE_X30_ROS1_4_0_0 = 3741754872u;
enum uint PROFILE_X30_UDP_2_2_90 = 83968907u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542u;
enum uint WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506u;
enum uint WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043u;
enum uint WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598u;
enum uint WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312u;
enum uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
enum uint WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664u;
enum uint WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733u;
enum uint WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903u;
enum uint WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839u;
enum uint WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406u;
enum uint WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958u;
enum uint WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262u;
enum uint WIRE_TYPE_DRDDS_MSG_STEER = 2889427812u;
enum uint WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608u;
enum uint WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268u;
enum uint WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866u;
enum uint WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479u;
enum uint WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825u;
enum uint WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622u;
enum uint WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911u;
enum uint WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382u;
enum uint WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626u;
enum uint WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198u;
enum uint WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445u;
enum uint WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359u;
enum uint WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271u;
enum uint WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254u;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2;
enum int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3;
enum int CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1;
enum int CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2;
enum int CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1;
enum int CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2;
enum int CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1;
enum int CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0;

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
        ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,"
    ];
    static immutable string[1] cmd = [
        ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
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
    uint uwrosv2_d_plat_deep_robotics_version();
    uint uwrosv2_d_plat_deep_robotics_profile();
    uint uwrosv2_d_plat_deep_robotics_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_deep_robotics_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_deep_robotics_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_deep_robotics_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_deep_robotics_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_deep_robotics_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[43] wire;
    private size_t[4] positions;
    private size_t wireSize;
    float roll;
    float yaw;
    float omega_z;
    float acc_z;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.roll = 0.25f;
        rec.yaw = -0.75f;
        rec.omega_z = 1.5f;
        rec.acc_z = 9.5f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_roll(data, rec.roll, &rec.positions[0])) return false;
        if (!read_yaw(data, rec.yaw, &rec.positions[1])) return false;
        if (!read_omega_z(data, rec.omega_z, &rec.positions[2])) return false;
        if (!read_acc_z(data, rec.acc_z, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = roll; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+3-k]; outBuf[at0+3-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 12;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = yaw; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+3-k]; outBuf[at1+3-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 24;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = omega_z; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+3-k]; outBuf[at2+3-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 36;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = acc_z; ulong rawB = cv.u;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+3-k]; outBuf[at3+3-k] = t;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_deep_robotics_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_deep_robotics_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_deep_robotics_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[43] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 12;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int DR_MODE_PASSIVE = 0;
enum int DR_MODE_STAND_UP = 1;
enum int DR_MODE_TROT = 2;
enum int DR_MODE_JOINT_RT = 4;
enum int DR_GAIT_NORMAL = 0;
enum int DR_GAIT_STAIRS = 1;
enum int DR_PAYLOAD_POWER_ON = 1;
enum int DR_IMU_NOMINAL = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct DeepRoboticsGaitModeCmd {
    enum int MAGIC = 1464993537;
    int robotModeCode;
    int gaitTypeCode;
    int bodyHeightMm;
    int standEnableBit;
    int watchdogMs;
    @nogc nothrow static DeepRoboticsGaitModeCmd sample() {
        DeepRoboticsGaitModeCmd r;
        r.robotModeCode = 2;
        r.gaitTypeCode = 1;
        r.bodyHeightMm = 320;
        r.standEnableBit = 1;
        r.watchdogMs = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeCode < 0 || robotModeCode > 6) return false;
        if (gaitTypeCode < 0 || gaitTypeCode > 4) return false;
        if (bodyHeightMm < 180 || bodyHeightMm > 480) return false;
        if (standEnableBit < 0 || standEnableBit > 1) return false;
        if (watchdogMs < 10 || watchdogMs > 2000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeCode);
        wrosWriteI32Le(outBuf, 8, gaitTypeCode);
        wrosWriteI32Le(outBuf, 12, bodyHeightMm);
        wrosWriteI32Le(outBuf, 16, standEnableBit);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DeepRoboticsGaitModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeCode = wrosReadI32Le(data, 4);
        outRec.gaitTypeCode = wrosReadI32Le(data, 8);
        outRec.bodyHeightMm = wrosReadI32Le(data, 12);
        outRec.standEnableBit = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DeepRoboticsJointTorqueCmd {
    enum int MAGIC = 1464993538;
    int legIndex;
    int jointIndex;
    int posQMrad;
    int velDqMradS;
    int torqueFfMnm;
    @nogc nothrow static DeepRoboticsJointTorqueCmd sample() {
        DeepRoboticsJointTorqueCmd r;
        r.legIndex = 0;
        r.jointIndex = 2;
        r.posQMrad = -780;
        r.velDqMradS = 1500;
        r.torqueFfMnm = 12000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (legIndex < 0 || legIndex > 3) return false;
        if (jointIndex < 0 || jointIndex > 11) return false;
        if (posQMrad < -3142 || posQMrad > 3142) return false;
        if (velDqMradS < -12000 || velDqMradS > 12000) return false;
        if (torqueFfMnm < -80000 || torqueFfMnm > 80000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, legIndex);
        wrosWriteI32Le(outBuf, 8, jointIndex);
        wrosWriteI32Le(outBuf, 12, posQMrad);
        wrosWriteI32Le(outBuf, 16, velDqMradS);
        wrosWriteI32Le(outBuf, 20, torqueFfMnm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DeepRoboticsJointTorqueCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.legIndex = wrosReadI32Le(data, 4);
        outRec.jointIndex = wrosReadI32Le(data, 8);
        outRec.posQMrad = wrosReadI32Le(data, 12);
        outRec.velDqMradS = wrosReadI32Le(data, 16);
        outRec.torqueFfMnm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DeepRoboticsPayloadIoCmd {
    enum int MAGIC = 1464993539;
    int payloadRailBit;
    int lidarPowerBit;
    int headlightPct;
    int gaitStepHeightMm;
    int auxPortIdx;
    @nogc nothrow static DeepRoboticsPayloadIoCmd sample() {
        DeepRoboticsPayloadIoCmd r;
        r.payloadRailBit = 1;
        r.lidarPowerBit = 1;
        r.headlightPct = 75;
        r.gaitStepHeightMm = 90;
        r.auxPortIdx = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (payloadRailBit < 0 || payloadRailBit > 1) return false;
        if (lidarPowerBit < 0 || lidarPowerBit > 1) return false;
        if (headlightPct < 0 || headlightPct > 100) return false;
        if (gaitStepHeightMm < 20 || gaitStepHeightMm > 180) return false;
        if (auxPortIdx < 0 || auxPortIdx > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, payloadRailBit);
        wrosWriteI32Le(outBuf, 8, lidarPowerBit);
        wrosWriteI32Le(outBuf, 12, headlightPct);
        wrosWriteI32Le(outBuf, 16, gaitStepHeightMm);
        wrosWriteI32Le(outBuf, 20, auxPortIdx);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DeepRoboticsPayloadIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.payloadRailBit = wrosReadI32Le(data, 4);
        outRec.lidarPowerBit = wrosReadI32Le(data, 8);
        outRec.headlightPct = wrosReadI32Le(data, 12);
        outRec.gaitStepHeightMm = wrosReadI32Le(data, 16);
        outRec.auxPortIdx = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DeepRoboticsStateTelemetry {
    enum int MAGIC = 1464993540;
    int robotModeCode;
    int imuRollMrad;
    int footContactMask;
    int battVoltageMv;
    int jointTempMc;
    @nogc nothrow static DeepRoboticsStateTelemetry sample() {
        DeepRoboticsStateTelemetry r;
        r.robotModeCode = 2;
        r.imuRollMrad = 8;
        r.footContactMask = 10;
        r.battVoltageMv = 49500;
        r.jointTempMc = 43000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeCode < 0 || robotModeCode > 6) return false;
        if (imuRollMrad < -1570 || imuRollMrad > 1570) return false;
        if (footContactMask < 0 || footContactMask > 15) return false;
        if (battVoltageMv < 36000 || battVoltageMv > 58800) return false;
        if (jointTempMc < -10000 || jointTempMc > 95000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeCode);
        wrosWriteI32Le(outBuf, 8, imuRollMrad);
        wrosWriteI32Le(outBuf, 12, footContactMask);
        wrosWriteI32Le(outBuf, 16, battVoltageMv);
        wrosWriteI32Le(outBuf, 20, jointTempMc);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DeepRoboticsStateTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeCode = wrosReadI32Le(data, 4);
        outRec.imuRollMrad = wrosReadI32Le(data, 8);
        outRec.footContactMask = wrosReadI32Le(data, 12);
        outRec.battVoltageMv = wrosReadI32Le(data, 16);
        outRec.jointTempMc = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DeepRoboticsGaitModeClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setLocomotionGait(ref const DeepRoboticsGaitModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DeepRoboticsJointTorqueClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendLegJointCommand(ref const DeepRoboticsJointTorqueCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DeepRoboticsPayloadIoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint configurePayloadRails(ref const DeepRoboticsPayloadIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DeepRoboticsStateTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeImuAndContact(ref const DeepRoboticsStateTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_MODEL = "Lite3.xml";
enum string MUJOCO_JOINT = "FL_HipX_joint";
enum string MUJOCO_ACTUATOR = "FL_HipX_joint_ctrl";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 19;
enum size_t MUJOCO_NV = 18;
enum size_t MUJOCO_NU = 12;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",drdds,dr_sdk,"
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
