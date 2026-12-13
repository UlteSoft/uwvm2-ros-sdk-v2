/** Complete franka AssemblyScript WasmMTE example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. */
import {
    DEFAULT_VERSION, DEFAULT_PROFILE_ID,
    WIRE_TYPE_COUNT, OFFICIAL_RECORD_COUNT, ROUTE_COUNT,
    hasOfficialRecord, hasRoute, AgpPage,
    sampleFrame, ObservationRecord, DriverEnvelope, RobotClient,
    DOMAIN_DOF, DOMAIN_CONTROL_HZ, agpPageCount, MUJOCO_SUBMIT_BYTES, MUJOCO_RESULT_BYTES, hasNativeMethod, hasNativeGroup, mujocoAdmitTargetMrad, mujocoComputePdMilli, mujocoEncodeDriverSubmit, mujocoDecodeDriverResult, FRANKA_MODE_OTHER, FrankaModeCmd, FrankaJointMotionCmd, FrankaGripperGraspCmd, FrankaModelTelemetry, FrankaModeRecoveryClient, FrankaArmMotionClient, FrankaGripperClient, FrankaModelTelemetryClient,
} from "uwrosv2/platform/franka/robot";

function makeArr(src: StaticArray<u8>): Uint8Array {
    const out = new Uint8Array(src.length);
    for (let i = 0; i < src.length; ++i) out[i] = unchecked(src[i]);
    return out;
}

function eqBytes(a: Uint8Array, alen: i32, b: Uint8Array): bool {
    if (alen != b.length) return false;
    for (let i = 0; i < alen; ++i) if (a[i] != b[i]) return false;
    return true;
}

function checkObs(frame: Uint8Array): void {
    const expected = ObservationRecord.sample();
    const actual = ObservationRecord.decode(frame);
    if (actual === null) { unreachable(); return; }
    const trunc = frame.subarray(0, frame.length - 1);
    if (ObservationRecord.decode(trunc) !== null) unreachable();
    if (actual.position != expected.position) unreachable();
    if (actual.desired_position != expected.desired_position) unreachable();
    if (actual.commanded_position != expected.commanded_position) unreachable();
    if (actual.commanded_velocity != expected.commanded_velocity) unreachable();
    if (actual.commanded_acceleration != expected.commanded_acceleration) unreachable();
}

const WS_GUEST_DATA: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_WIRE_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_BAD_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const BE_DATA: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];

export function _start(): void {
    const sf = sampleFrame();
    checkObs(sf);
    checkObs(makeArr(BE_DATA));
    const reenc = new Uint8Array(sf.length);
    if (ObservationRecord.sample().encode(reenc) != sf.length || !eqBytes(reenc, sf.length, sf)) unreachable();

    const payload = new Uint8Array(4);
    payload[0] = 0x11; payload[1] = 0x22; payload[2] = 0x33; payload[3] = 0x44;
    const env = new Uint8Array(12);
    if (DriverEnvelope.encodeCommand(42, payload, env) != 12) unreachable();
    if (DriverEnvelope.decodeFeedbackSeq(env) != 42) unreachable();
    const back = DriverEnvelope.decodeFeedbackPayload(env);
    if (back === null || !eqBytes(back, back.length, payload)) unreachable();
    if (DriverEnvelope.decodeFeedbackPayload(new Uint8Array(7)) !== null) unreachable();

    const client = new RobotClient(0, 0);
    if (client.version() != DEFAULT_VERSION) unreachable();
    if (client.profile() != DEFAULT_PROFILE_ID) unreachable();
    const wsGuest = makeArr(WS_GUEST_DATA);
    const wsWire = makeArr(WS_WIRE_DATA);
    const wsBad = makeArr(WS_BAD_DATA);
    const gbuf = new Uint8Array(81);
    const wbuf = new Uint8Array(85);
    const gw = client.decodeWire(26861737, false, wsWire, gbuf);
    if (gw != wsGuest.length || !eqBytes(gbuf, gw, wsGuest)) unreachable();
    const ww = client.encodeWire(26861737, false, gbuf.subarray(0, gw), wbuf);
    if (ww != wsWire.length || !eqBytes(wbuf, ww, wsWire)) unreachable();
    if (client.decodeWire(26861737, false, wsBad, gbuf) >= 0) unreachable();
    if (client.rtValidate(26861737, wsWire, gbuf) < 0) unreachable();
    client.rtCompute(26861737, wsWire.subarray(0, wsWire.length < 168 ? wsWire.length : 168), gbuf);
    if (DOMAIN_DOF != 7 || DOMAIN_CONTROL_HZ != 1000 || FRANKA_MODE_OTHER != 0) unreachable();
    if (WIRE_TYPE_COUNT != 172 || OFFICIAL_RECORD_COUNT != 200 || ROUTE_COUNT != 13431) unreachable();
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) unreachable();
    if (!hasOfficialRecord("unique_identifier_msgs/msg/UUID")) unreachable();
    if (!hasRoute("/libfranka/Gripper/readOnce_2f7ea1253d54")) unreachable();
    if (!hasNativeMethod("franka::Torques::Torques") || hasNativeMethod("__wros_nonexistent__")) unreachable();
    if (!hasNativeGroup("franka::ControllerMode")) unreachable();
    const w24 = new Uint8Array(24); const t23 = new Uint8Array(23); const rb = new Uint8Array(32);
    {
        const sub = new FrankaModeRecoveryClient(client);
        const cmd = FrankaModeCmd.sample();
        const bad = FrankaModeCmd.sample(); bad.robotModeReq = 99;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.recoverAndSetCollision(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = FrankaModeCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.robotModeReq != cmd.robotModeReq) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (FrankaModeCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (FrankaModeCmd.decode(w24) !== null) unreachable();
        if (sub.recoverAndSetCollision(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new FrankaArmMotionClient(client);
        const cmd = FrankaJointMotionCmd.sample();
        const bad = FrankaJointMotionCmd.sample(); bad.motionTypeCode = 25;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.sendRtJointCommand(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = FrankaJointMotionCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.motionTypeCode != cmd.motionTypeCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (FrankaJointMotionCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (FrankaJointMotionCmd.decode(w24) !== null) unreachable();
        if (sub.sendRtJointCommand(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new FrankaGripperClient(client);
        const cmd = FrankaGripperGraspCmd.sample();
        const bad = FrankaGripperGraspCmd.sample(); bad.gripperOpCode = 16;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.executeGraspAction(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = FrankaGripperGraspCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.gripperOpCode != cmd.gripperOpCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (FrankaGripperGraspCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (FrankaGripperGraspCmd.decode(w24) !== null) unreachable();
        if (sub.executeGraspAction(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new FrankaModelTelemetryClient(client);
        const cmd = FrankaModelTelemetry.sample();
        const bad = FrankaModelTelemetry.sample(); bad.robotModeState = 99;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.decodeRobotStateAndElbow(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = FrankaModelTelemetry.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.robotModeState != cmd.robotModeState) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (FrankaModelTelemetry.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (FrankaModelTelemetry.decode(w24) !== null) unreachable();
        if (sub.decodeRobotStateAndElbow(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    const b1 = FrankaJointMotionCmd.sample(); const b3 = FrankaModelTelemetry.sample();
    const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) unreachable();
    if (agpPageCount(48, 24) != 2) unreachable();
    const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
    if (AgpPage.encode(1, 48, 0, bw1, ap0) != 48 || AgpPage.encode(1, 48, 24, bw3, ap1) != 48) unreachable();
    if (AgpPage.encode(1, 48, 25, bw1, ap0) >= 0) unreachable();
    const dp0 = AgpPage.decode(ap0); if (dp0 === null) { unreachable(); return; }
    const dp1 = AgpPage.decode(ap1); if (dp1 === null) { unreachable(); return; }
    if (dp0.flags != 1 || dp0.totalLen != 48 || dp0.payload.length != 24 || dp1.pageOffset != 24) unreachable();
    const d1 = FrankaJointMotionCmd.decode(dp0.payload); if (d1 === null) { unreachable(); return; }
    const d3 = FrankaModelTelemetry.decode(dp1.payload); if (d3 === null) { unreachable(); return; }
    if (d1.motionTypeCode != b1.motionTypeCode || d3.robotModeState != b3.robotModeState) unreachable();
    if (AgpPage.decode(ap0.subarray(0, 23)) !== null) unreachable();
    ap0[0] = 0x42;
    if (AgpPage.decode(ap0) !== null) unreachable();
    if (MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujocoAdmitTargetMrad(500) || mujocoAdmitTargetMrad(2000)) unreachable();
    if (mujocoComputePdMilli(500, 100, 200) != 780 || mujocoComputePdMilli(-500, 100, 200) != -1000) unreachable();
    const mjBuf = new Uint8Array(288);
    if (mujocoEncodeDriverSubmit(7, 1000000, 2000, mjBuf) >= 0) unreachable();
    if (mujocoEncodeDriverSubmit(7, 1000000, 500, mjBuf) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) unreachable();
    const mjR40 = new Uint8Array(40); mjR40[8] = 16; mjR40[16] = 7;
    const mjDec = mujocoDecodeDriverResult(mjR40); if (mjDec === null) { unreachable(); return; }
    if (mjDec.remoteStatus != 0 || mjDec.bodyLen != 16 || mjDec.echoedSeq != 7) unreachable();
    if (mujocoDecodeDriverResult(mjR40.subarray(0, 23)) !== null) unreachable();
}
