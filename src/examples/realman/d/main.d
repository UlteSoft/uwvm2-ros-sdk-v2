// Complete realman D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import uwrosv2.realman.robot;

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
    if (actual.joint_error != expected.joint_error) return false;
    if (actual.dof != expected.dof) return false;
    return true;
}

int main() {
    if (!checkObs(SAMPLE_FRAME[])) return 1;
    immutable ubyte[13] sampleBe = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02, 0x02];
    if (!checkObs(sampleBe[])) return 2;
    ObservationRecord smp = ObservationRecord.sample();
    ubyte[13] reenc;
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
    immutable ubyte[9] wsGuest = [0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[13] wsWire = [0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[12] wsBad = [0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    ubyte[73] gbuf;
    ubyte[77] wbuf;
    ulong gw = 0, ww = 0;
    if (client.decodeWire(1u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;
    if (client.encodeWire(1u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;
    if (client.decodeWire(1u, false, wsBad[], gbuf[], gw) == 0) return 11;
    if (DOMAIN_DOF != 7 || DOMAIN_CONTROL_HZ != 500 || REALMAN_ARM_DISABLED != 0) return 12;
    if (WIRE_TYPE_COUNT != 1 || OFFICIAL_RECORD_COUNT != 18 || ROUTE_COUNT != 3) return 13;
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;
    if (!hasOfficialRecord("rm_ros_interfaces/Jointerrorcode")) return 15;
    if (!hasRoute("/realman/read")) return 16;
    if (!hasNativeMethod("RM_Arm::rm_create_robot_arm") || hasNativeMethod("__wros_nonexistent__")) return 17;
    if (!hasNativeGroup("rm_ros_interfaces")) return 18;
    {
        RealmanArmStateClient sub = RealmanArmStateClient(client);
        RealmanArmEnableCmd cmd = RealmanArmEnableCmd.sample();
        RealmanArmEnableCmd bad = cmd; bad.armEnableBit = 8;
        RealmanArmEnableCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 19;
        if (sub.setArmPowerAndCollision(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 20;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 21;
        if (!RealmanArmEnableCmd.decode(w24[], drec) || drec.armEnableBit != cmd.armEnableBit) return 22;
        if (RealmanArmEnableCmd.decode(w24[0 .. 23], drec)) return 23;
        w24[0] ^= 0xff;
        if (RealmanArmEnableCmd.decode(w24[], drec)) return 24;
        if (sub.setArmPowerAndCollision(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 25;
    }
    {
        RealmanCanfdMoveClient sub = RealmanCanfdMoveClient(client);
        RealmanMoveJServoCmd cmd = RealmanMoveJServoCmd.sample();
        RealmanMoveJServoCmd bad = cmd; bad.cmdKindCode = 18;
        RealmanMoveJServoCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 26;
        if (sub.sendMovejCanfd(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 27;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 28;
        if (!RealmanMoveJServoCmd.decode(w24[], drec) || drec.cmdKindCode != cmd.cmdKindCode) return 29;
        if (RealmanMoveJServoCmd.decode(w24[0 .. 23], drec)) return 30;
        w24[0] ^= 0xff;
        if (RealmanMoveJServoCmd.decode(w24[], drec)) return 31;
        if (sub.sendMovejCanfd(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 32;
    }
    {
        RealmanForceGripperClient sub = RealmanForceGripperClient(client);
        RealmanForceGripperCmd cmd = RealmanForceGripperCmd.sample();
        RealmanForceGripperCmd bad = cmd; bad.effectorOpCode = 15;
        RealmanForceGripperCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 33;
        if (sub.pickGripperAndZeroForce(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 34;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 35;
        if (!RealmanForceGripperCmd.decode(w24[], drec) || drec.effectorOpCode != cmd.effectorOpCode) return 36;
        if (RealmanForceGripperCmd.decode(w24[0 .. 23], drec)) return 37;
        w24[0] ^= 0xff;
        if (RealmanForceGripperCmd.decode(w24[], drec)) return 38;
        if (sub.pickGripperAndZeroForce(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 39;
    }
    {
        RealmanRealtimeTelemetryClient sub = RealmanRealtimeTelemetryClient(client);
        RealmanArmTelemetry cmd = RealmanArmTelemetry.sample();
        RealmanArmTelemetry bad = cmd; bad.armErrCode = 99999;
        RealmanArmTelemetry drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 40;
        if (sub.decodeJointErrorAndState(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 41;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 42;
        if (!RealmanArmTelemetry.decode(w24[], drec) || drec.armErrCode != cmd.armErrCode) return 43;
        if (RealmanArmTelemetry.decode(w24[0 .. 23], drec)) return 44;
        w24[0] ^= 0xff;
        if (RealmanArmTelemetry.decode(w24[], drec)) return 45;
        if (sub.decodeJointErrorAndState(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 46;
    }
    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;
    RealmanMoveJServoCmd b1 = RealmanMoveJServoCmd.sample(); RealmanArmTelemetry b3 = RealmanArmTelemetry.sample();
    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return 47;
    if (agpPageCount(48UL, 24u) != 2UL) return 48;
    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return 49;
    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return 50;
    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return 51;
    AgpPage dp0; AgpPage dp1;
    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return 52;
    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }
    RealmanMoveJServoCmd d1; RealmanArmTelemetry d3;
    if (!RealmanMoveJServoCmd.decode(reasm[0 .. 24], d1) || !RealmanArmTelemetry.decode(reasm[24 .. 48], d3)) return 53;
    if (d1.cmdKindCode != b1.cmdKindCode || d3.armErrCode != b3.armErrCode) return 54;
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
