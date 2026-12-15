module uwrosv2.booster.robot;
public import uwrosv2.booster.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1";
enum uint DEFAULT_VERSION = 0u;
enum uint DEFAULT_PROFILE_ID = 1381128135u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 44;
enum size_t PROFILE_COUNT = 3;
enum size_t OFFICIAL_RECORD_COUNT = 44;
enum size_t OFFICIAL_CONSTANT_COUNT = 22;
enum size_t ROUTE_COUNT = 256;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 77;
enum size_t COMMAND_ROUTE_COUNT = 179;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_DDS_0_1_0 = 2156572553u;
enum uint PROFILE_ROBOCUP_0_0_0 = 3719475107u;
enum uint PROFILE_ROS2_0_0_0 = 1381128135u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER = 133884411u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG = 921379441u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE = 1212298560u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND = 1328383740u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG = 1539807115u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE = 1566055396u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD = 1574650312u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE = 1590628540u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD = 1741710169u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG = 1759816953u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID = 1794595277u;
enum uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS = 1896550415u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE = 1912194301u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS = 2035415419u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST = 2423911084u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG = 2625770875u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST = 2949663358u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG = 3202059037u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE = 3345205692u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM = 3398891788u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE = 3714408117u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE = 3785134926u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE = 3951959874u;
enum uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG = 4207518768u;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK = 1;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END = 1;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START = 1;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP = 1;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN = 2;
enum int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING = 1;
enum int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP = 3;
enum int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL = 0;
enum int CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL = 1;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;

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
        ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,"
    ];
    static immutable string[1] cmd = [
        ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,"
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
    uint uwrosv2_d_plat_booster_version();
    uint uwrosv2_d_plat_booster_profile();
    uint uwrosv2_d_plat_booster_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_booster_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_booster_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_booster_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_booster_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_booster_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[43] wire;
    private size_t[3] positions;
    private size_t wireSize;
    float rpy;
    float gyro;
    float acc;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.rpy = 0.25f;
        rec.gyro = -1.5f;
        rec.acc = 9.75f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_rpy(data, 1, rec.rpy, &rec.positions[0])) return false;
        if (!read_gyro(data, 1, rec.gyro, &rec.positions[1])) return false;
        if (!read_acc(data, 1, rec.acc, &rec.positions[2])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 8;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = rpy; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+3-k]; outBuf[at0+3-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 20;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = gyro; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+3-k]; outBuf[at1+3-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 32;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = acc; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+3-k]; outBuf[at2+3-k] = t;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_booster_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_booster_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_booster_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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

enum size_t DOMAIN_DOF = 23;
enum uint DOMAIN_CONTROL_HZ = 500u;
enum int BOOSTER_MODE_DAMPING = 0;
enum int BOOSTER_MODE_PREPARE = 1;
enum int BOOSTER_MODE_WALKING = 2;
enum int BOOSTER_MODE_CUSTOM = 3;
enum int BOOSTER_HAND_LEFT = 0;
enum int BOOSTER_HAND_RIGHT = 1;
enum int BOOSTER_LED_READY = 2;
enum int BOOSTER_SUBTITLE_EN = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct BoosterLocoModeCmd {
    enum int MAGIC = 1464992769;
    int locoModeCode;
    int prepareHeightMm;
    int gaitEnableBit;
    int recoverTriggerBit;
    int apiTokenId;
    @nogc nothrow static BoosterLocoModeCmd sample() {
        BoosterLocoModeCmd r;
        r.locoModeCode = 2;
        r.prepareHeightMm = 680;
        r.gaitEnableBit = 1;
        r.recoverTriggerBit = 0;
        r.apiTokenId = 2001;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (locoModeCode < 0 || locoModeCode > 5) return false;
        if (prepareHeightMm < 200 || prepareHeightMm > 900) return false;
        if (gaitEnableBit < 0 || gaitEnableBit > 1) return false;
        if (recoverTriggerBit < 0 || recoverTriggerBit > 1) return false;
        if (apiTokenId < 1000 || apiTokenId > 9999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, locoModeCode);
        wrosWriteI32Le(outBuf, 8, prepareHeightMm);
        wrosWriteI32Le(outBuf, 12, gaitEnableBit);
        wrosWriteI32Le(outBuf, 16, recoverTriggerBit);
        wrosWriteI32Le(outBuf, 20, apiTokenId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out BoosterLocoModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.locoModeCode = wrosReadI32Le(data, 4);
        outRec.prepareHeightMm = wrosReadI32Le(data, 8);
        outRec.gaitEnableBit = wrosReadI32Le(data, 12);
        outRec.recoverTriggerBit = wrosReadI32Le(data, 16);
        outRec.apiTokenId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct BoosterLowMotorCmd {
    enum int MAGIC = 1464992770;
    int motorSlotIdx;
    int posQMrad;
    int velDqMradS;
    int kpGainMilli;
    int kdGainMilli;
    @nogc nothrow static BoosterLowMotorCmd sample() {
        BoosterLowMotorCmd r;
        r.motorSlotIdx = 4;
        r.posQMrad = 350;
        r.velDqMradS = 900;
        r.kpGainMilli = 45000;
        r.kdGainMilli = 2500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motorSlotIdx < 0 || motorSlotIdx > 22) return false;
        if (posQMrad < -3142 || posQMrad > 3142) return false;
        if (velDqMradS < -8000 || velDqMradS > 8000) return false;
        if (kpGainMilli < 0 || kpGainMilli > 500000) return false;
        if (kdGainMilli < 0 || kdGainMilli > 50000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motorSlotIdx);
        wrosWriteI32Le(outBuf, 8, posQMrad);
        wrosWriteI32Le(outBuf, 12, velDqMradS);
        wrosWriteI32Le(outBuf, 16, kpGainMilli);
        wrosWriteI32Le(outBuf, 20, kdGainMilli);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out BoosterLowMotorCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motorSlotIdx = wrosReadI32Le(data, 4);
        outRec.posQMrad = wrosReadI32Le(data, 8);
        outRec.velDqMradS = wrosReadI32Le(data, 12);
        outRec.kpGainMilli = wrosReadI32Le(data, 16);
        outRec.kdGainMilli = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct BoosterHeadHandAuxCmd {
    enum int MAGIC = 1464992771;
    int handSideCode;
    int headPitchMrad;
    int headYawMrad;
    int handClosePermille;
    int ledPatternCode;
    @nogc nothrow static BoosterHeadHandAuxCmd sample() {
        BoosterHeadHandAuxCmd r;
        r.handSideCode = 0;
        r.headPitchMrad = 150;
        r.headYawMrad = -100;
        r.handClosePermille = 500;
        r.ledPatternCode = 2;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (handSideCode < 0 || handSideCode > 1) return false;
        if (headPitchMrad < -600 || headPitchMrad > 600) return false;
        if (headYawMrad < -1200 || headYawMrad > 1200) return false;
        if (handClosePermille < 0 || handClosePermille > 1000) return false;
        if (ledPatternCode < 0 || ledPatternCode > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, handSideCode);
        wrosWriteI32Le(outBuf, 8, headPitchMrad);
        wrosWriteI32Le(outBuf, 12, headYawMrad);
        wrosWriteI32Le(outBuf, 16, handClosePermille);
        wrosWriteI32Le(outBuf, 20, ledPatternCode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out BoosterHeadHandAuxCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.handSideCode = wrosReadI32Le(data, 4);
        outRec.headPitchMrad = wrosReadI32Le(data, 8);
        outRec.headYawMrad = wrosReadI32Le(data, 12);
        outRec.handClosePermille = wrosReadI32Le(data, 16);
        outRec.ledPatternCode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct BoosterDiagTelemetry {
    enum int MAGIC = 1464992772;
    int locoModeCode;
    int imuPitchMrad;
    int bodyVxMmS;
    int battSocPct;
    int tempMaxMc;
    @nogc nothrow static BoosterDiagTelemetry sample() {
        BoosterDiagTelemetry r;
        r.locoModeCode = 2;
        r.imuPitchMrad = 12;
        r.bodyVxMmS = 800;
        r.battSocPct = 89;
        r.tempMaxMc = 41200;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (locoModeCode < 0 || locoModeCode > 5) return false;
        if (imuPitchMrad < -1570 || imuPitchMrad > 1570) return false;
        if (bodyVxMmS < -2000 || bodyVxMmS > 2500) return false;
        if (battSocPct < 0 || battSocPct > 100) return false;
        if (tempMaxMc < -10000 || tempMaxMc > 95000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, locoModeCode);
        wrosWriteI32Le(outBuf, 8, imuPitchMrad);
        wrosWriteI32Le(outBuf, 12, bodyVxMmS);
        wrosWriteI32Le(outBuf, 16, battSocPct);
        wrosWriteI32Le(outBuf, 20, tempMaxMc);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out BoosterDiagTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.locoModeCode = wrosReadI32Le(data, 4);
        outRec.imuPitchMrad = wrosReadI32Le(data, 8);
        outRec.bodyVxMmS = wrosReadI32Le(data, 12);
        outRec.battSocPct = wrosReadI32Le(data, 16);
        outRec.tempMaxMc = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct BoosterLocoModeClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint changeLocomotionMode(ref const BoosterLocoModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct BoosterLowMotorClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint publishLowLevelMotorCmd(ref const BoosterLowMotorCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct BoosterHeadHandAuxClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint rotateHeadAndControlHand(ref const BoosterHeadHandAuxCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct BoosterDiagTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeImuAndMotorDiag(ref const BoosterDiagTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "AAHead_yaw";
enum string MUJOCO_ACTUATOR = "AAHead_yaw";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 30;
enum size_t MUJOCO_NV = 29;
enum size_t MUJOCO_NU = 23;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",booster_interface,booster_robotics_sdk,"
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
