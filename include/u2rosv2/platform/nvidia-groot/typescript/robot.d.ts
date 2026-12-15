/** Complete TypeScript declarations for uwrosv2/platform/nvidia-groot/robot. */
export const EXTENSION_MODULE: string;
export const DEFAULT_VERSION: number;
export const DEFAULT_PROFILE_ID: number;
export const HAS_PROFILE: boolean;
export const HAS_RT: boolean;
export const BIG_ENDIAN_CDR_FLAG: bigint;
export const RMW_BUFFER_FLAG: bigint;
export const PROFILE_COUNT: number;
export const WIRE_TYPE_COUNT: number;
export const OFFICIAL_RECORD_COUNT: number;
export const OFFICIAL_CONSTANT_COUNT: number;
export const ROUTE_COUNT: number;
export const ROUTE_SAMPLE_COUNT: number;
export const FEEDBACK_ROUTE_COUNT: number;
export const COMMAND_ROUTE_COUNT: number;
export const RT_OP_COUNT: number;
export const NATIVE_METHOD_COUNT: number;
export const Profiles: Readonly<{
    PROFILE_GROOT_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_DROID_OBSERVATION_STATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_GR00T_EMBODIMENTTAG_GR1: number;
    CONST_GR00T_EMBODIMENTTAG_OXE_DROID: number;
    CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT: number;
    CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON: number;
    CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST: number;
    CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES: number;
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE: number;
    CONST_GR00T_ACTIONCHUNK_MAX_DOF: number;
    CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID: number;
    CONST_GR00T_EMBODIMENTTAG_UNITREE_G1: number;
    CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS: number;
    CONST_GR00T_POLICYMETADATA_INFERENCE_HZ: number;
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE: number;
}>;
export const OFFICIAL_RECORDS: readonly string[];
export const ROUTES: readonly string[];
export const FEEDBACK_ROUTES: readonly string[];
export const COMMAND_ROUTES: readonly string[];
export const RT_OPERATIONS: Readonly<Record<number, string>>;
export function hasOfficialRecord(name: string): boolean;
export function hasRoute(endpoint: string): boolean;
export function routeRole(endpoint: string): string | null;
export function agpPageCount(totalLen: bigint | number, pageCap: number): bigint;
export function rtOpName(typeId: number): string | null;
export interface AgpPageData { flags: number; totalLen: bigint; pageOffset: number; pageLen: number; payload: Uint8Array; }
export class AgpPage {
    static encode(flags: number, totalLen: bigint | number, pageOffset: number, payload: Uint8Array, out: Uint8Array): number;
    static decode(frame: Uint8Array): AgpPageData | null;
}
export const SAMPLE_FRAME: Uint8Array;
export interface IoResult { status: number; written: number; }
export interface FeedbackEnvelope { sequence: bigint; payload: Uint8Array; }
export class ObservationRecord {
    eef_9d: number;
    gripper_position: number;
    joint_position: number;
    constructor(init?: { eef_9d?: number; gripper_position?: number; joint_position?: number });
    static sample(): ObservationRecord;
    static decode(data: Uint8Array): ObservationRecord | null;
    encode(out: Uint8Array): number;
}
export class DriverEnvelope {
    static encodeCommand(sequence: bigint | number, payload: Uint8Array, out: Uint8Array): number;
    static decodeFeedback(frame: Uint8Array): FeedbackEnvelope | null;
}
export function callRawAt(opName: string, key: bigint, memory: number, input: bigint, size: bigint, output: bigint, capacity: bigint, written: bigint): number;
export class RobotClient {
    memoryIndex: number;
    capability: bigint;
    constructor(memoryIndex?: number, capability?: bigint | number);
    version(): number;
    profile(): number;
    encodeWire(typeId: number, bigEndian: boolean, src: Uint8Array, dst: Uint8Array): IoResult;
    decodeWire(typeId: number, rmwBuffer: boolean, src: Uint8Array, dst: Uint8Array): IoResult;
    feedbackSubmit(req: Uint8Array, dst: Uint8Array): IoResult;
    feedbackTake(req: Uint8Array, dst: Uint8Array): IoResult;
    commandSubmit(req: Uint8Array, dst: Uint8Array): IoResult;
    commandResult(req: Uint8Array, dst: Uint8Array): IoResult;
    decodeObservation(data: Uint8Array): ObservationRecord | null;
    encodeObservation(rec: ObservationRecord, out: Uint8Array): number;
    submitCommandSeq(seq: bigint | number, payload: Uint8Array, dst: Uint8Array): IoResult;
    submitFeedbackSeq(seq: bigint | number, payload: Uint8Array, dst: Uint8Array): IoResult;
    encodeObservationWire(rec: ObservationRecord, typeId: number, bigEndian: boolean, dst: Uint8Array): IoResult;
}

export const DOMAIN_DOF: number;
export const DOMAIN_CONTROL_HZ: number;
export const DomainEnums: Readonly<{
    GROOT_POLICY_IDLE: number;
    GROOT_POLICY_WARMUP: number;
    GROOT_POLICY_INFER: number;
    GROOT_EMBODIMENT_GR1: number;
    GROOT_EMBODIMENT_FRANKA: number;
    GROOT_DIFFUSION_STEPS_4: number;
    GROOT_CHUNK_READY: number;
    GROOT_SAFETY_CLAMP_ON: number;
}>;
export class GrootPolicyConfigCmd {
    policyModeCode: number;
    embodimentId: number;
    denoisingSteps: number;
    actionHorizon: number;
    safetyClampBit: number;
    constructor(init?: { policyModeCode?: number; embodimentId?: number; denoisingSteps?: number; actionHorizon?: number; safetyClampBit?: number });
    static sample(): GrootPolicyConfigCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): GrootPolicyConfigCmd | null;
}
export class GrootActionChunkCmd {
    horizonStepIdx: number;
    dofChannelIdx: number;
    deltaQMrad: number;
    eefVelMmS: number;
    confidencePermille: number;
    constructor(init?: { horizonStepIdx?: number; dofChannelIdx?: number; deltaQMrad?: number; eefVelMmS?: number; confidencePermille?: number });
    static sample(): GrootActionChunkCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): GrootActionChunkCmd | null;
}
export class GrootObservationTokenCmd {
    cameraRigMask: number;
    imgWidthPx: number;
    imgHeightPx: number;
    proprioDim: number;
    promptHashId: number;
    constructor(init?: { cameraRigMask?: number; imgWidthPx?: number; imgHeightPx?: number; proprioDim?: number; promptHashId?: number });
    static sample(): GrootObservationTokenCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): GrootObservationTokenCmd | null;
}
export class GrootInferenceTelemetry {
    policyStateCode: number;
    inferLatencyUs: number;
    activeHorizonLen: number;
    proprioQMrad: number;
    clampTriggeredBit: number;
    constructor(init?: { policyStateCode?: number; inferLatencyUs?: number; activeHorizonLen?: number; proprioQMrad?: number; clampTriggeredBit?: number });
    static sample(): GrootInferenceTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): GrootInferenceTelemetry | null;
}
export class GrootPolicyLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    loadAndWarmupPolicy(cmd: GrootPolicyConfigCmd, dst: Uint8Array): IoResult;
}
export class GrootActionChunkClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    validateAndDispatchActionChunk(cmd: GrootActionChunkCmd, dst: Uint8Array): IoResult;
}
export class GrootObservationTokenClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    encodeMultiModalObservation(cmd: GrootObservationTokenCmd, dst: Uint8Array): IoResult;
}
export class GrootInferenceTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    monitorPolicyLatency(cmd: GrootInferenceTelemetry, dst: Uint8Array): IoResult;
}
export const MUJOCO_SUBMIT_BYTES: number;
export const MUJOCO_RESULT_BYTES: number;
export const MUJOCO_STATUS_OUT_OF_RANGE: bigint;
export const MUJOCO_NQ: number;
export const MUJOCO_NV: number;
export const MUJOCO_NU: number;
export const MUJOCO_DIRECT_STEPS: number;
export function hasNativeMethod(name: string): boolean;
export function hasNativeGroup(name: string): boolean;
export function mujocoAdmitTargetMrad(angleMrad: number): boolean;
export function mujocoComputePdMilli(targetMrad: number, qposMrad: number, qvelMradS: number): number | null;
export function mujocoEncodeDriverSubmit(seq: bigint | number, deadlineNs: bigint | number, angleMrad: number, out: Uint8Array): number;
export interface MujocoDriverResult { remoteStatus: bigint; bodyLen: bigint; echoedSeq: bigint; }
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null;
