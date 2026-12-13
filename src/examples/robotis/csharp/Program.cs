// Complete robotis C# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
using System;
using UwRosV2.Platform;

internal static class Program {
    private static readonly byte[] WsGuest = new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    private static readonly byte[] WsWire = new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    private static readonly byte[] WsBad = new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};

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
        if (actual.Bumper != expected.Bumper) return false;
        if (actual.LeftEncoder != expected.LeftEncoder) return false;
        if (actual.RightEncoder != expected.RightEncoder) return false;
        if (actual.Battery != expected.Battery) return false;
        return true;
    }

    public static int Main() {
        byte[] sf = Observation.SampleFrame();
        if (!CheckObs(sf)) return 1;
        byte[] reenc = new byte[49];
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
        byte[] gbuf = new byte[112];
        byte[] wbuf = new byte[112];
        int gw = 0, ww = 0;
        if (client.DecodeWire(1u, false, WsWire, gbuf, out gw) != 0u || !BytesEq(gbuf, gw, WsGuest)) return 9;
        byte[] decSlice = new byte[gw]; Array.Copy(gbuf, 0, decSlice, 0, gw);
        if (client.EncodeWire(1u, false, decSlice, wbuf, out ww) != 0u || !BytesEq(wbuf, ww, WsWire)) return 10;
        if (client.DecodeWire(1u, false, WsBad, gbuf, out gw) == 0u) return 11;
        if (DomainSpec.DomainDof != 6 || DomainSpec.DomainControlHz != 250 || DomainSpec.DXL_TORQUE_DISABLE != 0) return 12;
        if (RobotClient.WireTypeCount != 1 || RobotClient.OfficialRecordCount != 18 || RobotClient.RouteCount != 6) return 13;
        if (RobotClient.HasOfficialRecord("__wros_nonexistent__") || RobotClient.HasRoute("/__wros_nonexistent__")) return 14;
        if (!RobotClient.HasOfficialRecord("turtlebot3_msgs/SensorState")) return 15;
        if (!RobotClient.HasRoute("/robotis/read")) return 16;
        if (!MujocoProtocol.HasNativeMethod("PortHandler::openPort") || MujocoProtocol.HasNativeMethod("__wros_nonexistent__")) return 17;
        if (!MujocoProtocol.HasNativeGroup("dynamixel_sdk")) return 18;
        {
            DynamixelTorqueModeClient sub = new DynamixelTorqueModeClient(client);
            DynamixelOperatingModeCmd cmd = DynamixelOperatingModeCmd.Sample();
            DynamixelOperatingModeCmd bad = DynamixelOperatingModeCmd.Sample(); bad.DxlMotorId = 300;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 19;
            if (sub.SetOperatingModeAndTorque(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 20;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 21;
            DynamixelOperatingModeCmd drec = DynamixelOperatingModeCmd.Decode(w24);
            if (drec == null || drec.DxlMotorId != cmd.DxlMotorId) return 22;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (DynamixelOperatingModeCmd.Decode(t23) != null) return 23;
            w24[0] ^= 0xff;
            if (DynamixelOperatingModeCmd.Decode(w24) != null) return 24;
            if (sub.SetOperatingModeAndTorque(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 25;
        }
        {
            DynamixelSyncWriteClient sub = new DynamixelSyncWriteClient(client);
            DynamixelSyncGoalCmd cmd = DynamixelSyncGoalCmd.Sample();
            DynamixelSyncGoalCmd bad = DynamixelSyncGoalCmd.Sample(); bad.ServoCount = 64;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 26;
            if (sub.GroupSyncWriteGoalPositions(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 27;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 28;
            DynamixelSyncGoalCmd drec = DynamixelSyncGoalCmd.Decode(w24);
            if (drec == null || drec.ServoCount != cmd.ServoCount) return 29;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (DynamixelSyncGoalCmd.Decode(t23) != null) return 30;
            w24[0] ^= 0xff;
            if (DynamixelSyncGoalCmd.Decode(w24) != null) return 31;
            if (sub.GroupSyncWriteGoalPositions(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 32;
        }
        {
            DynamixelControlTableClient sub = new DynamixelControlTableClient(client);
            DynamixelRegisterIoCmd cmd = DynamixelRegisterIoCmd.Sample();
            DynamixelRegisterIoCmd bad = DynamixelRegisterIoCmd.Sample(); bad.RegAddr = 4096;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 33;
            if (sub.WriteControlTableRegister(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 34;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 35;
            DynamixelRegisterIoCmd drec = DynamixelRegisterIoCmd.Decode(w24);
            if (drec == null || drec.RegAddr != cmd.RegAddr) return 36;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (DynamixelRegisterIoCmd.Decode(t23) != null) return 37;
            w24[0] ^= 0xff;
            if (DynamixelRegisterIoCmd.Decode(w24) != null) return 38;
            if (sub.WriteControlTableRegister(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 39;
        }
        {
            DynamixelBusTelemetryClient sub = new DynamixelBusTelemetryClient(client);
            DynamixelBusTelemetry cmd = DynamixelBusTelemetry.Sample();
            DynamixelBusTelemetry bad = DynamixelBusTelemetry.Sample(); bad.BumperStateMask = 128;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 40;
            if (sub.DecodeTurtleBot3SensorState(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 41;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 42;
            DynamixelBusTelemetry drec = DynamixelBusTelemetry.Decode(w24);
            if (drec == null || drec.BumperStateMask != cmd.BumperStateMask) return 43;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (DynamixelBusTelemetry.Decode(t23) != null) return 44;
            w24[0] ^= 0xff;
            if (DynamixelBusTelemetry.Decode(w24) != null) return 45;
            if (sub.DecodeTurtleBot3SensorState(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 46;
        }
        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];
        DynamixelSyncGoalCmd b1 = DynamixelSyncGoalCmd.Sample(); DynamixelBusTelemetry b3 = DynamixelBusTelemetry.Sample();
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
        DynamixelSyncGoalCmd d1 = DynamixelSyncGoalCmd.Decode(sl1); DynamixelBusTelemetry d3 = DynamixelBusTelemetry.Decode(sl3);
        if (d1 == null || d3 == null || d1.ServoCount != b1.ServoCount || d3.BumperStateMask != b3.BumperStateMask) return 52;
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
