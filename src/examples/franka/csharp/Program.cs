// Complete franka C# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
using System;
using UwRosV2.Platform;

internal static class Program {
    private static readonly byte[] WsGuest = new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    private static readonly byte[] WsWire = new byte[]{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    private static readonly byte[] WsBad = new byte[]{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};

    private static bool BytesEq(byte[] a, int alen, byte[] b) {
        if (alen != b.Length) return false;
        for (int i = 0; i < alen; ++i) if (a[i] != b[i]) return false;
        return true;
    }

    private static bool CheckObs(byte[] frame) {
        ObservationRecord expected = ObservationRecord.Sample();
        ObservationRecord actual = ObservationRecord.Decode(frame);
        if (actual == null) return false;
        byte[] trunc = new byte[frame.Length - 1];
        Array.Copy(frame, 0, trunc, 0, trunc.Length);
        if (ObservationRecord.Decode(trunc) != null) return false;
        if (actual.Position != expected.Position) return false;
        if (actual.DesiredPosition != expected.DesiredPosition) return false;
        if (actual.CommandedPosition != expected.CommandedPosition) return false;
        if (actual.CommandedVelocity != expected.CommandedVelocity) return false;
        if (actual.CommandedAcceleration != expected.CommandedAcceleration) return false;
        return true;
    }

    public static int Main() {
        byte[] sf = Observation.SampleFrame();
        if (!CheckObs(sf)) return 1;
        if (!CheckObs(new byte[]{0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00})) return 2;
        byte[] reenc = new byte[84];
        int rn = ObservationRecord.Sample().Encode(reenc);
        if (rn != sf.Length || !BytesEq(reenc, rn, sf)) return 3;

        byte[] payload = new byte[]{0x11, 0x22, 0x33, 0x44};
        byte[] env = new byte[12];
        if (DriverEnvelope.EncodeCommand(42UL, payload, env) != 12) return 4;
        ulong seq; byte[] back;
        if (!DriverEnvelope.DecodeFeedback(env, out seq, out back) || seq != 42UL || !BytesEq(back, back.Length, payload)) return 5;
        if (DriverEnvelope.DecodeFeedback(new byte[7], out seq, out back)) return 6;

        RobotClient client = new RobotClient(0u, 0UL);
        if (client.Version() != RobotClient.DefaultVersion) return 7;
        if (client.Profile() != RobotClient.DefaultProfileId) return 8;
        byte[] gbuf = new byte[81];
        byte[] wbuf = new byte[85];
        int gw = 0, ww = 0;
        if (client.DecodeWire(26861737u, false, WsWire, gbuf, out gw) != 0u || !BytesEq(gbuf, gw, WsGuest)) return 9;
        byte[] decSlice = new byte[gw]; Array.Copy(gbuf, 0, decSlice, 0, gw);
        if (client.EncodeWire(26861737u, false, decSlice, wbuf, out ww) != 0u || !BytesEq(wbuf, ww, WsWire)) return 10;
        if (client.DecodeWire(26861737u, false, WsBad, gbuf, out gw) == 0u) return 11;
        if (client.RtValidate(26861737UL, WsWire, gbuf, out gw) != 0u) return 12;
        byte[] rtIn = new byte[Math.Min(WsWire.Length, 168)]; Array.Copy(WsWire, 0, rtIn, 0, rtIn.Length);
        client.RtCompute(26861737UL, rtIn, gbuf, out gw);
        if (DomainSpec.DomainDof != 7 || DomainSpec.DomainControlHz != 1000 || DomainSpec.FRANKA_MODE_OTHER != 0) return 12;
        if (RobotClient.WireTypeCount != 172 || RobotClient.OfficialRecordCount != 200 || RobotClient.RouteCount != 13431) return 13;
        if (RobotClient.HasOfficialRecord("__wros_nonexistent__") || RobotClient.HasRoute("/__wros_nonexistent__")) return 14;
        if (!RobotClient.HasOfficialRecord("unique_identifier_msgs/msg/UUID")) return 15;
        if (!RobotClient.HasRoute("/libfranka/Gripper/readOnce_2f7ea1253d54")) return 16;
        if (!MujocoProtocol.HasNativeMethod("franka::Torques::Torques") || MujocoProtocol.HasNativeMethod("__wros_nonexistent__")) return 17;
        if (!MujocoProtocol.HasNativeGroup("franka::ControllerMode")) return 18;
        {
            FrankaModeRecoveryClient sub = new FrankaModeRecoveryClient(client);
            FrankaModeCmd cmd = FrankaModeCmd.Sample();
            FrankaModeCmd bad = FrankaModeCmd.Sample(); bad.RobotModeReq = 99;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 19;
            if (sub.RecoverAndSetCollision(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 20;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 21;
            FrankaModeCmd drec = FrankaModeCmd.Decode(w24);
            if (drec == null || drec.RobotModeReq != cmd.RobotModeReq) return 22;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (FrankaModeCmd.Decode(t23) != null) return 23;
            w24[0] ^= 0xff;
            if (FrankaModeCmd.Decode(w24) != null) return 24;
            if (sub.RecoverAndSetCollision(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 25;
        }
        {
            FrankaArmMotionClient sub = new FrankaArmMotionClient(client);
            FrankaJointMotionCmd cmd = FrankaJointMotionCmd.Sample();
            FrankaJointMotionCmd bad = FrankaJointMotionCmd.Sample(); bad.MotionTypeCode = 25;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 26;
            if (sub.SendRtJointCommand(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 27;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 28;
            FrankaJointMotionCmd drec = FrankaJointMotionCmd.Decode(w24);
            if (drec == null || drec.MotionTypeCode != cmd.MotionTypeCode) return 29;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (FrankaJointMotionCmd.Decode(t23) != null) return 30;
            w24[0] ^= 0xff;
            if (FrankaJointMotionCmd.Decode(w24) != null) return 31;
            if (sub.SendRtJointCommand(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 32;
        }
        {
            FrankaGripperClient sub = new FrankaGripperClient(client);
            FrankaGripperGraspCmd cmd = FrankaGripperGraspCmd.Sample();
            FrankaGripperGraspCmd bad = FrankaGripperGraspCmd.Sample(); bad.GripperOpCode = 16;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 33;
            if (sub.ExecuteGraspAction(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 34;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 35;
            FrankaGripperGraspCmd drec = FrankaGripperGraspCmd.Decode(w24);
            if (drec == null || drec.GripperOpCode != cmd.GripperOpCode) return 36;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (FrankaGripperGraspCmd.Decode(t23) != null) return 37;
            w24[0] ^= 0xff;
            if (FrankaGripperGraspCmd.Decode(w24) != null) return 38;
            if (sub.ExecuteGraspAction(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 39;
        }
        {
            FrankaModelTelemetryClient sub = new FrankaModelTelemetryClient(client);
            FrankaModelTelemetry cmd = FrankaModelTelemetry.Sample();
            FrankaModelTelemetry bad = FrankaModelTelemetry.Sample(); bad.RobotModeState = 99;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 40;
            if (sub.DecodeRobotStateAndElbow(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 41;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 42;
            FrankaModelTelemetry drec = FrankaModelTelemetry.Decode(w24);
            if (drec == null || drec.RobotModeState != cmd.RobotModeState) return 43;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (FrankaModelTelemetry.Decode(t23) != null) return 44;
            w24[0] ^= 0xff;
            if (FrankaModelTelemetry.Decode(w24) != null) return 45;
            if (sub.DecodeRobotStateAndElbow(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 46;
        }
        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];
        FrankaJointMotionCmd b1 = FrankaJointMotionCmd.Sample(); FrankaModelTelemetry b3 = FrankaModelTelemetry.Sample();
        if (b1.Encode(bw1) != 24 || b3.Encode(bw3) != 24) return 47;
        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];
        if (RobotClient.AgpPageCount(48UL, 24u) != 2UL) return 48;
        if (AgpPage.Encode(1u, 48UL, 0u, bw1, ap0) != 48 || AgpPage.Encode(1u, 48UL, 24u, bw3, ap1) != 48) return 49;
        if (AgpPage.Encode(1u, 48UL, 25u, bw1, ap0) >= 0) return 50;
        AgpPage dp0 = AgpPage.Decode(ap0); AgpPage dp1 = AgpPage.Decode(ap1);
        if (dp0 == null || dp1 == null || dp0.Flags != 1u || dp0.TotalLen != 48UL || dp0.Payload.Length != 24 || dp1.PageOffset != 24u) return 51;
        Array.Copy(dp0.Payload, 0, reasm, 0, 24); Array.Copy(dp1.Payload, 0, reasm, 24, 24);
        byte[] sl1 = new byte[24]; byte[] sl3 = new byte[24];
        Array.Copy(reasm, 0, sl1, 0, 24); Array.Copy(reasm, 24, sl3, 0, 24);
        FrankaJointMotionCmd d1 = FrankaJointMotionCmd.Decode(sl1); FrankaModelTelemetry d3 = FrankaModelTelemetry.Decode(sl3);
        if (d1 == null || d3 == null || d1.MotionTypeCode != b1.MotionTypeCode || d3.RobotModeState != b3.RobotModeState) return 52;
        byte[] apShort = new byte[23]; Array.Copy(ap0, 0, apShort, 0, 23);
        if (AgpPage.Decode(apShort) != null) return 53;
        ap0[0] = 0x42;
        if (AgpPage.Decode(ap0) != null) return 54;
        if (MujocoProtocol.SubmitBytes != 288 || MujocoProtocol.ResultBytes != 40 || !MujocoProtocol.AdmitTargetMrad(500) || MujocoProtocol.AdmitTargetMrad(2000)) return 55;
        if (MujocoProtocol.ComputePdMilli(500, 100, 200) != 780 || MujocoProtocol.ComputePdMilli(-500, 100, 200) != -1000) return 56;
        byte[] mjBuf = new byte[288];
        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf) >= 0) return 57;
        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return 58;
        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;
        MujocoDriverResult mjDec = MujocoProtocol.DecodeDriverResult(mjR40);
        if (mjDec == null || mjDec.RemoteStatus != 0UL || mjDec.BodyLen != 16UL || mjDec.EchoedSeq != 7UL) return 59;
        byte[] mjShort = new byte[23]; Array.Copy(mjR40, 0, mjShort, 0, 23);
        if (MujocoProtocol.DecodeDriverResult(mjShort) != null) return 60;
        return 0;
    }
}
