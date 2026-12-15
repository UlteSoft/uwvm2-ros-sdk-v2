module uwrosv2.ufactory.robot;
public import uwrosv2.ufactory.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ufactory.v1";
enum uint DEFAULT_VERSION = 65536u;
enum uint DEFAULT_PROFILE_ID = 740312003u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 2;
enum size_t OFFICIAL_RECORD_COUNT = 20;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 6;
enum size_t ROUTE_SAMPLE_COUNT = 6;
enum size_t FEEDBACK_ROUTE_COUNT = 2;
enum size_t COMMAND_ROUTE_COUNT = 4;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_XARM_ROS2_2_0_0 = 2924500240u;
enum uint PROFILE_XARM_ROS_1_0_0 = 740312003u;
enum uint WIRE_TYPE_XARM_MSGS_IOSTATE = 1u;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ = 0;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J = 1;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J = 2;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL = 5;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT = 1;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY = 2;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP = 4;
enum int CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT = 8;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE = 3;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR = 5;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR = 4;
enum int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG = 6;
enum int CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT = 16;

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
        ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/ufactory/read,"
    ];
    static immutable string[1] cmd = [
        ",/ufactory/call,/ufactory/publish,"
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
    uint uwrosv2_d_plat_ufactory_version();
    uint uwrosv2_d_plat_ufactory_profile();
    uint uwrosv2_d_plat_ufactory_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ufactory_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_ufactory_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ufactory_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ufactory_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_ufactory_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[16] wire;
    private size_t[4] positions;
    private size_t wireSize;
    int digital_1;
    int digital_2;
    float analog_1;
    float analog_2;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.digital_1 = 1;
        rec.digital_2 = 0;
        rec.analog_1 = 1.25f;
        rec.analog_2 = 3.5f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_digital_1(data, rec.digital_1, &rec.positions[0])) return false;
        if (!read_digital_2(data, rec.digital_2, &rec.positions[1])) return false;
        if (!read_analog_1(data, rec.analog_1, &rec.positions[2])) return false;
        if (!read_analog_2(data, rec.analog_2, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 0;
        {
            ulong rawB = cast(ulong)digital_1;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at1 = wireSize ? positions[1] : 4;
        {
            ulong rawB = cast(ulong)digital_2;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 8;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = analog_1; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at3 = wireSize ? positions[3] : 12;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = analog_2; ulong rawB = cv.u;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_ufactory_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_ufactory_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_ufactory_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[16] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 7;
enum uint DOMAIN_CONTROL_HZ = 250u;
enum int XARM_MODE_POS_TRAJ = 0;
enum int XARM_MODE_SERVO_J = 1;
enum int XARM_MODE_JOINT_TEACH = 2;
enum int XARM_MODE_CART_VEL = 5;
enum int XARM_STATE_SPORT = 1;
enum int XARM_STATE_READY = 2;
enum int XARM_STATE_STOP = 4;
enum int XARM_ERR_NONE = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct XArmAxisStateModeCmd {
    enum int MAGIC = 1464999937;
    int motionEnableBit;
    int ctrlModeCode;
    int robotStateReq;
    int cleanErrorBit;
    int axisDofCnt;
    @nogc nothrow static XArmAxisStateModeCmd sample() {
        XArmAxisStateModeCmd r;
        r.motionEnableBit = 1;
        r.ctrlModeCode = 1;
        r.robotStateReq = 0;
        r.cleanErrorBit = 1;
        r.axisDofCnt = 7;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motionEnableBit < 0 || motionEnableBit > 1) return false;
        if (ctrlModeCode < 0 || ctrlModeCode > 7) return false;
        if (robotStateReq < 0 || robotStateReq > 5) return false;
        if (cleanErrorBit < 0 || cleanErrorBit > 1) return false;
        if (axisDofCnt < 5 || axisDofCnt > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motionEnableBit);
        wrosWriteI32Le(outBuf, 8, ctrlModeCode);
        wrosWriteI32Le(outBuf, 12, robotStateReq);
        wrosWriteI32Le(outBuf, 16, cleanErrorBit);
        wrosWriteI32Le(outBuf, 20, axisDofCnt);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out XArmAxisStateModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motionEnableBit = wrosReadI32Le(data, 4);
        outRec.ctrlModeCode = wrosReadI32Le(data, 8);
        outRec.robotStateReq = wrosReadI32Le(data, 12);
        outRec.cleanErrorBit = wrosReadI32Le(data, 16);
        outRec.axisDofCnt = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct XArmServoJointCmd {
    enum int MAGIC = 1464999938;
    int servoStreamBit;
    int axisIndex;
    int angleMdeg;
    int speedMdegS;
    int accMdegS2;
    @nogc nothrow static XArmServoJointCmd sample() {
        XArmServoJointCmd r;
        r.servoStreamBit = 1;
        r.axisIndex = 2;
        r.angleMdeg = 45000;
        r.speedMdegS = 30000;
        r.accMdegS2 = 60000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (servoStreamBit < 0 || servoStreamBit > 1) return false;
        if (axisIndex < 0 || axisIndex > 6) return false;
        if (angleMdeg < -360000 || angleMdeg > 360000) return false;
        if (speedMdegS < 100 || speedMdegS > 180000) return false;
        if (accMdegS2 < 100 || accMdegS2 > 500000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, servoStreamBit);
        wrosWriteI32Le(outBuf, 8, axisIndex);
        wrosWriteI32Le(outBuf, 12, angleMdeg);
        wrosWriteI32Le(outBuf, 16, speedMdegS);
        wrosWriteI32Le(outBuf, 20, accMdegS2);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out XArmServoJointCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.servoStreamBit = wrosReadI32Le(data, 4);
        outRec.axisIndex = wrosReadI32Le(data, 8);
        outRec.angleMdeg = wrosReadI32Le(data, 12);
        outRec.speedMdegS = wrosReadI32Le(data, 16);
        outRec.accMdegS2 = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct XArmGripperIoCmd {
    enum int MAGIC = 1464999939;
    int gripperEnableBit;
    int gripperPosTicks;
    int gripperSpeedTicks;
    int tgpioDoMask;
    int cgpioDoMask;
    @nogc nothrow static XArmGripperIoCmd sample() {
        XArmGripperIoCmd r;
        r.gripperEnableBit = 1;
        r.gripperPosTicks = 450;
        r.gripperSpeedTicks = 1500;
        r.tgpioDoMask = 1;
        r.cgpioDoMask = 2;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gripperEnableBit < 0 || gripperEnableBit > 1) return false;
        if (gripperPosTicks < 0 || gripperPosTicks > 850) return false;
        if (gripperSpeedTicks < 100 || gripperSpeedTicks > 5000) return false;
        if (tgpioDoMask < 0 || tgpioDoMask > 3) return false;
        if (cgpioDoMask < 0 || cgpioDoMask > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gripperEnableBit);
        wrosWriteI32Le(outBuf, 8, gripperPosTicks);
        wrosWriteI32Le(outBuf, 12, gripperSpeedTicks);
        wrosWriteI32Le(outBuf, 16, tgpioDoMask);
        wrosWriteI32Le(outBuf, 20, cgpioDoMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out XArmGripperIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gripperEnableBit = wrosReadI32Le(data, 4);
        outRec.gripperPosTicks = wrosReadI32Le(data, 8);
        outRec.gripperSpeedTicks = wrosReadI32Le(data, 12);
        outRec.tgpioDoMask = wrosReadI32Le(data, 16);
        outRec.cgpioDoMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct XArmRealtimeTelemetry {
    enum int MAGIC = 1464999940;
    int errCode;
    int warnCode;
    int digitalIoWord;
    int measQMdeg;
    int collisionSens;
    @nogc nothrow static XArmRealtimeTelemetry sample() {
        XArmRealtimeTelemetry r;
        r.errCode = 0;
        r.warnCode = 0;
        r.digitalIoWord = 1;
        r.measQMdeg = 44990;
        r.collisionSens = 3;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (errCode < 0 || errCode > 255) return false;
        if (warnCode < 0 || warnCode > 255) return false;
        if (digitalIoWord < 0 || digitalIoWord > 65535) return false;
        if (measQMdeg < -360000 || measQMdeg > 360000) return false;
        if (collisionSens < 0 || collisionSens > 5) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, errCode);
        wrosWriteI32Le(outBuf, 8, warnCode);
        wrosWriteI32Le(outBuf, 12, digitalIoWord);
        wrosWriteI32Le(outBuf, 16, measQMdeg);
        wrosWriteI32Le(outBuf, 20, collisionSens);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out XArmRealtimeTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.errCode = wrosReadI32Le(data, 4);
        outRec.warnCode = wrosReadI32Le(data, 8);
        outRec.digitalIoWord = wrosReadI32Le(data, 12);
        outRec.measQMdeg = wrosReadI32Le(data, 16);
        outRec.collisionSens = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct XArmMotionStateClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint enableAndConfigureMode(ref const XArmAxisStateModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct XArmServoMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendServoJointSetpoint(ref const XArmServoJointCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct XArmGripperCioClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint controlGripperAndGpio(ref const XArmGripperIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct XArmRealtimeTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeIoAndErrorState(ref const XArmRealtimeTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 6;
enum size_t MUJOCO_NV = 6;
enum size_t MUJOCO_NU = 6;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",xarm_msgs,xarm_api,XArmAPI,"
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
