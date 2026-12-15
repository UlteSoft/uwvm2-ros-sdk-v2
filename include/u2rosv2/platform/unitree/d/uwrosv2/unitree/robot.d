module uwrosv2.unitree.robot;
public import uwrosv2.unitree.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.unitree.v1";
enum uint DEFAULT_VERSION = 131072u;
enum uint DEFAULT_PROFILE_ID = 3146355910u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 3;
enum size_t PROFILE_COUNT = 1;
enum size_t OFFICIAL_RECORD_COUNT = 43;
enum size_t OFFICIAL_CONSTANT_COUNT = 12;
enum size_t ROUTE_COUNT = 3;
enum size_t ROUTE_SAMPLE_COUNT = 3;
enum size_t FEEDBACK_ROUTE_COUNT = 1;
enum size_t COMMAND_ROUTE_COUNT = 2;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_UNITREE_ROS2_2_0_0 = 3146355910u;
enum uint WIRE_TYPE_UNITREE_GO_BMSSTATE = 1u;
enum uint WIRE_TYPE_UNITREE_GO_IMUSTATE = 2u;
enum uint WIRE_TYPE_UNITREE_GO_AUXFLOAT32 = 3u;
enum int CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES = 1054;
enum int CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES = 44;
enum int CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT = 20;
enum int CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES = 1987;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP = 1001;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND = 1002;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP = 1004;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN = 1005;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE = 1008;
enum int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT = 1009;
enum int CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT = 20;
enum int CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT = 8;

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
        ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/unitree/read,/unitree/call,/unitree/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/unitree/read,"
    ];
    static immutable string[1] cmd = [
        ",/unitree/call,/unitree/publish,"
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
    uint uwrosv2_d_plat_unitree_version();
    uint uwrosv2_d_plat_unitree_profile();
    uint uwrosv2_d_plat_unitree_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_unitree_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_unitree_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_unitree_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_unitree_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_unitree_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[51] wire;
    private size_t[4] positions;
    private size_t wireSize;
    ubyte soc;
    int current;
    ushort cycle;
    ushort cell_vol;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.soc = 85;
        rec.current = -1250;
        rec.cycle = 42;
        rec.cell_vol = 3980;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_soc(data, rec.soc, &rec.positions[0])) return false;
        if (!read_current(data, rec.current, &rec.positions[1])) return false;
        if (!read_cycle(data, rec.cycle, &rec.positions[2])) return false;
        if (!read_cell_vol(data, 1, rec.cell_vol, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 7;
        outBuf[at0] = cast(ubyte)soc;
        size_t at1 = wireSize ? positions[1] : 8;
        {
            ulong rawB = cast(ulong)current;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+3-k]; outBuf[at1+3-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 12;
        {
            ulong rawB = cast(ulong)cycle;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 1) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+1-k]; outBuf[at2+1-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 20;
        {
            ulong rawB = cast(ulong)cell_vol;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 1) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+1-k]; outBuf[at3+1-k] = t;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_unitree_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_unitree_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_unitree_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[51] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 20;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int UNITREE_SPORT_DAMP = 1001;
enum int UNITREE_SPORT_BALANCE_STAND = 1002;
enum int UNITREE_SPORT_STAND_UP = 1004;
enum int UNITREE_SPORT_SIT = 1009;
enum int UNITREE_SPORT_SPEED_LEVEL = 1015;
enum int UNITREE_MOTOR_POS_STOP = 21460000;
enum int UNITREE_VUI_GREEN = 2;
enum int UNITREE_BMS_ACTIVE = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct UnitreeSportModeCmd {
    enum int MAGIC = 1465000193;
    int sportApiId;
    int speedLevel;
    int vxMmS;
    int vyMmS;
    int vyawMradS;
    @nogc nothrow static UnitreeSportModeCmd sample() {
        UnitreeSportModeCmd r;
        r.sportApiId = 1004;
        r.speedLevel = 1;
        r.vxMmS = 800;
        r.vyMmS = 0;
        r.vyawMradS = 500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (sportApiId < 1001 || sportApiId > 1050) return false;
        if (speedLevel < -1 || speedLevel > 1) return false;
        if (vxMmS < -2500 || vxMmS > 3500) return false;
        if (vyMmS < -1500 || vyMmS > 1500) return false;
        if (vyawMradS < -4000 || vyawMradS > 4000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, sportApiId);
        wrosWriteI32Le(outBuf, 8, speedLevel);
        wrosWriteI32Le(outBuf, 12, vxMmS);
        wrosWriteI32Le(outBuf, 16, vyMmS);
        wrosWriteI32Le(outBuf, 20, vyawMradS);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UnitreeSportModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.sportApiId = wrosReadI32Le(data, 4);
        outRec.speedLevel = wrosReadI32Le(data, 8);
        outRec.vxMmS = wrosReadI32Le(data, 12);
        outRec.vyMmS = wrosReadI32Le(data, 16);
        outRec.vyawMradS = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UnitreeLowMotorCmd {
    enum int MAGIC = 1465000194;
    int motorIndex;
    int qMrad;
    int dqMradS;
    int tauMnm;
    int kpMilli;
    @nogc nothrow static UnitreeLowMotorCmd sample() {
        UnitreeLowMotorCmd r;
        r.motorIndex = 0;
        r.qMrad = 125;
        r.dqMradS = 600;
        r.tauMnm = 3200;
        r.kpMilli = 20000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motorIndex < 0 || motorIndex > 19) return false;
        if (qMrad < -3142 || qMrad > 3142) return false;
        if (dqMradS < -12000 || dqMradS > 12000) return false;
        if (tauMnm < -45000 || tauMnm > 45000) return false;
        if (kpMilli < 0 || kpMilli > 200000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motorIndex);
        wrosWriteI32Le(outBuf, 8, qMrad);
        wrosWriteI32Le(outBuf, 12, dqMradS);
        wrosWriteI32Le(outBuf, 16, tauMnm);
        wrosWriteI32Le(outBuf, 20, kpMilli);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UnitreeLowMotorCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motorIndex = wrosReadI32Le(data, 4);
        outRec.qMrad = wrosReadI32Le(data, 8);
        outRec.dqMradS = wrosReadI32Le(data, 12);
        outRec.tauMnm = wrosReadI32Le(data, 16);
        outRec.kpMilli = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UnitreeVuiAvoidCmd {
    enum int MAGIC = 1465000195;
    int vuiVolumeLvl;
    int ledBrightness;
    int ledColorCode;
    int avoidEnableBit;
    int radarFreqHz;
    @nogc nothrow static UnitreeVuiAvoidCmd sample() {
        UnitreeVuiAvoidCmd r;
        r.vuiVolumeLvl = 6;
        r.ledBrightness = 8;
        r.ledColorCode = 2;
        r.avoidEnableBit = 1;
        r.radarFreqHz = 15;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (vuiVolumeLvl < 0 || vuiVolumeLvl > 10) return false;
        if (ledBrightness < 0 || ledBrightness > 10) return false;
        if (ledColorCode < 0 || ledColorCode > 6) return false;
        if (avoidEnableBit < 0 || avoidEnableBit > 1) return false;
        if (radarFreqHz < 5 || radarFreqHz > 30) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, vuiVolumeLvl);
        wrosWriteI32Le(outBuf, 8, ledBrightness);
        wrosWriteI32Le(outBuf, 12, ledColorCode);
        wrosWriteI32Le(outBuf, 16, avoidEnableBit);
        wrosWriteI32Le(outBuf, 20, radarFreqHz);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UnitreeVuiAvoidCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.vuiVolumeLvl = wrosReadI32Le(data, 4);
        outRec.ledBrightness = wrosReadI32Le(data, 8);
        outRec.ledColorCode = wrosReadI32Le(data, 12);
        outRec.avoidEnableBit = wrosReadI32Le(data, 16);
        outRec.radarFreqHz = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UnitreeBmsSportTelemetry {
    enum int MAGIC = 1465000196;
    int bmsSocPct;
    int bmsCurrentMa;
    int bmsCycleCnt;
    int cellTempC;
    int tickMs;
    @nogc nothrow static UnitreeBmsSportTelemetry sample() {
        UnitreeBmsSportTelemetry r;
        r.bmsSocPct = 92;
        r.bmsCurrentMa = -4200;
        r.bmsCycleCnt = 38;
        r.cellTempC = 29;
        r.tickMs = 41347;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (bmsSocPct < 0 || bmsSocPct > 100) return false;
        if (bmsCurrentMa < -60000 || bmsCurrentMa > 60000) return false;
        if (bmsCycleCnt < 0 || bmsCycleCnt > 5000) return false;
        if (cellTempC < -20 || cellTempC > 80) return false;
        if (tickMs < 0 || tickMs > 10000000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, bmsSocPct);
        wrosWriteI32Le(outBuf, 8, bmsCurrentMa);
        wrosWriteI32Le(outBuf, 12, bmsCycleCnt);
        wrosWriteI32Le(outBuf, 16, cellTempC);
        wrosWriteI32Le(outBuf, 20, tickMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UnitreeBmsSportTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.bmsSocPct = wrosReadI32Le(data, 4);
        outRec.bmsCurrentMa = wrosReadI32Le(data, 8);
        outRec.bmsCycleCnt = wrosReadI32Le(data, 12);
        outRec.cellTempC = wrosReadI32Le(data, 16);
        outRec.tickMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UnitreeSportClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint callSportApiCommand(ref const UnitreeSportModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UnitreeLowLevelMotorClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint publishLowCmdMotor(ref const UnitreeLowMotorCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UnitreeVuiObstacleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint configureVuiAndAvoidance(ref const UnitreeVuiAvoidCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UnitreeBmsTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeBmsAndSportState(ref const UnitreeBmsSportTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_JOINT = "FR_hip_joint";
enum string MUJOCO_ACTUATOR = "FR_hip";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 19;
enum size_t MUJOCO_NV = 18;
enum size_t MUJOCO_NU = 12;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",unitree_api,unitree_go,unitree_hg,"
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
