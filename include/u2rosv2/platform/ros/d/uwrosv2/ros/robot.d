module uwrosv2.ros.robot;
public import uwrosv2.ros.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros.v1";
enum uint DEFAULT_VERSION = 131072u;
enum uint DEFAULT_PROFILE_ID = 2483816442u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 2;
enum size_t OFFICIAL_RECORD_COUNT = 16;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 6;
enum size_t ROUTE_SAMPLE_COUNT = 6;
enum size_t FEEDBACK_ROUTE_COUNT = 2;
enum size_t COMMAND_ROUTE_COUNT = 4;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_COMMON_2_0_0 = 2483816442u;
enum uint PROFILE_ROS1_1_15_0 = 3097326217u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_QUATERNION = 1u;
enum int CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 = 1;
enum int CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 = 2;
enum int CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL = 3;
enum int CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES = 32;
enum int CONST_TF2_ROS_TF_STATIC_TRUE = 1;
enum int CONST_TF2_ROS_TF_STATIC_FALSE = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
enum int CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE = 1;
enum int CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES = 56;
enum int CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES = 56;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
enum int CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE = 0;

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
        ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/ros/read,"
    ];
    static immutable string[1] cmd = [
        ",/ros/publish,/ros/call,"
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
    uint uwrosv2_d_plat_ros_version();
    uint uwrosv2_d_plat_ros_profile();
    uint uwrosv2_d_plat_ros_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ros_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ros_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ros_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ros_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ros_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[39] wire;
    private size_t[4] positions;
    private size_t wireSize;
    double x;
    double y;
    double z;
    double w;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.x = 0.5;
        rec.y = -0.5;
        rec.z = 0.5;
        rec.w = 0.5;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_x(data, rec.x, &rec.positions[0])) return false;
        if (!read_y(data, rec.y, &rec.positions[1])) return false;
        if (!read_z(data, rec.z, &rec.positions[2])) return false;
        if (!read_w(data, rec.w, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = x; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at0 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at0 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at0 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at0 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame.length != 32 && frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+7-k]; outBuf[at0+7-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 12;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = y; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at1 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at1 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at1 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at1 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame.length != 32 && frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+7-k]; outBuf[at1+7-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 20;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = z; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at2 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at2 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at2 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at2 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame.length != 32 && frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+7-k]; outBuf[at2+7-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 28;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = w; ulong rawB = cv.u;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at3 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at3 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at3 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at3 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame.length != 32 && frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+7-k]; outBuf[at3+7-k] = t;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_ros_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_ros_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ros_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[39] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 8;
enum uint DOMAIN_CONTROL_HZ = 200u;
enum int ROS_BRIDGE_INACTIVE = 0;
enum int ROS_BRIDGE_ROS1_TO_ROS2 = 1;
enum int ROS_BRIDGE_ROS2_TO_ROS1 = 2;
enum int ROS_BRIDGE_BIDIRECTIONAL = 3;
enum int ROS_QOS_RELIABLE = 1;
enum int ROS_QOS_BEST_EFFORT = 2;
enum int ROS_TF_STATIC = 1;
enum int ROS_TF_DYNAMIC = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct RosBridgeRouteModeCmd {
    enum int MAGIC = 1464998657;
    int bridgeDirCode;
    int qosReliability;
    int latchDurability;
    int queueDepth;
    int bridgeChannelId;
    @nogc nothrow static RosBridgeRouteModeCmd sample() {
        RosBridgeRouteModeCmd r;
        r.bridgeDirCode = 3;
        r.qosReliability = 1;
        r.latchDurability = 1;
        r.queueDepth = 16;
        r.bridgeChannelId = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (bridgeDirCode < 0 || bridgeDirCode > 3) return false;
        if (qosReliability < 1 || qosReliability > 2) return false;
        if (latchDurability < 0 || latchDurability > 2) return false;
        if (queueDepth < 1 || queueDepth > 1024) return false;
        if (bridgeChannelId < 1 || bridgeChannelId > 4096) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, bridgeDirCode);
        wrosWriteI32Le(outBuf, 8, qosReliability);
        wrosWriteI32Le(outBuf, 12, latchDurability);
        wrosWriteI32Le(outBuf, 16, queueDepth);
        wrosWriteI32Le(outBuf, 20, bridgeChannelId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out RosBridgeRouteModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.bridgeDirCode = wrosReadI32Le(data, 4);
        outRec.qosReliability = wrosReadI32Le(data, 8);
        outRec.latchDurability = wrosReadI32Le(data, 12);
        outRec.queueDepth = wrosReadI32Le(data, 16);
        outRec.bridgeChannelId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct RosTf2TransformFrameCmd {
    enum int MAGIC = 1464998658;
    int tfStaticBit;
    int quatXMilli;
    int quatYMilli;
    int quatZMilli;
    int quatWMilli;
    @nogc nothrow static RosTf2TransformFrameCmd sample() {
        RosTf2TransformFrameCmd r;
        r.tfStaticBit = 0;
        r.quatXMilli = 0;
        r.quatYMilli = 0;
        r.quatZMilli = 707;
        r.quatWMilli = 707;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (tfStaticBit < 0 || tfStaticBit > 1) return false;
        if (quatXMilli < -1000 || quatXMilli > 1000) return false;
        if (quatYMilli < -1000 || quatYMilli > 1000) return false;
        if (quatZMilli < -1000 || quatZMilli > 1000) return false;
        if (quatWMilli < -1000 || quatWMilli > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, tfStaticBit);
        wrosWriteI32Le(outBuf, 8, quatXMilli);
        wrosWriteI32Le(outBuf, 12, quatYMilli);
        wrosWriteI32Le(outBuf, 16, quatZMilli);
        wrosWriteI32Le(outBuf, 20, quatWMilli);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out RosTf2TransformFrameCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.tfStaticBit = wrosReadI32Le(data, 4);
        outRec.quatXMilli = wrosReadI32Le(data, 8);
        outRec.quatYMilli = wrosReadI32Le(data, 12);
        outRec.quatZMilli = wrosReadI32Le(data, 16);
        outRec.quatWMilli = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct RosRelayTopicCmd {
    enum int MAGIC = 1464998659;
    int topicHashMod;
    int payloadCapBytes;
    int bigEndianBit;
    int rmwWrapBit;
    int throttleHz;
    @nogc nothrow static RosRelayTopicCmd sample() {
        RosRelayTopicCmd r;
        r.topicHashMod = 1042;
        r.payloadCapBytes = 512;
        r.bigEndianBit = 0;
        r.rmwWrapBit = 1;
        r.throttleHz = 50;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (topicHashMod < 1 || topicHashMod > 999999) return false;
        if (payloadCapBytes < 8 || payloadCapBytes > 65536) return false;
        if (bigEndianBit < 0 || bigEndianBit > 1) return false;
        if (rmwWrapBit < 0 || rmwWrapBit > 1) return false;
        if (throttleHz < 1 || throttleHz > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, topicHashMod);
        wrosWriteI32Le(outBuf, 8, payloadCapBytes);
        wrosWriteI32Le(outBuf, 12, bigEndianBit);
        wrosWriteI32Le(outBuf, 16, rmwWrapBit);
        wrosWriteI32Le(outBuf, 20, throttleHz);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out RosRelayTopicCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.topicHashMod = wrosReadI32Le(data, 4);
        outRec.payloadCapBytes = wrosReadI32Le(data, 8);
        outRec.bigEndianBit = wrosReadI32Le(data, 12);
        outRec.rmwWrapBit = wrosReadI32Le(data, 16);
        outRec.throttleHz = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct RosBridgeTelemetry {
    enum int MAGIC = 1464998660;
    int bridgeDirCode;
    int txMsgCount;
    int dropCount;
    int transcodeLatUs;
    int clockSkewUs;
    @nogc nothrow static RosBridgeTelemetry sample() {
        RosBridgeTelemetry r;
        r.bridgeDirCode = 3;
        r.txMsgCount = 1024;
        r.dropCount = 0;
        r.transcodeLatUs = 18;
        r.clockSkewUs = 4;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (bridgeDirCode < 0 || bridgeDirCode > 3) return false;
        if (txMsgCount < 0 || txMsgCount > 10000000) return false;
        if (dropCount < 0 || dropCount > 100000) return false;
        if (transcodeLatUs < 1 || transcodeLatUs > 50000) return false;
        if (clockSkewUs < -100000 || clockSkewUs > 100000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, bridgeDirCode);
        wrosWriteI32Le(outBuf, 8, txMsgCount);
        wrosWriteI32Le(outBuf, 12, dropCount);
        wrosWriteI32Le(outBuf, 16, transcodeLatUs);
        wrosWriteI32Le(outBuf, 20, clockSkewUs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out RosBridgeTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.bridgeDirCode = wrosReadI32Le(data, 4);
        outRec.txMsgCount = wrosReadI32Le(data, 8);
        outRec.dropCount = wrosReadI32Le(data, 12);
        outRec.transcodeLatUs = wrosReadI32Le(data, 16);
        outRec.clockSkewUs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct RosBridgeLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint configureBridgeDirection(ref const RosBridgeRouteModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct RosTf2TransformClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint broadcastTransformQuaternion(ref const RosTf2TransformFrameCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct RosRelayChannelClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint transcodeAndRelayTopic(ref const RosRelayTopicCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct RosBridgeTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeBridgeHealth(ref const RosBridgeTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "right_j0";
enum string MUJOCO_ACTUATOR = "a0";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 7;
enum size_t MUJOCO_NV = 7;
enum size_t MUJOCO_NU = 7;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,"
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
