module uwrosv2.nvidia_groot.robot;
public import uwrosv2.nvidia_groot.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
enum uint DEFAULT_VERSION = 65536u;
enum uint DEFAULT_PROFILE_ID = 3366076661u;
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
enum uint PROFILE_GROOT_1_0_0 = 3366076661u;
enum uint WIRE_TYPE_DROID_OBSERVATION_STATE = 1u;
enum int CONST_GR00T_EMBODIMENTTAG_GR1 = 1;
enum int CONST_GR00T_EMBODIMENTTAG_OXE_DROID = 2;
enum int CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT = 31;
enum int CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON = 16;
enum int CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST = 4;
enum int CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES = 68;
enum int CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE = 1;
enum int CONST_GR00T_ACTIONCHUNK_MAX_DOF = 32;
enum int CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID = 24;
enum int CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 = 28;
enum int CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS = 16;
enum int CONST_GR00T_POLICYMETADATA_INFERENCE_HZ = 50;
enum int CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE = 0;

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
        ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/nvidia_groot/read,"
    ];
    static immutable string[1] cmd = [
        ",/nvidia_groot/publish,/nvidia_groot/call,"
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
    uint uwrosv2_d_plat_nvidia_groot_version();
    uint uwrosv2_d_plat_nvidia_groot_profile();
    uint uwrosv2_d_plat_nvidia_groot_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_nvidia_groot_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_nvidia_groot_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_nvidia_groot_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_nvidia_groot_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_nvidia_groot_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[68] wire;
    private size_t[3] positions;
    private size_t wireSize;
    float eef_9d;
    float gripper_position;
    float joint_position;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.eef_9d = 0.125f;
        rec.gripper_position = 0.75f;
        rec.joint_position = -0.25f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_eef_9d(data, 1, rec.eef_9d, &rec.positions[0])) return false;
        if (!read_gripper_position(data, rec.gripper_position, &rec.positions[1])) return false;
        if (!read_joint_position(data, 1, rec.joint_position, &rec.positions[2])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = eef_9d; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at1 = wireSize ? positions[1] : 36;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = gripper_position; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 44;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = joint_position; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_nvidia_groot_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_nvidia_groot_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_nvidia_groot_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[68] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 16;
enum uint DOMAIN_CONTROL_HZ = 100u;
enum int GROOT_POLICY_IDLE = 0;
enum int GROOT_POLICY_WARMUP = 1;
enum int GROOT_POLICY_INFER = 2;
enum int GROOT_EMBODIMENT_GR1 = 1;
enum int GROOT_EMBODIMENT_FRANKA = 2;
enum int GROOT_DIFFUSION_STEPS_4 = 4;
enum int GROOT_CHUNK_READY = 1;
enum int GROOT_SAFETY_CLAMP_ON = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct GrootPolicyConfigCmd {
    enum int MAGIC = 1464997121;
    int policyModeCode;
    int embodimentId;
    int denoisingSteps;
    int actionHorizon;
    int safetyClampBit;
    @nogc nothrow static GrootPolicyConfigCmd sample() {
        GrootPolicyConfigCmd r;
        r.policyModeCode = 2;
        r.embodimentId = 1;
        r.denoisingSteps = 4;
        r.actionHorizon = 16;
        r.safetyClampBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (policyModeCode < 0 || policyModeCode > 3) return false;
        if (embodimentId < 1 || embodimentId > 16) return false;
        if (denoisingSteps < 1 || denoisingSteps > 16) return false;
        if (actionHorizon < 1 || actionHorizon > 32) return false;
        if (safetyClampBit < 0 || safetyClampBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, policyModeCode);
        wrosWriteI32Le(outBuf, 8, embodimentId);
        wrosWriteI32Le(outBuf, 12, denoisingSteps);
        wrosWriteI32Le(outBuf, 16, actionHorizon);
        wrosWriteI32Le(outBuf, 20, safetyClampBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out GrootPolicyConfigCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.policyModeCode = wrosReadI32Le(data, 4);
        outRec.embodimentId = wrosReadI32Le(data, 8);
        outRec.denoisingSteps = wrosReadI32Le(data, 12);
        outRec.actionHorizon = wrosReadI32Le(data, 16);
        outRec.safetyClampBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct GrootActionChunkCmd {
    enum int MAGIC = 1464997122;
    int horizonStepIdx;
    int dofChannelIdx;
    int deltaQMrad;
    int eefVelMmS;
    int confidencePermille;
    @nogc nothrow static GrootActionChunkCmd sample() {
        GrootActionChunkCmd r;
        r.horizonStepIdx = 0;
        r.dofChannelIdx = 2;
        r.deltaQMrad = 85;
        r.eefVelMmS = 220;
        r.confidencePermille = 940;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (horizonStepIdx < 0 || horizonStepIdx > 15) return false;
        if (dofChannelIdx < 0 || dofChannelIdx > 15) return false;
        if (deltaQMrad < -500 || deltaQMrad > 500) return false;
        if (eefVelMmS < -800 || eefVelMmS > 800) return false;
        if (confidencePermille < 100 || confidencePermille > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, horizonStepIdx);
        wrosWriteI32Le(outBuf, 8, dofChannelIdx);
        wrosWriteI32Le(outBuf, 12, deltaQMrad);
        wrosWriteI32Le(outBuf, 16, eefVelMmS);
        wrosWriteI32Le(outBuf, 20, confidencePermille);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out GrootActionChunkCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.horizonStepIdx = wrosReadI32Le(data, 4);
        outRec.dofChannelIdx = wrosReadI32Le(data, 8);
        outRec.deltaQMrad = wrosReadI32Le(data, 12);
        outRec.eefVelMmS = wrosReadI32Le(data, 16);
        outRec.confidencePermille = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct GrootObservationTokenCmd {
    enum int MAGIC = 1464997123;
    int cameraRigMask;
    int imgWidthPx;
    int imgHeightPx;
    int proprioDim;
    int promptHashId;
    @nogc nothrow static GrootObservationTokenCmd sample() {
        GrootObservationTokenCmd r;
        r.cameraRigMask = 3;
        r.imgWidthPx = 224;
        r.imgHeightPx = 224;
        r.proprioDim = 17;
        r.promptHashId = 4201;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (cameraRigMask < 1 || cameraRigMask > 15) return false;
        if (imgWidthPx < 64 || imgWidthPx > 1280) return false;
        if (imgHeightPx < 64 || imgHeightPx > 720) return false;
        if (proprioDim < 7 || proprioDim > 64) return false;
        if (promptHashId < 1 || promptHashId > 999999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, cameraRigMask);
        wrosWriteI32Le(outBuf, 8, imgWidthPx);
        wrosWriteI32Le(outBuf, 12, imgHeightPx);
        wrosWriteI32Le(outBuf, 16, proprioDim);
        wrosWriteI32Le(outBuf, 20, promptHashId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out GrootObservationTokenCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.cameraRigMask = wrosReadI32Le(data, 4);
        outRec.imgWidthPx = wrosReadI32Le(data, 8);
        outRec.imgHeightPx = wrosReadI32Le(data, 12);
        outRec.proprioDim = wrosReadI32Le(data, 16);
        outRec.promptHashId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct GrootInferenceTelemetry {
    enum int MAGIC = 1464997124;
    int policyStateCode;
    int inferLatencyUs;
    int activeHorizonLen;
    int proprioQMrad;
    int clampTriggeredBit;
    @nogc nothrow static GrootInferenceTelemetry sample() {
        GrootInferenceTelemetry r;
        r.policyStateCode = 2;
        r.inferLatencyUs = 14500;
        r.activeHorizonLen = 16;
        r.proprioQMrad = 410;
        r.clampTriggeredBit = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (policyStateCode < 0 || policyStateCode > 3) return false;
        if (inferLatencyUs < 100 || inferLatencyUs > 100000) return false;
        if (activeHorizonLen < 1 || activeHorizonLen > 32) return false;
        if (proprioQMrad < -3142 || proprioQMrad > 3142) return false;
        if (clampTriggeredBit < 0 || clampTriggeredBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, policyStateCode);
        wrosWriteI32Le(outBuf, 8, inferLatencyUs);
        wrosWriteI32Le(outBuf, 12, activeHorizonLen);
        wrosWriteI32Le(outBuf, 16, proprioQMrad);
        wrosWriteI32Le(outBuf, 20, clampTriggeredBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out GrootInferenceTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.policyStateCode = wrosReadI32Le(data, 4);
        outRec.inferLatencyUs = wrosReadI32Le(data, 8);
        outRec.activeHorizonLen = wrosReadI32Le(data, 12);
        outRec.proprioQMrad = wrosReadI32Le(data, 16);
        outRec.clampTriggeredBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct GrootPolicyLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint loadAndWarmupPolicy(ref const GrootPolicyConfigCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct GrootActionChunkClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint validateAndDispatchActionChunk(ref const GrootActionChunkCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct GrootObservationTokenClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint encodeMultiModalObservation(ref const GrootObservationTokenCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct GrootInferenceTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint monitorPolicyLatency(ref const GrootInferenceTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_ACTUATOR = "left_hip_pitch_joint";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 36;
enum size_t MUJOCO_NV = 35;
enum size_t MUJOCO_NU = 29;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",gr00t.model.policy,gr00t.eval.service,DROID,"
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
