module uwrosv2.yaskawa.robot;
public import uwrosv2.yaskawa.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.yaskawa.v1";
enum uint DEFAULT_VERSION = 512u;
enum uint DEFAULT_PROFILE_ID = 2733954916u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 1;
enum size_t OFFICIAL_RECORD_COUNT = 19;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 3;
enum size_t ROUTE_SAMPLE_COUNT = 3;
enum size_t FEEDBACK_ROUTE_COUNT = 1;
enum size_t COMMAND_ROUTE_COUNT = 2;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_MOTOROS2_0_2_0 = 2733954916u;
enum uint WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO = 1u;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY = 0;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED = 1;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM = 2;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD = 4;
enum int CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS = 0;
enum int CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY = 1;
enum int CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE = 1027;
enum int CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK = 0;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP = 8;
enum int CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF = 16;
enum int CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA = 2;
enum int CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME = 1028;
enum int CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY = 1;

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
        ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/yaskawa/read,"
    ];
    static immutable string[1] cmd = [
        ",/yaskawa/publish,/yaskawa/call,"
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
    uint uwrosv2_d_plat_yaskawa_version();
    uint uwrosv2_d_plat_yaskawa_profile();
    uint uwrosv2_d_plat_yaskawa_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_yaskawa_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_yaskawa_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_yaskawa_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_yaskawa_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_yaskawa_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[4] positions;
    private size_t wireSize;
    uint number;
    int sub_code;
    int datetime_sec;
    uint datetime_nanosec;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.number = 1027;
        rec.sub_code = -2;
        rec.datetime_sec = -1;
        rec.datetime_nanosec = 1000;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_number(data, rec.number, &rec.positions[0])) return false;
        if (!read_sub_code(data, rec.sub_code, &rec.positions[1])) return false;
        if (!read_datetime_sec(data, rec.datetime_sec, &rec.positions[2])) return false;
        if (!read_datetime_nanosec(data, rec.datetime_nanosec, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        {
            ulong rawB = cast(ulong)number;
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
            ulong rawB = cast(ulong)sub_code;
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
            ulong rawB = cast(ulong)datetime_sec;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+3-k]; outBuf[at2+3-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 28;
        {
            ulong rawB = cast(ulong)datetime_nanosec;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_yaskawa_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_yaskawa_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_yaskawa_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 250u;
enum int MOTOROS2_READY_CODE = 0;
enum int MOTOROS2_SERVOS_ON = 1;
enum int MOTOROS2_TRAJ_ACTIVE = 1;
enum int MOTOROS2_TRAJ_ABORT = 2;
enum int MOTOROS2_ERR_NOT_READY = 1027;
enum int MOTOROS2_IO_INPUT = 0;
enum int MOTOROS2_IO_OUTPUT = 1;
enum int MOTOROS2_GROUP_R1 = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct MotoRos2TrajModeCmd {
    enum int MAGIC = 1465000961;
    int trajModeOp;
    int servoEnableBit;
    int motionGroupIdx;
    int clearAlarmBit;
    int watchdogMs;
    @nogc nothrow static MotoRos2TrajModeCmd sample() {
        MotoRos2TrajModeCmd r;
        r.trajModeOp = 1;
        r.servoEnableBit = 1;
        r.motionGroupIdx = 0;
        r.clearAlarmBit = 1;
        r.watchdogMs = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (trajModeOp < 0 || trajModeOp > 3) return false;
        if (servoEnableBit < 0 || servoEnableBit > 1) return false;
        if (motionGroupIdx < 0 || motionGroupIdx > 3) return false;
        if (clearAlarmBit < 0 || clearAlarmBit > 1) return false;
        if (watchdogMs < 10 || watchdogMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, trajModeOp);
        wrosWriteI32Le(outBuf, 8, servoEnableBit);
        wrosWriteI32Le(outBuf, 12, motionGroupIdx);
        wrosWriteI32Le(outBuf, 16, clearAlarmBit);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MotoRos2TrajModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.trajModeOp = wrosReadI32Le(data, 4);
        outRec.servoEnableBit = wrosReadI32Le(data, 8);
        outRec.motionGroupIdx = wrosReadI32Le(data, 12);
        outRec.clearAlarmBit = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MotoRos2JointTrajPtCmd {
    enum int MAGIC = 1465000962;
    int groupIdx;
    int jointIdx;
    int posMrad;
    int velMradS;
    int timeFromStartMs;
    @nogc nothrow static MotoRos2JointTrajPtCmd sample() {
        MotoRos2JointTrajPtCmd r;
        r.groupIdx = 0;
        r.jointIdx = 2;
        r.posMrad = 523;
        r.velMradS = 800;
        r.timeFromStartMs = 40;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (groupIdx < 0 || groupIdx > 3) return false;
        if (jointIdx < 0 || jointIdx > 5) return false;
        if (posMrad < -3142 || posMrad > 3142) return false;
        if (velMradS < -4000 || velMradS > 4000) return false;
        if (timeFromStartMs < 4 || timeFromStartMs > 30000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, groupIdx);
        wrosWriteI32Le(outBuf, 8, jointIdx);
        wrosWriteI32Le(outBuf, 12, posMrad);
        wrosWriteI32Le(outBuf, 16, velMradS);
        wrosWriteI32Le(outBuf, 20, timeFromStartMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MotoRos2JointTrajPtCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.groupIdx = wrosReadI32Le(data, 4);
        outRec.jointIdx = wrosReadI32Le(data, 8);
        outRec.posMrad = wrosReadI32Le(data, 12);
        outRec.velMradS = wrosReadI32Le(data, 16);
        outRec.timeFromStartMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MotoRos2SingleIoCmd {
    enum int MAGIC = 1465000963;
    int ioWriteBit;
    int ioAddress;
    int ioByteVal;
    int groupIoWidth;
    int registerVal;
    @nogc nothrow static MotoRos2SingleIoCmd sample() {
        MotoRos2SingleIoCmd r;
        r.ioWriteBit = 1;
        r.ioAddress = 1001;
        r.ioByteVal = 1;
        r.groupIoWidth = 8;
        r.registerVal = 42;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (ioWriteBit < 0 || ioWriteBit > 1) return false;
        if (ioAddress < 1 || ioAddress > 4096) return false;
        if (ioByteVal < 0 || ioByteVal > 255) return false;
        if (groupIoWidth < 1 || groupIoWidth > 16) return false;
        if (registerVal < 0 || registerVal > 65535) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, ioWriteBit);
        wrosWriteI32Le(outBuf, 8, ioAddress);
        wrosWriteI32Le(outBuf, 12, ioByteVal);
        wrosWriteI32Le(outBuf, 16, groupIoWidth);
        wrosWriteI32Le(outBuf, 20, registerVal);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MotoRos2SingleIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.ioWriteBit = wrosReadI32Le(data, 4);
        outRec.ioAddress = wrosReadI32Le(data, 8);
        outRec.ioByteVal = wrosReadI32Le(data, 12);
        outRec.groupIoWidth = wrosReadI32Le(data, 16);
        outRec.registerVal = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MotoRos2ControllerTelemetry {
    enum int MAGIC = 1465000964;
    int motionReadyBit;
    int errorCode;
    int servosOnBit;
    int measQMrad;
    int teachPendantMode;
    @nogc nothrow static MotoRos2ControllerTelemetry sample() {
        MotoRos2ControllerTelemetry r;
        r.motionReadyBit = 1;
        r.errorCode = 1027;
        r.servosOnBit = 1;
        r.measQMrad = 522;
        r.teachPendantMode = 2;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motionReadyBit < 0 || motionReadyBit > 1) return false;
        if (errorCode < 0 || errorCode > 9999) return false;
        if (servosOnBit < 0 || servosOnBit > 1) return false;
        if (measQMrad < -3142 || measQMrad > 3142) return false;
        if (teachPendantMode < 0 || teachPendantMode > 2) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motionReadyBit);
        wrosWriteI32Le(outBuf, 8, errorCode);
        wrosWriteI32Le(outBuf, 12, servosOnBit);
        wrosWriteI32Le(outBuf, 16, measQMrad);
        wrosWriteI32Le(outBuf, 20, teachPendantMode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MotoRos2ControllerTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motionReadyBit = wrosReadI32Le(data, 4);
        outRec.errorCode = wrosReadI32Le(data, 8);
        outRec.servosOnBit = wrosReadI32Le(data, 12);
        outRec.measQMrad = wrosReadI32Le(data, 16);
        outRec.teachPendantMode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MotoRos2ServoModeClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint startTrajectoryMode(ref const MotoRos2TrajModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MotoRos2TrajQueueClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendJointTrajectoryPoint(ref const MotoRos2JointTrajPtCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MotoRos2IoRegisterClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint writeSingleIoAddress(ref const MotoRos2SingleIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MotoRos2StatusTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeErrorInfoAndStatus(ref const MotoRos2ControllerTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_MODEL = "urdf/sia10d.urdf";
enum string MUJOCO_JOINT = "joint_s";
enum string MUJOCO_ACTUATOR = "";
enum string MUJOCO_ACTUATION = "urdf-joint-effort";
enum size_t MUJOCO_NQ = 7;
enum size_t MUJOCO_NV = 7;
enum size_t MUJOCO_NU = 0;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",motoros2_interfaces,motoros2_client_interface,"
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
