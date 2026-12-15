module uwrosv2.trossen.robot;
public import uwrosv2.trossen.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.trossen.v1";
enum uint DEFAULT_VERSION = 65536u;
enum uint DEFAULT_PROFILE_ID = 2513120984u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 2;
enum size_t OFFICIAL_RECORD_COUNT = 19;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 6;
enum size_t ROUTE_SAMPLE_COUNT = 6;
enum size_t FEEDBACK_ROUTE_COUNT = 2;
enum size_t COMMAND_ROUTE_COUNT = 4;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_INTERBOTIX_ROS2_2_0_0 = 3548952230u;
enum uint PROFILE_INTERBOTIX_1_0_0 = 2513120984u;
enum uint WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS = 1u;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION = 0;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION = 1;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY = 2;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM = 3;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP = 0;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE = 1;
enum int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C = 80;
enum int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM = 250;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT = 4;
enum int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS = 5;
enum int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C = 70;
enum int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM = 150;
enum int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM = 350;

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
        ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/trossen/read,"
    ];
    static immutable string[1] cmd = [
        ",/trossen/publish,/trossen/call,"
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
    uint uwrosv2_d_plat_trossen_version();
    uint uwrosv2_d_plat_trossen_profile();
    uint uwrosv2_d_plat_trossen_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_trossen_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_trossen_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_trossen_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_trossen_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_trossen_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[1] positions;
    private size_t wireSize;
    int temps;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.temps = 41;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_temps(data, 1, rec.temps, &rec.positions[0])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 32;
        {
            ulong rawB = cast(ulong)temps;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_trossen_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_trossen_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_trossen_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
enum uint DOMAIN_CONTROL_HZ = 200u;
enum int INTERBOTIX_OP_POSITION = 0;
enum int INTERBOTIX_OP_EXT_POSITION = 1;
enum int INTERBOTIX_OP_VELOCITY = 2;
enum int INTERBOTIX_OP_PWM = 3;
enum int INTERBOTIX_TORQUE_ON = 1;
enum int INTERBOTIX_TORQUE_OFF = 0;
enum int INTERBOTIX_GRIPPER_RELEASE = 0;
enum int INTERBOTIX_GRIPPER_GRASP = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct InterbotixOperatingModeCmd {
    enum int MAGIC = 1464999425;
    int cmdTargetType;
    int operatingMode;
    int torqueEnableBit;
    int profileVelMs;
    int profileAccMs;
    @nogc nothrow static InterbotixOperatingModeCmd sample() {
        InterbotixOperatingModeCmd r;
        r.cmdTargetType = 0;
        r.operatingMode = 0;
        r.torqueEnableBit = 1;
        r.profileVelMs = 1200;
        r.profileAccMs = 300;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (cmdTargetType < 0 || cmdTargetType > 2) return false;
        if (operatingMode < 0 || operatingMode > 5) return false;
        if (torqueEnableBit < 0 || torqueEnableBit > 1) return false;
        if (profileVelMs < 0 || profileVelMs > 10000) return false;
        if (profileAccMs < 0 || profileAccMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, cmdTargetType);
        wrosWriteI32Le(outBuf, 8, operatingMode);
        wrosWriteI32Le(outBuf, 12, torqueEnableBit);
        wrosWriteI32Le(outBuf, 16, profileVelMs);
        wrosWriteI32Le(outBuf, 20, profileAccMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out InterbotixOperatingModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.cmdTargetType = wrosReadI32Le(data, 4);
        outRec.operatingMode = wrosReadI32Le(data, 8);
        outRec.torqueEnableBit = wrosReadI32Le(data, 12);
        outRec.profileVelMs = wrosReadI32Le(data, 16);
        outRec.profileAccMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct InterbotixJointGroupCmd {
    enum int MAGIC = 1464999426;
    int groupIdx;
    int jointIdx;
    int angleMrad;
    int movingTimeMs;
    int accelTimeMs;
    @nogc nothrow static InterbotixJointGroupCmd sample() {
        InterbotixJointGroupCmd r;
        r.groupIdx = 0;
        r.jointIdx = 1;
        r.angleMrad = 520;
        r.movingTimeMs = 1500;
        r.accelTimeMs = 300;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (groupIdx < 0 || groupIdx > 4) return false;
        if (jointIdx < 0 || jointIdx > 5) return false;
        if (angleMrad < -3142 || angleMrad > 3142) return false;
        if (movingTimeMs < 10 || movingTimeMs > 30000) return false;
        if (accelTimeMs < 0 || accelTimeMs > 10000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, groupIdx);
        wrosWriteI32Le(outBuf, 8, jointIdx);
        wrosWriteI32Le(outBuf, 12, angleMrad);
        wrosWriteI32Le(outBuf, 16, movingTimeMs);
        wrosWriteI32Le(outBuf, 20, accelTimeMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out InterbotixJointGroupCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.groupIdx = wrosReadI32Le(data, 4);
        outRec.jointIdx = wrosReadI32Le(data, 8);
        outRec.angleMrad = wrosReadI32Le(data, 12);
        outRec.movingTimeMs = wrosReadI32Le(data, 16);
        outRec.accelTimeMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct InterbotixGripperPwmCmd {
    enum int MAGIC = 1464999427;
    int gripperModeCode;
    int pwmCmdTicks;
    int delayMs;
    int pressurePermille;
    int sleepPoseBit;
    @nogc nothrow static InterbotixGripperPwmCmd sample() {
        InterbotixGripperPwmCmd r;
        r.gripperModeCode = 1;
        r.pwmCmdTicks = 250;
        r.delayMs = 400;
        r.pressurePermille = 550;
        r.sleepPoseBit = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gripperModeCode < 0 || gripperModeCode > 2) return false;
        if (pwmCmdTicks < -500 || pwmCmdTicks > 500) return false;
        if (delayMs < 0 || delayMs > 5000) return false;
        if (pressurePermille < 100 || pressurePermille > 1000) return false;
        if (sleepPoseBit < 0 || sleepPoseBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gripperModeCode);
        wrosWriteI32Le(outBuf, 8, pwmCmdTicks);
        wrosWriteI32Le(outBuf, 12, delayMs);
        wrosWriteI32Le(outBuf, 16, pressurePermille);
        wrosWriteI32Le(outBuf, 20, sleepPoseBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out InterbotixGripperPwmCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gripperModeCode = wrosReadI32Le(data, 4);
        outRec.pwmCmdTicks = wrosReadI32Le(data, 8);
        outRec.delayMs = wrosReadI32Le(data, 12);
        outRec.pressurePermille = wrosReadI32Le(data, 16);
        outRec.sleepPoseBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct InterbotixArmTelemetry {
    enum int MAGIC = 1464999428;
    int jointCount;
    int waistTempC;
    int shoulderTempC;
    int measQMrad;
    int torqueEnabledBit;
    @nogc nothrow static InterbotixArmTelemetry sample() {
        InterbotixArmTelemetry r;
        r.jointCount = 6;
        r.waistTempC = 41;
        r.shoulderTempC = 43;
        r.measQMrad = 518;
        r.torqueEnabledBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (jointCount < 1 || jointCount > 8) return false;
        if (waistTempC < 0 || waistTempC > 85) return false;
        if (shoulderTempC < 0 || shoulderTempC > 85) return false;
        if (measQMrad < -3142 || measQMrad > 3142) return false;
        if (torqueEnabledBit < 0 || torqueEnabledBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, jointCount);
        wrosWriteI32Le(outBuf, 8, waistTempC);
        wrosWriteI32Le(outBuf, 12, shoulderTempC);
        wrosWriteI32Le(outBuf, 16, measQMrad);
        wrosWriteI32Le(outBuf, 20, torqueEnabledBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out InterbotixArmTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.jointCount = wrosReadI32Le(data, 4);
        outRec.waistTempC = wrosReadI32Le(data, 8);
        outRec.shoulderTempC = wrosReadI32Le(data, 12);
        outRec.measQMrad = wrosReadI32Le(data, 16);
        outRec.torqueEnabledBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct InterbotixModeConfigClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setOperatingModeAndTorque(ref const InterbotixOperatingModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct InterbotixJointGroupClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint publishJointGroupCommand(ref const InterbotixJointGroupCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct InterbotixGripperPwmClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint actuateGripperPwm(ref const InterbotixGripperPwmCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct InterbotixArmTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint readJointTempsAndLoads(ref const InterbotixArmTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "waist";
enum string MUJOCO_ACTUATOR = "waist";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 8;
enum size_t MUJOCO_NV = 8;
enum size_t MUJOCO_NU = 7;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",interbotix_xs_msgs,interbotix_xs_modules,"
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
