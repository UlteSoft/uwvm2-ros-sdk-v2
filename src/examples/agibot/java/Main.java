// Complete agibot Java (TeaVM) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
package example;

import java.util.Arrays;
import u2rosv2.platform.agibot.Robot;

public final class Main {
    private static final byte[] WS_GUEST = new byte[]{(byte)0x00, (byte)0x00, (byte)0x03, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6f, (byte)0x6b, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    private static final byte[] WS_WIRE = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6f, (byte)0x6b, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    private static final byte[] WS_BAD = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6f, (byte)0x6b, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};

    private static void checkObs(byte[] frame) {
        Robot.ObservationRecord expected = Robot.ObservationRecord.sample();
        Robot.ObservationRecord actual = Robot.ObservationRecord.decode(frame);
        if (actual == null) throw new RuntimeException("decode");
        byte[] trunc = new byte[frame.length - 1];
        System.arraycopy(frame, 0, trunc, 0, trunc.length);
        if (Robot.ObservationRecord.decode(trunc) != null) throw new RuntimeException("trunc");
        if (actual.position != expected.position) throw new RuntimeException("position");
        if (actual.velocity != expected.velocity) throw new RuntimeException("velocity");
        if (actual.effort != expected.effort) throw new RuntimeException("effort");
        if (actual.error_code != expected.error_code) throw new RuntimeException("error_code");
    }

    public static void main(String[] args) {
        byte[] sf = Robot.sampleFrame();
        checkObs(sf);
        checkObs(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x66, (byte)0x72, (byte)0x61, (byte)0x6d, (byte)0x65, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xfc, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x01});
        byte[] reenc = new byte[46];
        int rn = Robot.ObservationRecord.sample().encode(reenc);
        if (rn != sf.length || !Arrays.equals(reenc, sf)) throw new RuntimeException("encode");

        byte[] payload = new byte[]{(byte)0x11, (byte)0x22, (byte)0x33, (byte)0x44};
        byte[] env = new byte[12];
        if (Robot.DriverEnvelope.encodeCommand(42L, payload, env) != 12) throw new RuntimeException("env enc");
        long seq = Robot.DriverEnvelope.decodeFeedbackSeq(env);
        byte[] back = Robot.DriverEnvelope.decodeFeedbackPayload(env);
        if (seq != 42L || !Arrays.equals(back, payload)) throw new RuntimeException("env dec");
        byte[] shortEnv = new byte[7];
        if (Robot.DriverEnvelope.decodeFeedbackPayload(shortEnv) != null) throw new RuntimeException("short");

        Robot.RobotClient client = new Robot.RobotClient(0, 0L);
        if (client.version() != Robot.DEFAULT_VERSION) throw new RuntimeException("version");
        if (client.profile() != 0) throw new RuntimeException("profile");
        byte[] gbuf = new byte[89];
        byte[] wbuf = new byte[96];
        int gw = client.decodeWire(29535449, false, WS_WIRE, gbuf);
        if (gw != WS_GUEST.length) throw new RuntimeException("decodeWire len");
        for (int i = 0; i < gw; ++i) if (gbuf[i] != WS_GUEST[i]) throw new RuntimeException("decodeWire data");
        int ww = client.encodeWire(29535449, false, Arrays.copyOf(gbuf, gw), wbuf);
        if (ww != WS_WIRE.length) throw new RuntimeException("encodeWire len");
        for (int i = 0; i < ww; ++i) if (wbuf[i] != WS_WIRE[i]) throw new RuntimeException("encodeWire data");
        if (client.decodeWire(29535449, false, WS_BAD, gbuf) >= 0) throw new RuntimeException("badWire");
        if (Robot.DOMAIN_DOF != 32 || Robot.DOMAIN_CONTROL_HZ != 500 || Robot.AIMDK_ACTION_IDLE != 0) throw new RuntimeException("dom_meta");
        if (Robot.WIRE_TYPE_COUNT != 133 || Robot.OFFICIAL_RECORD_COUNT != 133 || Robot.ROUTE_COUNT != 358) throw new RuntimeException("parity");
        if (Robot.hasOfficialRecord("__wros_nonexistent__") || Robot.hasRoute("/__wros_nonexistent__")) throw new RuntimeException("neg");
        if (!Robot.hasOfficialRecord("aimdk_msgs/msg/AgentProperties")) throw new RuntimeException("rec");
        if (!Robot.hasRoute("/agent/process_audio_output")) throw new RuntimeException("route");
        if (!Robot.hasNativeMethod("AimdkClient::GetMcAction") || Robot.hasNativeMethod("__wros_nonexistent__")) throw new RuntimeException("nm");
        if (!Robot.hasNativeGroup("aimdk_msgs")) throw new RuntimeException("ng");
        {
            Robot.AimdkLifecycleClient sub = new Robot.AimdkLifecycleClient(client);
            Robot.AimdkLifecycleCmd cmd = Robot.AimdkLifecycleCmd.sample();
            Robot.AimdkLifecycleCmd bad = Robot.AimdkLifecycleCmd.sample(); bad.actionModeCode = 99;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.transitionMcAction(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.AimdkLifecycleCmd dec = Robot.AimdkLifecycleCmd.decode(w24); if (dec == null || dec.actionModeCode != cmd.actionModeCode) throw new RuntimeException("cmd_dec");
            if (Robot.AimdkLifecycleCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.AimdkLifecycleCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.transitionMcAction(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.AimdkWholeBodyMotionClient sub = new Robot.AimdkWholeBodyMotionClient(client);
            Robot.AimdkWholeBodyJointCmd cmd = Robot.AimdkWholeBodyJointCmd.sample();
            Robot.AimdkWholeBodyJointCmd bad = Robot.AimdkWholeBodyJointCmd.sample(); bad.limbGroupIdx = 20;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.publishWholeBodyJoints(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.AimdkWholeBodyJointCmd dec = Robot.AimdkWholeBodyJointCmd.decode(w24); if (dec == null || dec.limbGroupIdx != cmd.limbGroupIdx) throw new RuntimeException("cmd_dec");
            if (Robot.AimdkWholeBodyJointCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.AimdkWholeBodyJointCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.publishWholeBodyJoints(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.AimdkDexHandEffectorClient sub = new Robot.AimdkDexHandEffectorClient(client);
            Robot.AimdkDexHandCmd cmd = Robot.AimdkDexHandCmd.sample();
            Robot.AimdkDexHandCmd bad = Robot.AimdkDexHandCmd.sample(); bad.handSideCode = 7;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.setDexHandGrasp(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.AimdkDexHandCmd dec = Robot.AimdkDexHandCmd.decode(w24); if (dec == null || dec.handSideCode != cmd.handSideCode) throw new RuntimeException("cmd_dec");
            if (Robot.AimdkDexHandCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.AimdkDexHandCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.setDexHandGrasp(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.AimdkSystemTelemetryClient sub = new Robot.AimdkSystemTelemetryClient(client);
            Robot.AimdkSystemTelemetry cmd = Robot.AimdkSystemTelemetry.sample();
            Robot.AimdkSystemTelemetry bad = Robot.AimdkSystemTelemetry.sample(); bad.systemStateCode = 77;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.decodeSystemTelemetry(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.AimdkSystemTelemetry dec = Robot.AimdkSystemTelemetry.decode(w24); if (dec == null || dec.systemStateCode != cmd.systemStateCode) throw new RuntimeException("cmd_dec");
            if (Robot.AimdkSystemTelemetry.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.AimdkSystemTelemetry.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.decodeSystemTelemetry(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        byte[] batch48 = new byte[48];
        Robot.AimdkWholeBodyJointCmd b1 = Robot.AimdkWholeBodyJointCmd.sample(); Robot.AimdkSystemTelemetry b3 = Robot.AimdkSystemTelemetry.sample();
        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];
        if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) throw new RuntimeException("batch48");
        System.arraycopy(bw1, 0, batch48, 0, 24); System.arraycopy(bw3, 0, batch48, 24, 24);
        if (Robot.agpPageCount(48L, 24) != 2L) throw new RuntimeException("agp_cnt");
        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];
        if (Robot.AgpPage.encode(1, 48L, 0, bw1, ap0) != 48 || Robot.AgpPage.encode(1, 48L, 24, bw3, ap1) != 48) throw new RuntimeException("ap_enc");
        if (Robot.AgpPage.encode(1, 48L, 25, bw1, ap0) >= 0) throw new RuntimeException("ap_ovf");
        Robot.AgpPage dp0 = Robot.AgpPage.decode(ap0); Robot.AgpPage dp1 = Robot.AgpPage.decode(ap1);
        if (dp0 == null || dp1 == null || dp0.flags != 1 || dp0.totalLen != 48L || dp0.payload.length != 24 || dp1.pageOffset != 24) throw new RuntimeException("ap_dec");
        System.arraycopy(dp0.payload, 0, reasm, 0, 24); System.arraycopy(dp1.payload, 0, reasm, 24, 24);
        Robot.AimdkWholeBodyJointCmd d1 = Robot.AimdkWholeBodyJointCmd.decode(Arrays.copyOfRange(reasm, 0, 24));
        Robot.AimdkSystemTelemetry d3 = Robot.AimdkSystemTelemetry.decode(Arrays.copyOfRange(reasm, 24, 48));
        if (d1 == null || d3 == null || d1.limbGroupIdx != b1.limbGroupIdx || d3.systemStateCode != b3.systemStateCode) throw new RuntimeException("reasm");
        if (Robot.AgpPage.decode(Arrays.copyOf(ap0, 23)) != null) throw new RuntimeException("agp short");
        ap0[0] = (byte)0x42;
        if (Robot.AgpPage.decode(ap0) != null) throw new RuntimeException("agp magic");
        if (Robot.MUJOCO_SUBMIT_BYTES != 288 || Robot.MUJOCO_RESULT_BYTES != 40 || !Robot.mujocoAdmitTargetMrad(500) || Robot.mujocoAdmitTargetMrad(2000)) throw new RuntimeException("mj_meta");
        if (Robot.mujocoComputePdMilli(500, 100, 200) != 780 || Robot.mujocoComputePdMilli(-500, 100, 200) != -1000) throw new RuntimeException("mj_pd");
        byte[] mjBuf = new byte[288];
        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 2000, mjBuf) >= 0) throw new RuntimeException("mj_rej");
        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 500, mjBuf) != 288 || (mjBuf[262] & 0xff) != 0xe0 || (mjBuf[263] & 0xff) != 0x3f) throw new RuntimeException("mj_enc");
        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;
        Robot.MujocoDriverResult mjDec = Robot.mujocoDecodeDriverResult(mjR40);
        if (mjDec == null || mjDec.remoteStatus != 0L || mjDec.bodyLen != 16L || mjDec.echoedSeq != 7L) throw new RuntimeException("mj_dec");
        if (Robot.mujocoDecodeDriverResult(Arrays.copyOf(mjR40, 23)) != null) throw new RuntimeException("mj_short");
    }
}
