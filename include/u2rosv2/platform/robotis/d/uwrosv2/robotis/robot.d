module uwrosv2.robotis.robot;
public import uwrosv2.robotis.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1";
enum uint DEFAULT_VERSION = 66054u;
enum uint DEFAULT_PROFILE_ID = 169880558u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 2;
enum size_t OFFICIAL_RECORD_COUNT = 18;
enum size_t OFFICIAL_CONSTANT_COUNT = 16;
enum size_t ROUTE_COUNT = 6;
enum size_t ROUTE_SAMPLE_COUNT = 6;
enum size_t FEEDBACK_ROUTE_COUNT = 2;
enum size_t COMMAND_ROUTE_COUNT = 4;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_TURTLEBOT3_ROS2_2_2_6 = 2017983292u;
enum uint PROFILE_TURTLEBOT3_1_2_6 = 169880558u;
enum uint WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE = 1u;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD = 2;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 = 2;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR = 2;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON = 1;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF = 2;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE = 0;
enum int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE = 1;
enum int CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 = 2;
enum int CONST_DYNAMIXEL_SDK_COMM_SUCCESS = 0;
enum int CONST_DYNAMIXEL_SDK_COMM_TX_FAIL = -1001;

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
        ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/robotis/read,"
    ];
    static immutable string[1] cmd = [
        ",/robotis/call,/robotis/publish,"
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
    uint uwrosv2_d_plat_robotis_version();
    uint uwrosv2_d_plat_robotis_profile();
    uint uwrosv2_d_plat_robotis_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_robotis_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_robotis_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_robotis_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_robotis_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_robotis_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[4] positions;
    private size_t wireSize;
    ubyte bumper;
    int left_encoder;
    int right_encoder;
    float battery;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.bumper = 3;
        rec.left_encoder = -105;
        rec.right_encoder = 300;
        rec.battery = 12.25f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_bumper(data, rec.bumper, &rec.positions[0])) return false;
        if (!read_left_encoder(data, rec.left_encoder, &rec.positions[1])) return false;
        if (!read_right_encoder(data, rec.right_encoder, &rec.positions[2])) return false;
        if (!read_battery(data, rec.battery, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 21;
        outBuf[at0] = cast(ubyte)bumper;
        size_t at1 = wireSize ? positions[1] : 37;
        {
            ulong rawB = cast(ulong)left_encoder;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 41;
        {
            ulong rawB = cast(ulong)right_encoder;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at3 = wireSize ? positions[3] : 45;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = battery; ulong rawB = cv.u;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_robotis_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_robotis_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_robotis_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
enum int DXL_TORQUE_DISABLE = 0;
enum int DXL_TORQUE_ENABLE = 1;
enum int DXL_MODE_CURRENT = 0;
enum int DXL_MODE_VELOCITY = 1;
enum int DXL_MODE_POSITION = 3;
enum int DXL_MODE_EXT_POSITION = 4;
enum int TB3_BUMPER_NONE = 0;
enum int DXL_COMM_SUCCESS = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct DynamixelOperatingModeCmd {
    enum int MAGIC = 1464998401;
    int dxlMotorId;
    int operatingMode;
    int torqueEnableBit;
    int protocolVer;
    int baudrateCode;
    @nogc nothrow static DynamixelOperatingModeCmd sample() {
        DynamixelOperatingModeCmd r;
        r.dxlMotorId = 1;
        r.operatingMode = 3;
        r.torqueEnableBit = 1;
        r.protocolVer = 2;
        r.baudrateCode = 3;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (dxlMotorId < 1 || dxlMotorId > 252) return false;
        if (operatingMode < 0 || operatingMode > 16) return false;
        if (torqueEnableBit < 0 || torqueEnableBit > 1) return false;
        if (protocolVer < 1 || protocolVer > 2) return false;
        if (baudrateCode < 0 || baudrateCode > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, dxlMotorId);
        wrosWriteI32Le(outBuf, 8, operatingMode);
        wrosWriteI32Le(outBuf, 12, torqueEnableBit);
        wrosWriteI32Le(outBuf, 16, protocolVer);
        wrosWriteI32Le(outBuf, 20, baudrateCode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DynamixelOperatingModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.dxlMotorId = wrosReadI32Le(data, 4);
        outRec.operatingMode = wrosReadI32Le(data, 8);
        outRec.torqueEnableBit = wrosReadI32Le(data, 12);
        outRec.protocolVer = wrosReadI32Le(data, 16);
        outRec.baudrateCode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DynamixelSyncGoalCmd {
    enum int MAGIC = 1464998402;
    int servoCount;
    int targetMotorId;
    int goalTickPos;
    int profileVelTicks;
    int goalCurrentMa;
    @nogc nothrow static DynamixelSyncGoalCmd sample() {
        DynamixelSyncGoalCmd r;
        r.servoCount = 4;
        r.targetMotorId = 2;
        r.goalTickPos = 2048;
        r.profileVelTicks = 150;
        r.goalCurrentMa = 600;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (servoCount < 1 || servoCount > 12) return false;
        if (targetMotorId < 1 || targetMotorId > 252) return false;
        if (goalTickPos < -1048575 || goalTickPos > 1048575) return false;
        if (profileVelTicks < 0 || profileVelTicks > 32767) return false;
        if (goalCurrentMa < -5000 || goalCurrentMa > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, servoCount);
        wrosWriteI32Le(outBuf, 8, targetMotorId);
        wrosWriteI32Le(outBuf, 12, goalTickPos);
        wrosWriteI32Le(outBuf, 16, profileVelTicks);
        wrosWriteI32Le(outBuf, 20, goalCurrentMa);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DynamixelSyncGoalCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.servoCount = wrosReadI32Le(data, 4);
        outRec.targetMotorId = wrosReadI32Le(data, 8);
        outRec.goalTickPos = wrosReadI32Le(data, 12);
        outRec.profileVelTicks = wrosReadI32Le(data, 16);
        outRec.goalCurrentMa = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DynamixelRegisterIoCmd {
    enum int MAGIC = 1464998403;
    int regAddr;
    int regWidthBytes;
    int regVal;
    int tb3SoundId;
    int ledStatusBit;
    @nogc nothrow static DynamixelRegisterIoCmd sample() {
        DynamixelRegisterIoCmd r;
        r.regAddr = 116;
        r.regWidthBytes = 4;
        r.regVal = 2048;
        r.tb3SoundId = 1;
        r.ledStatusBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (regAddr < 0 || regAddr > 650) return false;
        if (regWidthBytes < 1 || regWidthBytes > 4) return false;
        if (regVal < -1000000 || regVal > 1000000) return false;
        if (tb3SoundId < 0 || tb3SoundId > 6) return false;
        if (ledStatusBit < 0 || ledStatusBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, regAddr);
        wrosWriteI32Le(outBuf, 8, regWidthBytes);
        wrosWriteI32Le(outBuf, 12, regVal);
        wrosWriteI32Le(outBuf, 16, tb3SoundId);
        wrosWriteI32Le(outBuf, 20, ledStatusBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DynamixelRegisterIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.regAddr = wrosReadI32Le(data, 4);
        outRec.regWidthBytes = wrosReadI32Le(data, 8);
        outRec.regVal = wrosReadI32Le(data, 12);
        outRec.tb3SoundId = wrosReadI32Le(data, 16);
        outRec.ledStatusBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DynamixelBusTelemetry {
    enum int MAGIC = 1464998404;
    int bumperStateMask;
    int battVoltageMv;
    int leftEncTicks;
    int rightEncTicks;
    int hwErrStatus;
    @nogc nothrow static DynamixelBusTelemetry sample() {
        DynamixelBusTelemetry r;
        r.bumperStateMask = 0;
        r.battVoltageMv = 11800;
        r.leftEncTicks = 4096;
        r.rightEncTicks = 4100;
        r.hwErrStatus = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (bumperStateMask < 0 || bumperStateMask > 15) return false;
        if (battVoltageMv < 9500 || battVoltageMv > 13200) return false;
        if (leftEncTicks < -10000000 || leftEncTicks > 10000000) return false;
        if (rightEncTicks < -10000000 || rightEncTicks > 10000000) return false;
        if (hwErrStatus < 0 || hwErrStatus > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, bumperStateMask);
        wrosWriteI32Le(outBuf, 8, battVoltageMv);
        wrosWriteI32Le(outBuf, 12, leftEncTicks);
        wrosWriteI32Le(outBuf, 16, rightEncTicks);
        wrosWriteI32Le(outBuf, 20, hwErrStatus);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DynamixelBusTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.bumperStateMask = wrosReadI32Le(data, 4);
        outRec.battVoltageMv = wrosReadI32Le(data, 8);
        outRec.leftEncTicks = wrosReadI32Le(data, 12);
        outRec.rightEncTicks = wrosReadI32Le(data, 16);
        outRec.hwErrStatus = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DynamixelTorqueModeClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setOperatingModeAndTorque(ref const DynamixelOperatingModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DynamixelSyncWriteClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint groupSyncWriteGoalPositions(ref const DynamixelSyncGoalCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DynamixelControlTableClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint writeControlTableRegister(ref const DynamixelRegisterIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DynamixelBusTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeTurtleBot3SensorState(ref const DynamixelBusTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "head_pan";
enum string MUJOCO_ACTUATOR = "head_pan_act";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 27;
enum size_t MUJOCO_NV = 26;
enum size_t MUJOCO_NU = 20;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,"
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
