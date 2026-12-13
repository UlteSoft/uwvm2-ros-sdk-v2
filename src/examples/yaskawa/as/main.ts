/** Complete yaskawa AssemblyScript WasmMTE example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. */
import {
    DEFAULT_VERSION, DEFAULT_PROFILE_ID,
    WIRE_TYPE_COUNT, OFFICIAL_RECORD_COUNT, ROUTE_COUNT,
    hasOfficialRecord, hasRoute, AgpPage,
    sampleFrame, ObservationRecord, DriverEnvelope, RobotClient,
    DOMAIN_DOF, DOMAIN_CONTROL_HZ, agpPageCount, MUJOCO_SUBMIT_BYTES, MUJOCO_RESULT_BYTES, hasNativeMethod, hasNativeGroup, mujocoAdmitTargetMrad, mujocoComputePdMilli, mujocoEncodeDriverSubmit, mujocoDecodeDriverResult, MOTOROS2_READY_CODE, MotoRos2TrajModeCmd, MotoRos2JointTrajPtCmd, MotoRos2SingleIoCmd, MotoRos2ControllerTelemetry, MotoRos2ServoModeClient, MotoRos2TrajQueueClient, MotoRos2IoRegisterClient, MotoRos2StatusTelemetryClient,
} from "uwrosv2/platform/yaskawa/robot";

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
    if (actual.number != expected.number) unreachable();
    if (actual.sub_code != expected.sub_code) unreachable();
    if (actual.datetime_sec != expected.datetime_sec) unreachable();
    if (actual.datetime_nanosec != expected.datetime_nanosec) unreachable();
}

const WS_GUEST_DATA: StaticArray<u8> = [0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_WIRE_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_BAD_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const BE_DATA: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8];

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
    const gbuf = new Uint8Array(87);
    const wbuf = new Uint8Array(92);
    const gw = client.decodeWire(1, false, wsWire, gbuf);
    if (gw != wsGuest.length || !eqBytes(gbuf, gw, wsGuest)) unreachable();
    const ww = client.encodeWire(1, false, gbuf.subarray(0, gw), wbuf);
    if (ww != wsWire.length || !eqBytes(wbuf, ww, wsWire)) unreachable();
    if (client.decodeWire(1, false, wsBad, gbuf) >= 0) unreachable();
    if (DOMAIN_DOF != 6 || DOMAIN_CONTROL_HZ != 250 || MOTOROS2_READY_CODE != 0) unreachable();
    if (WIRE_TYPE_COUNT != 1 || OFFICIAL_RECORD_COUNT != 19 || ROUTE_COUNT != 3) unreachable();
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) unreachable();
    if (!hasOfficialRecord("motoros2_interfaces/ErrorInfo")) unreachable();
    if (!hasRoute("/yaskawa/read")) unreachable();
    if (!hasNativeMethod("MotoRos2::Init") || hasNativeMethod("__wros_nonexistent__")) unreachable();
    if (!hasNativeGroup("motoros2_interfaces")) unreachable();
    const w24 = new Uint8Array(24); const t23 = new Uint8Array(23); const rb = new Uint8Array(32);
    {
        const sub = new MotoRos2ServoModeClient(client);
        const cmd = MotoRos2TrajModeCmd.sample();
        const bad = MotoRos2TrajModeCmd.sample(); bad.trajModeOp = 25;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.startTrajectoryMode(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = MotoRos2TrajModeCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.trajModeOp != cmd.trajModeOp) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (MotoRos2TrajModeCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (MotoRos2TrajModeCmd.decode(w24) !== null) unreachable();
        if (sub.startTrajectoryMode(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new MotoRos2TrajQueueClient(client);
        const cmd = MotoRos2JointTrajPtCmd.sample();
        const bad = MotoRos2JointTrajPtCmd.sample(); bad.groupIdx = 12;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.sendJointTrajectoryPoint(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = MotoRos2JointTrajPtCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.groupIdx != cmd.groupIdx) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (MotoRos2JointTrajPtCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (MotoRos2JointTrajPtCmd.decode(w24) !== null) unreachable();
        if (sub.sendJointTrajectoryPoint(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new MotoRos2IoRegisterClient(client);
        const cmd = MotoRos2SingleIoCmd.sample();
        const bad = MotoRos2SingleIoCmd.sample(); bad.ioWriteBit = 7;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.writeSingleIoAddress(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = MotoRos2SingleIoCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.ioWriteBit != cmd.ioWriteBit) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (MotoRos2SingleIoCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (MotoRos2SingleIoCmd.decode(w24) !== null) unreachable();
        if (sub.writeSingleIoAddress(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new MotoRos2StatusTelemetryClient(client);
        const cmd = MotoRos2ControllerTelemetry.sample();
        const bad = MotoRos2ControllerTelemetry.sample(); bad.motionReadyBit = 8;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.decodeErrorInfoAndStatus(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = MotoRos2ControllerTelemetry.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.motionReadyBit != cmd.motionReadyBit) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (MotoRos2ControllerTelemetry.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (MotoRos2ControllerTelemetry.decode(w24) !== null) unreachable();
        if (sub.decodeErrorInfoAndStatus(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    const b1 = MotoRos2JointTrajPtCmd.sample(); const b3 = MotoRos2ControllerTelemetry.sample();
    const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) unreachable();
    if (agpPageCount(48, 24) != 2) unreachable();
    const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
    if (AgpPage.encode(1, 48, 0, bw1, ap0) != 48 || AgpPage.encode(1, 48, 24, bw3, ap1) != 48) unreachable();
    if (AgpPage.encode(1, 48, 25, bw1, ap0) >= 0) unreachable();
    const dp0 = AgpPage.decode(ap0); if (dp0 === null) { unreachable(); return; }
    const dp1 = AgpPage.decode(ap1); if (dp1 === null) { unreachable(); return; }
    if (dp0.flags != 1 || dp0.totalLen != 48 || dp0.payload.length != 24 || dp1.pageOffset != 24) unreachable();
    const d1 = MotoRos2JointTrajPtCmd.decode(dp0.payload); if (d1 === null) { unreachable(); return; }
    const d3 = MotoRos2ControllerTelemetry.decode(dp1.payload); if (d3 === null) { unreachable(); return; }
    if (d1.groupIdx != b1.groupIdx || d3.motionReadyBit != b3.motionReadyBit) unreachable();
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
