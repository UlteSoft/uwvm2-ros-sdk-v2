/** Complete doosan AssemblyScript WasmMTE example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. */
import {
    DEFAULT_VERSION, DEFAULT_PROFILE_ID,
    WIRE_TYPE_COUNT, OFFICIAL_RECORD_COUNT, ROUTE_COUNT,
    hasOfficialRecord, hasRoute, AgpPage,
    sampleFrame, ObservationRecord, DriverEnvelope, RobotClient,
    DOMAIN_DOF, DOMAIN_CONTROL_HZ, agpPageCount, MUJOCO_SUBMIT_BYTES, MUJOCO_RESULT_BYTES, hasNativeMethod, hasNativeGroup, mujocoAdmitTargetMrad, mujocoComputePdMilli, mujocoEncodeDriverSubmit, mujocoDecodeDriverResult, DR_STATE_INITIALIZING, DoosanAccessModeCmd, DoosanMoveJRtCmd, DoosanForceControlCmd, DoosanMonitoringTelemetry, DoosanAccessControlClient, DoosanRtMotionClient, DoosanForceComplianceClient, DoosanMonitoringTelemetryClient,
} from "uwrosv2/platform/doosan/robot";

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
    if (actual.level != expected.level) unreachable();
    if (actual.group != expected.group) unreachable();
    if (actual.index != expected.index) unreachable();
}

const WS_GUEST_DATA: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_WIRE_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_BAD_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];

export function _start(): void {
    const sf = sampleFrame();
    checkObs(sf);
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
    const gbuf = new Uint8Array(70);
    const wbuf = new Uint8Array(76);
    const gw = client.decodeWire(5509679, false, wsWire, gbuf);
    if (gw != wsGuest.length || !eqBytes(gbuf, gw, wsGuest)) unreachable();
    const ww = client.encodeWire(5509679, false, gbuf.subarray(0, gw), wbuf);
    if (ww != wsWire.length || !eqBytes(wbuf, ww, wsWire)) unreachable();
    if (client.decodeWire(5509679, false, wsBad, gbuf) >= 0) unreachable();
    if (DOMAIN_DOF != 6 || DOMAIN_CONTROL_HZ != 1000 || DR_STATE_INITIALIZING != 0) unreachable();
    if (WIRE_TYPE_COUNT != 356 || OFFICIAL_RECORD_COUNT != 356 || ROUTE_COUNT != 3854) unreachable();
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) unreachable();
    if (!hasOfficialRecord("action_msgs/msg/GoalInfo")) unreachable();
    if (!hasRoute("/dsr_joint_position_controller/command")) unreachable();
    if (!hasNativeMethod("c/CheckNewFlange") || hasNativeMethod("__wros_nonexistent__")) unreachable();
    if (!hasNativeGroup("drfl")) unreachable();
    const w24 = new Uint8Array(24); const t23 = new Uint8Array(23); const rb = new Uint8Array(32);
    {
        const sub = new DoosanAccessControlClient(client);
        const cmd = DoosanAccessModeCmd.sample();
        const bad = DoosanAccessModeCmd.sample(); bad.accessCtrlCode = 20;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.requestAccessAndMode(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = DoosanAccessModeCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.accessCtrlCode != cmd.accessCtrlCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (DoosanAccessModeCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (DoosanAccessModeCmd.decode(w24) !== null) unreachable();
        if (sub.requestAccessAndMode(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new DoosanRtMotionClient(client);
        const cmd = DoosanMoveJRtCmd.sample();
        const bad = DoosanMoveJRtCmd.sample(); bad.trajCoordMode = 18;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.sendRtServoJoint(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = DoosanMoveJRtCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.trajCoordMode != cmd.trajCoordMode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (DoosanMoveJRtCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (DoosanMoveJRtCmd.decode(w24) !== null) unreachable();
        if (sub.sendRtServoJoint(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new DoosanForceComplianceClient(client);
        const cmd = DoosanForceControlCmd.sample();
        const bad = DoosanForceControlCmd.sample(); bad.complianceEnable = 5;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.configureTaskCompliance(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = DoosanForceControlCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.complianceEnable != cmd.complianceEnable) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (DoosanForceControlCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (DoosanForceControlCmd.decode(w24) !== null) unreachable();
        if (sub.configureTaskCompliance(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new DoosanMonitoringTelemetryClient(client);
        const cmd = DoosanMonitoringTelemetry.sample();
        const bad = DoosanMonitoringTelemetry.sample(); bad.robotStateCode = 99;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.pollMonitoringAndAlarm(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = DoosanMonitoringTelemetry.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.robotStateCode != cmd.robotStateCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (DoosanMonitoringTelemetry.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (DoosanMonitoringTelemetry.decode(w24) !== null) unreachable();
        if (sub.pollMonitoringAndAlarm(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    const b1 = DoosanMoveJRtCmd.sample(); const b3 = DoosanMonitoringTelemetry.sample();
    const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) unreachable();
    if (agpPageCount(48, 24) != 2) unreachable();
    const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
    if (AgpPage.encode(1, 48, 0, bw1, ap0) != 48 || AgpPage.encode(1, 48, 24, bw3, ap1) != 48) unreachable();
    if (AgpPage.encode(1, 48, 25, bw1, ap0) >= 0) unreachable();
    const dp0 = AgpPage.decode(ap0); if (dp0 === null) { unreachable(); return; }
    const dp1 = AgpPage.decode(ap1); if (dp1 === null) { unreachable(); return; }
    if (dp0.flags != 1 || dp0.totalLen != 48 || dp0.payload.length != 24 || dp1.pageOffset != 24) unreachable();
    const d1 = DoosanMoveJRtCmd.decode(dp0.payload); if (d1 === null) { unreachable(); return; }
    const d3 = DoosanMonitoringTelemetry.decode(dp1.payload); if (d3 === null) { unreachable(); return; }
    if (d1.trajCoordMode != b1.trajCoordMode || d3.robotStateCode != b3.robotStateCode) unreachable();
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
