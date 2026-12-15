module uwrosv2.ubtech.robot;
public import uwrosv2.ubtech.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ubtech.v1";
enum uint DEFAULT_VERSION = 65536u;
enum uint DEFAULT_PROFILE_ID = 4288009472u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 1;
enum size_t OFFICIAL_RECORD_COUNT = 18;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 3;
enum size_t ROUTE_SAMPLE_COUNT = 3;
enum size_t FEEDBACK_ROUTE_COUNT = 1;
enum size_t COMMAND_ROUTE_COUNT = 2;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_TK_SDK_1_0_0 = 4288009472u;
enum uint WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE = 1u;
enum int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND = 0;
enum int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK = 1;
enum int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH = 2;
enum int CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT = 0;
enum int CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT = 1;
enum int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION = 1;
enum int CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON = 1;
enum int CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED = 1;
enum int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP = 3;
enum int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY = 2;
enum int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE = 3;
enum int CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF = 0;
enum int CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE = 0;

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
        ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/ubtech/read,/ubtech/call,/ubtech/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/ubtech/read,"
    ];
    static immutable string[1] cmd = [
        ",/ubtech/call,/ubtech/publish,"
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
    uint uwrosv2_d_plat_ubtech_version();
    uint uwrosv2_d_plat_ubtech_profile();
    uint uwrosv2_d_plat_ubtech_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ubtech_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ubtech_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ubtech_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ubtech_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ubtech_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[2] positions;
    private size_t wireSize;
    float confidence;
    double pose_pose_position_z;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.confidence = 0.75f;
        rec.pose_pose_position_z = 0.125;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_confidence(data, rec.confidence, &rec.positions[0])) return false;
        if (!read_pose_pose_position_z(data, rec.pose_pose_position_z, &rec.positions[1])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 112;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = confidence; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+3-k]; outBuf[at0+3-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 60;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = pose_pose_position_z; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at1 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at1 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at1 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at1 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+7-k]; outBuf[at1+7-k] = t;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_ubtech_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_ubtech_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ubtech_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
enum int WALKER_GAIT_STAND = 0;
enum int WALKER_GAIT_WALK = 1;
enum int WALKER_GAIT_CROUCH = 2;
enum int WALKER_LIMB_UPPER = 1;
enum int WALKER_LIMB_LOWER = 2;
enum int WALKER_HAND_LEFT = 0;
enum int WALKER_HAND_RIGHT = 1;
enum int WALKER_SERVO_ENABLED = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct WalkerGaitModeCmd {
    enum int MAGIC = 1464999681;
    int gaitModeCode;
    int servoPowerBit;
    int walkStepHzX10;
    int stepLengthMm;
    int watchdogMs;
    @nogc nothrow static WalkerGaitModeCmd sample() {
        WalkerGaitModeCmd r;
        r.gaitModeCode = 1;
        r.servoPowerBit = 1;
        r.walkStepHzX10 = 15;
        r.stepLengthMm = 220;
        r.watchdogMs = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gaitModeCode < 0 || gaitModeCode > 5) return false;
        if (servoPowerBit < 0 || servoPowerBit > 1) return false;
        if (walkStepHzX10 < 5 || walkStepHzX10 > 30) return false;
        if (stepLengthMm < 0 || stepLengthMm > 450) return false;
        if (watchdogMs < 10 || watchdogMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gaitModeCode);
        wrosWriteI32Le(outBuf, 8, servoPowerBit);
        wrosWriteI32Le(outBuf, 12, walkStepHzX10);
        wrosWriteI32Le(outBuf, 16, stepLengthMm);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WalkerGaitModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gaitModeCode = wrosReadI32Le(data, 4);
        outRec.servoPowerBit = wrosReadI32Le(data, 8);
        outRec.walkStepHzX10 = wrosReadI32Le(data, 12);
        outRec.stepLengthMm = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WalkerLimbJointCmd {
    enum int MAGIC = 1464999682;
    int limbGroupCode;
    int jointIndex;
    int posQMrad;
    int velDqMradS;
    int stiffnessPermille;
    @nogc nothrow static WalkerLimbJointCmd sample() {
        WalkerLimbJointCmd r;
        r.limbGroupCode = 1;
        r.jointIndex = 6;
        r.posQMrad = 480;
        r.velDqMradS = 950;
        r.stiffnessPermille = 750;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (limbGroupCode < 1 || limbGroupCode > 2) return false;
        if (jointIndex < 0 || jointIndex > 31) return false;
        if (posQMrad < -3142 || posQMrad > 3142) return false;
        if (velDqMradS < -6000 || velDqMradS > 6000) return false;
        if (stiffnessPermille < 0 || stiffnessPermille > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, limbGroupCode);
        wrosWriteI32Le(outBuf, 8, jointIndex);
        wrosWriteI32Le(outBuf, 12, posQMrad);
        wrosWriteI32Le(outBuf, 16, velDqMradS);
        wrosWriteI32Le(outBuf, 20, stiffnessPermille);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WalkerLimbJointCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.limbGroupCode = wrosReadI32Le(data, 4);
        outRec.jointIndex = wrosReadI32Le(data, 8);
        outRec.posQMrad = wrosReadI32Le(data, 12);
        outRec.velDqMradS = wrosReadI32Le(data, 16);
        outRec.stiffnessPermille = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WalkerHandGraspCmd {
    enum int MAGIC = 1464999683;
    int handSideCode;
    int candidateScorePermille;
    int graspWidthUm;
    int graspForceMn;
    int objectClassId;
    @nogc nothrow static WalkerHandGraspCmd sample() {
        WalkerHandGraspCmd r;
        r.handSideCode = 1;
        r.candidateScorePermille = 880;
        r.graspWidthUm = 48000;
        r.graspForceMn = 12000;
        r.objectClassId = 12;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (handSideCode < 0 || handSideCode > 1) return false;
        if (candidateScorePermille < 0 || candidateScorePermille > 1000) return false;
        if (graspWidthUm < 0 || graspWidthUm > 95000) return false;
        if (graspForceMn < 500 || graspForceMn > 30000) return false;
        if (objectClassId < 0 || objectClassId > 10000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, handSideCode);
        wrosWriteI32Le(outBuf, 8, candidateScorePermille);
        wrosWriteI32Le(outBuf, 12, graspWidthUm);
        wrosWriteI32Le(outBuf, 16, graspForceMn);
        wrosWriteI32Le(outBuf, 20, objectClassId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WalkerHandGraspCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.handSideCode = wrosReadI32Le(data, 4);
        outRec.candidateScorePermille = wrosReadI32Le(data, 8);
        outRec.graspWidthUm = wrosReadI32Le(data, 12);
        outRec.graspForceMn = wrosReadI32Le(data, 16);
        outRec.objectClassId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WalkerHumanoidTelemetry {
    enum int MAGIC = 1464999684;
    int gaitModeCode;
    int battSocPct;
    int jointQMrad;
    int servoTempMc;
    int graspContactBit;
    @nogc nothrow static WalkerHumanoidTelemetry sample() {
        WalkerHumanoidTelemetry r;
        r.gaitModeCode = 1;
        r.battSocPct = 84;
        r.jointQMrad = 479;
        r.servoTempMc = 39500;
        r.graspContactBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gaitModeCode < 0 || gaitModeCode > 5) return false;
        if (battSocPct < 0 || battSocPct > 100) return false;
        if (jointQMrad < -3142 || jointQMrad > 3142) return false;
        if (servoTempMc < 0 || servoTempMc > 90000) return false;
        if (graspContactBit < 0 || graspContactBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gaitModeCode);
        wrosWriteI32Le(outBuf, 8, battSocPct);
        wrosWriteI32Le(outBuf, 12, jointQMrad);
        wrosWriteI32Le(outBuf, 16, servoTempMc);
        wrosWriteI32Le(outBuf, 20, graspContactBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WalkerHumanoidTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gaitModeCode = wrosReadI32Le(data, 4);
        outRec.battSocPct = wrosReadI32Le(data, 8);
        outRec.jointQMrad = wrosReadI32Le(data, 12);
        outRec.servoTempMc = wrosReadI32Le(data, 16);
        outRec.graspContactBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WalkerGaitLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint switchWalkerGaitMode(ref const WalkerGaitModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WalkerLimbMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint publishLimbJointTarget(ref const WalkerLimbJointCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WalkerHandGraspClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint executeGraspCandidate(ref const WalkerHandGraspCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WalkerHumanoidTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeWalkerTelemetry(ref const WalkerHumanoidTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_MODEL = "mjcf/tienkung.xml";
enum string MUJOCO_JOINT = "hip_roll_l_joint";
enum string MUJOCO_ACTUATOR = "hip_roll_l_joint1";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 27;
enum size_t MUJOCO_NV = 26;
enum size_t MUJOCO_NU = 20;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",grab_demo_msgs,walker_msgs,tk_sdk,"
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
