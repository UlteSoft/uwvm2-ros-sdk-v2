// Complete leju D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import uwrosv2.leju.robot;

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
    if (actual.voltage != expected.voltage) return false;
    if (actual.current != expected.current) return false;
    if (actual.percentage != expected.percentage) return false;
    if (actual.temperatures != expected.temperatures) return false;
    return true;
}

int main() {
    if (!checkObs(SAMPLE_FRAME[])) return 1;
    ObservationRecord smp = ObservationRecord.sample();
    ubyte[44] reenc;
    if (smp.encode(reenc[]) != SAMPLE_FRAME.length || !bytesEq(reenc[], SAMPLE_FRAME[])) return 3;

    immutable ubyte[4] payload = [0x11, 0x22, 0x33, 0x44];
    ubyte[12] env;
    if (DriverEnvelope.encodeCommand(42UL, payload[], env[]) != 12) return 4;
    ulong seq = 0; const(ubyte)[] back;
    if (!DriverEnvelope.decodeFeedback(env[], seq, back) || seq != 42UL || !bytesEq(back, payload[])) return 5;
    if (DriverEnvelope.decodeFeedback(env[0 .. 7], seq, back)) return 6;

    RobotClient client;
    if (client.hostVersion() != DEFAULT_VERSION) return 7;
    if (client.hostProfile() != DEFAULT_PROFILE_ID) return 8;
    immutable ubyte[44] wsGuest = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[44] wsWire = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[43] wsBad = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    ubyte[108] gbuf;
    ubyte[108] wbuf;
    ulong gw = 0, ww = 0;
    if (client.decodeWire(1u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;
    if (client.encodeWire(1u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;
    if (client.decodeWire(1u, false, wsBad[], gbuf[], gw) == 0) return 11;
    if (DOMAIN_DOF != 28 || DOMAIN_CONTROL_HZ != 500 || KUAVO_PHASE_PASSIVE != 0) return 12;
    if (WIRE_TYPE_COUNT != 1 || OFFICIAL_RECORD_COUNT != 17 || ROUTE_COUNT != 6) return 13;
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;
    if (!hasOfficialRecord("kuavo_msgs/BatteryInfo")) return 15;
    if (!hasRoute("/leju/read")) return 16;
    if (!hasNativeMethod("KuavoRobot::init") || hasNativeMethod("__wros_nonexistent__")) return 17;
    if (!hasNativeGroup("kuavo_msgs")) return 18;
    {
        KuavoPhaseLifecycleClient sub = KuavoPhaseLifecycleClient(client);
        KuavoPhaseModeCmd cmd = KuavoPhaseModeCmd.sample();
        KuavoPhaseModeCmd bad = cmd; bad.gaitPhaseCode = 77;
        KuavoPhaseModeCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 19;
        if (sub.changeGaitPhaseAndArmMode(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 20;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 21;
        if (!KuavoPhaseModeCmd.decode(w24[], drec) || drec.gaitPhaseCode != cmd.gaitPhaseCode) return 22;
        if (KuavoPhaseModeCmd.decode(w24[0 .. 23], drec)) return 23;
        w24[0] ^= 0xff;
        if (KuavoPhaseModeCmd.decode(w24[], drec)) return 24;
        if (sub.changeGaitPhaseAndArmMode(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 25;
    }
    {
        KuavoWholeBodyMotionClient sub = KuavoWholeBodyMotionClient(client);
        KuavoWholeBodyJointCmd cmd = KuavoWholeBodyJointCmd.sample();
        KuavoWholeBodyJointCmd bad = cmd; bad.jointSlotIdx = 64;
        KuavoWholeBodyJointCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 26;
        if (sub.publishWholeBodyCmd(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 27;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 28;
        if (!KuavoWholeBodyJointCmd.decode(w24[], drec) || drec.jointSlotIdx != cmd.jointSlotIdx) return 29;
        if (KuavoWholeBodyJointCmd.decode(w24[0 .. 23], drec)) return 30;
        w24[0] ^= 0xff;
        if (KuavoWholeBodyJointCmd.decode(w24[], drec)) return 31;
        if (sub.publishWholeBodyCmd(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 32;
    }
    {
        KuavoDexHandHeadClient sub = KuavoDexHandHeadClient(client);
        KuavoDexHandHeadCmd cmd = KuavoDexHandHeadCmd.sample();
        KuavoDexHandHeadCmd bad = cmd; bad.handSideCode = 6;
        KuavoDexHandHeadCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 33;
        if (sub.controlDexHandAndHead(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 34;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 35;
        if (!KuavoDexHandHeadCmd.decode(w24[], drec) || drec.handSideCode != cmd.handSideCode) return 36;
        if (KuavoDexHandHeadCmd.decode(w24[0 .. 23], drec)) return 37;
        w24[0] ^= 0xff;
        if (KuavoDexHandHeadCmd.decode(w24[], drec)) return 38;
        if (sub.controlDexHandAndHead(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 39;
    }
    {
        KuavoHumanoidTelemetryClient sub = KuavoHumanoidTelemetryClient(client);
        KuavoHumanoidTelemetry cmd = KuavoHumanoidTelemetry.sample();
        KuavoHumanoidTelemetry bad = cmd; bad.gaitPhaseCode = 99;
        KuavoHumanoidTelemetry drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 40;
        if (sub.readBatteryAndSensors(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 41;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 42;
        if (!KuavoHumanoidTelemetry.decode(w24[], drec) || drec.gaitPhaseCode != cmd.gaitPhaseCode) return 43;
        if (KuavoHumanoidTelemetry.decode(w24[0 .. 23], drec)) return 44;
        w24[0] ^= 0xff;
        if (KuavoHumanoidTelemetry.decode(w24[], drec)) return 45;
        if (sub.readBatteryAndSensors(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 46;
    }
    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;
    KuavoWholeBodyJointCmd b1 = KuavoWholeBodyJointCmd.sample(); KuavoHumanoidTelemetry b3 = KuavoHumanoidTelemetry.sample();
    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return 47;
    if (agpPageCount(48UL, 24u) != 2UL) return 48;
    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return 49;
    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return 50;
    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return 51;
    AgpPage dp0; AgpPage dp1;
    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return 52;
    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }
    KuavoWholeBodyJointCmd d1; KuavoHumanoidTelemetry d3;
    if (!KuavoWholeBodyJointCmd.decode(reasm[0 .. 24], d1) || !KuavoHumanoidTelemetry.decode(reasm[24 .. 48], d3)) return 53;
    if (d1.jointSlotIdx != b1.jointSlotIdx || d3.gaitPhaseCode != b3.gaitPhaseCode) return 54;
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
