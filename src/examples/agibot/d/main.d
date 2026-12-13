// Complete agibot D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import uwrosv2.agibot.robot;

@nogc nothrow bool bytesEq(scope const(ubyte)[] a, scope const(ubyte)[] b) {
    if (a.length != b.length) return false;
    foreach (i; 0 .. a.length) if (a[i] != b[i]) return false;
    return true;
}

@nogc nothrow bool checkObs(scope const(ubyte)[] frame) {
    ObservationRecord expected = ObservationRecord.sample();
    ObservationRecord actual;
    if (!ObservationRecord.decode(frame, actual)) return false;
    ObservationRecord trunc;
    if (ObservationRecord.decode(frame[0 .. $ - 1], trunc)) return false;
    if (actual.position != expected.position) return false;
    if (actual.velocity != expected.velocity) return false;
    if (actual.effort != expected.effort) return false;
    if (actual.error_code != expected.error_code) return false;
    return true;
}

int main() {
    if (!checkObs(SAMPLE_FRAME[])) return 1;
    immutable ubyte[46] sampleBe = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01];
    if (!checkObs(sampleBe[])) return 2;
    ObservationRecord smp = ObservationRecord.sample();
    ubyte[46] reenc;
    if (smp.encode(reenc[]) != SAMPLE_FRAME.length || !bytesEq(reenc[], SAMPLE_FRAME[])) return 3;

    immutable ubyte[4] payload = [0x11, 0x22, 0x33, 0x44];
    ubyte[12] env;
    if (DriverEnvelope.encodeCommand(42UL, payload[], env[]) != 12) return 4;
    ulong seq = 0; const(ubyte)[] back;
    if (!DriverEnvelope.decodeFeedback(env[], seq, back) || seq != 42UL || !bytesEq(back, payload[])) return 5;
    if (DriverEnvelope.decodeFeedback(env[0 .. 7], seq, back)) return 6;

    RobotClient client;
    if (client.hostVersion() != DEFAULT_VERSION) return 7;
    if (client.hostProfile() != 0u) return 8;
    immutable ubyte[25] wsGuest = [0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[32] wsWire = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[31] wsBad = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    ubyte[89] gbuf;
    ubyte[96] wbuf;
    ulong gw = 0, ww = 0;
    if (client.decodeWire(29535449u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;
    if (client.encodeWire(29535449u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;
    if (client.decodeWire(29535449u, false, wsBad[], gbuf[], gw) == 0) return 11;
    if (DOMAIN_DOF != 32 || DOMAIN_CONTROL_HZ != 500 || AIMDK_ACTION_IDLE != 0) return 12;
    if (WIRE_TYPE_COUNT != 133 || OFFICIAL_RECORD_COUNT != 133 || ROUTE_COUNT != 358) return 13;
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;
    if (!hasOfficialRecord("aimdk_msgs/msg/AgentProperties")) return 15;
    if (!hasRoute("/agent/process_audio_output")) return 16;
    if (!hasNativeMethod("AimdkClient::GetMcAction") || hasNativeMethod("__wros_nonexistent__")) return 17;
    if (!hasNativeGroup("aimdk_msgs")) return 18;
    {
        AimdkLifecycleClient sub = AimdkLifecycleClient(client);
        AimdkLifecycleCmd cmd = AimdkLifecycleCmd.sample();
        AimdkLifecycleCmd bad = cmd; bad.actionModeCode = 99;
        AimdkLifecycleCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 19;
        if (sub.transitionMcAction(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 20;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 21;
        if (!AimdkLifecycleCmd.decode(w24[], drec) || drec.actionModeCode != cmd.actionModeCode) return 22;
        if (AimdkLifecycleCmd.decode(w24[0 .. 23], drec)) return 23;
        w24[0] ^= 0xff;
        if (AimdkLifecycleCmd.decode(w24[], drec)) return 24;
        if (sub.transitionMcAction(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 25;
    }
    {
        AimdkWholeBodyMotionClient sub = AimdkWholeBodyMotionClient(client);
        AimdkWholeBodyJointCmd cmd = AimdkWholeBodyJointCmd.sample();
        AimdkWholeBodyJointCmd bad = cmd; bad.limbGroupIdx = 20;
        AimdkWholeBodyJointCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 26;
        if (sub.publishWholeBodyJoints(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 27;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 28;
        if (!AimdkWholeBodyJointCmd.decode(w24[], drec) || drec.limbGroupIdx != cmd.limbGroupIdx) return 29;
        if (AimdkWholeBodyJointCmd.decode(w24[0 .. 23], drec)) return 30;
        w24[0] ^= 0xff;
        if (AimdkWholeBodyJointCmd.decode(w24[], drec)) return 31;
        if (sub.publishWholeBodyJoints(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 32;
    }
    {
        AimdkDexHandEffectorClient sub = AimdkDexHandEffectorClient(client);
        AimdkDexHandCmd cmd = AimdkDexHandCmd.sample();
        AimdkDexHandCmd bad = cmd; bad.handSideCode = 7;
        AimdkDexHandCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 33;
        if (sub.setDexHandGrasp(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 34;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 35;
        if (!AimdkDexHandCmd.decode(w24[], drec) || drec.handSideCode != cmd.handSideCode) return 36;
        if (AimdkDexHandCmd.decode(w24[0 .. 23], drec)) return 37;
        w24[0] ^= 0xff;
        if (AimdkDexHandCmd.decode(w24[], drec)) return 38;
        if (sub.setDexHandGrasp(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 39;
    }
    {
        AimdkSystemTelemetryClient sub = AimdkSystemTelemetryClient(client);
        AimdkSystemTelemetry cmd = AimdkSystemTelemetry.sample();
        AimdkSystemTelemetry bad = cmd; bad.systemStateCode = 77;
        AimdkSystemTelemetry drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 40;
        if (sub.decodeSystemTelemetry(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 41;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 42;
        if (!AimdkSystemTelemetry.decode(w24[], drec) || drec.systemStateCode != cmd.systemStateCode) return 43;
        if (AimdkSystemTelemetry.decode(w24[0 .. 23], drec)) return 44;
        w24[0] ^= 0xff;
        if (AimdkSystemTelemetry.decode(w24[], drec)) return 45;
        if (sub.decodeSystemTelemetry(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 46;
    }
    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;
    AimdkWholeBodyJointCmd b1 = AimdkWholeBodyJointCmd.sample(); AimdkSystemTelemetry b3 = AimdkSystemTelemetry.sample();
    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return 47;
    if (agpPageCount(48UL, 24u) != 2UL) return 48;
    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return 49;
    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return 50;
    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return 51;
    AgpPage dp0; AgpPage dp1;
    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return 52;
    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }
    AimdkWholeBodyJointCmd d1; AimdkSystemTelemetry d3;
    if (!AimdkWholeBodyJointCmd.decode(reasm[0 .. 24], d1) || !AimdkSystemTelemetry.decode(reasm[24 .. 48], d3)) return 53;
    if (d1.limbGroupIdx != b1.limbGroupIdx || d3.systemStateCode != b3.systemStateCode) return 54;
    if (AgpPage.decode(ap0[0 .. 23], dp0)) return 55;
    ap0[0] = 0x42;
    if (AgpPage.decode(ap0[], dp0)) return 56;
    if (MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujocoAdmitTargetMrad(500) || mujocoAdmitTargetMrad(2000)) return 57;
    if (mujocoComputePdMilli(500, 100, 200) != 780 || mujocoComputePdMilli(-500, 100, 200) != -1000) return 58;
    ubyte[288] mjBuf;
    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf[]) != 0) return 59;
    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf[]) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return 60;
    ubyte[40] mjR40 = 0; mjR40[8] = 16; mjR40[16] = 7;
    MujocoDriverResult mjRes;
    if (!mujocoDecodeDriverResult(mjR40[], mjRes) || mjRes.remoteStatus != 0UL || mjRes.bodyLen != 16UL || mjRes.echoedSeq != 7UL) return 61;
    if (mujocoDecodeDriverResult(mjR40[0 .. 23], mjRes)) return 62;
    return 0;
}
