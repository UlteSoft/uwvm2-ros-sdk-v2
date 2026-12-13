/** Complete nvidia-isaac-ros AssemblyScript WasmMTE example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. */
import {
    DEFAULT_VERSION, DEFAULT_PROFILE_ID,
    WIRE_TYPE_COUNT, OFFICIAL_RECORD_COUNT, ROUTE_COUNT,
    hasOfficialRecord, hasRoute, AgpPage,
    sampleFrame, ObservationRecord, DriverEnvelope, RobotClient,
    DOMAIN_DOF, DOMAIN_CONTROL_HZ, agpPageCount, MUJOCO_SUBMIT_BYTES, MUJOCO_RESULT_BYTES, hasNativeMethod, hasNativeGroup, mujocoAdmitTargetMrad, mujocoComputePdMilli, mujocoEncodeDriverSubmit, mujocoDecodeDriverResult, NITROS_GRAPH_UNCONFIGURED, NitrosGraphConfigCmd, VisualSlamPoseQueryCmd, NvbloxMeshSliceCmd, NitrosPerfTelemetry, NitrosGraphLifecycleClient, VisualSlamTrackingClient, NvbloxReconstructionClient, NitrosPerfTelemetryClient,
} from "uwrosv2/platform/nvidia-isaac-ros/robot";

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
    if (actual.rank != expected.rank) unreachable();
    if (actual.dims != expected.dims) unreachable();
}

const WS_GUEST_DATA: StaticArray<u8> = [0x02, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00];
const WS_WIRE_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00];
const WS_BAD_DATA: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00];
const BE_DATA: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80];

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
    const gbuf = new Uint8Array(77);
    const wbuf = new Uint8Array(84);
    const gw = client.decodeWire(1, false, wsWire, gbuf);
    if (gw != wsGuest.length || !eqBytes(gbuf, gw, wsGuest)) unreachable();
    const ww = client.encodeWire(1, false, gbuf.subarray(0, gw), wbuf);
    if (ww != wsWire.length || !eqBytes(wbuf, ww, wsWire)) unreachable();
    if (client.decodeWire(1, false, wsBad, gbuf) >= 0) unreachable();
    if (DOMAIN_DOF != 8 || DOMAIN_CONTROL_HZ != 120 || NITROS_GRAPH_UNCONFIGURED != 1) unreachable();
    if (WIRE_TYPE_COUNT != 1 || OFFICIAL_RECORD_COUNT != 18 || ROUTE_COUNT != 3) unreachable();
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) unreachable();
    if (!hasOfficialRecord("isaac_ros_tensor_list_interfaces/TensorShape")) unreachable();
    if (!hasRoute("/nvidia_isaac_ros/read")) unreachable();
    if (!hasNativeMethod("NitrosNode::onConfigure") || hasNativeMethod("__wros_nonexistent__")) unreachable();
    if (!hasNativeGroup("isaac_ros_nitros")) unreachable();
    const w24 = new Uint8Array(24); const t23 = new Uint8Array(23); const rb = new Uint8Array(32);
    {
        const sub = new NitrosGraphLifecycleClient(client);
        const cmd = NitrosGraphConfigCmd.sample();
        const bad = NitrosGraphConfigCmd.sample(); bad.graphStateReq = 99;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.activateNitrosPipeline(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = NitrosGraphConfigCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.graphStateReq != cmd.graphStateReq) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (NitrosGraphConfigCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (NitrosGraphConfigCmd.decode(w24) !== null) unreachable();
        if (sub.activateNitrosPipeline(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new VisualSlamTrackingClient(client);
        const cmd = VisualSlamPoseQueryCmd.sample();
        const bad = VisualSlamPoseQueryCmd.sample(); bad.trackingOpCode = 44;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.runVisualSlamReset(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = VisualSlamPoseQueryCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.trackingOpCode != cmd.trackingOpCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (VisualSlamPoseQueryCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (VisualSlamPoseQueryCmd.decode(w24) !== null) unreachable();
        if (sub.runVisualSlamReset(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new NvbloxReconstructionClient(client);
        const cmd = NvbloxMeshSliceCmd.sample();
        const bad = NvbloxMeshSliceCmd.sample(); bad.esdfSliceEnable = 6;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.updateNvbloxEsdfSlice(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = NvbloxMeshSliceCmd.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.esdfSliceEnable != cmd.esdfSliceEnable) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (NvbloxMeshSliceCmd.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (NvbloxMeshSliceCmd.decode(w24) !== null) unreachable();
        if (sub.updateNvbloxEsdfSlice(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    {
        const sub = new NitrosPerfTelemetryClient(client);
        const cmd = NitrosPerfTelemetry.sample();
        const bad = NitrosPerfTelemetry.sample(); bad.vslamStateCode = 77;
        if (bad.validate() || bad.encode(w24) >= 0) unreachable();
        if (sub.decodeTensorAndSlamMetrics(bad, rb) != -22 || sub.nextSeq != 1) unreachable();
        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();
        const dec = NitrosPerfTelemetry.decode(w24);
        if (dec === null) { unreachable(); return; }
        if (dec.vslamStateCode != cmd.vslamStateCode) unreachable();
        for (let i = 0; i < 23; ++i) t23[i] = w24[i];
        if (NitrosPerfTelemetry.decode(t23) !== null) unreachable();
        w24[0] ^= 0xff;
        if (NitrosPerfTelemetry.decode(w24) !== null) unreachable();
        if (sub.decodeTensorAndSlamMetrics(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();
    }
    const b1 = VisualSlamPoseQueryCmd.sample(); const b3 = NitrosPerfTelemetry.sample();
    const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) unreachable();
    if (agpPageCount(48, 24) != 2) unreachable();
    const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
    if (AgpPage.encode(1, 48, 0, bw1, ap0) != 48 || AgpPage.encode(1, 48, 24, bw3, ap1) != 48) unreachable();
    if (AgpPage.encode(1, 48, 25, bw1, ap0) >= 0) unreachable();
    const dp0 = AgpPage.decode(ap0); if (dp0 === null) { unreachable(); return; }
    const dp1 = AgpPage.decode(ap1); if (dp1 === null) { unreachable(); return; }
    if (dp0.flags != 1 || dp0.totalLen != 48 || dp0.payload.length != 24 || dp1.pageOffset != 24) unreachable();
    const d1 = VisualSlamPoseQueryCmd.decode(dp0.payload); if (d1 === null) { unreachable(); return; }
    const d3 = NitrosPerfTelemetry.decode(dp1.payload); if (d3 === null) { unreachable(); return; }
    if (d1.trackingOpCode != b1.trackingOpCode || d3.vslamStateCode != b3.vslamStateCode) unreachable();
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
