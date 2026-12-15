/** Complete TypeScript declarations for uwrosv2/platform/ubtech/robot. */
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
    PROFILE_TK_SDK_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND: number;
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK: number;
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH: number;
    CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT: number;
    CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT: number;
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION: number;
    CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON: number;
    CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED: number;
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP: number;
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY: number;
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE: number;
    CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF: number;
    CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE: number;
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
    confidence: number;
    pose_pose_position_z: number;
    constructor(init?: { confidence?: number; pose_pose_position_z?: number });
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
    WALKER_GAIT_STAND: number;
    WALKER_GAIT_WALK: number;
    WALKER_GAIT_CROUCH: number;
    WALKER_LIMB_UPPER: number;
    WALKER_LIMB_LOWER: number;
    WALKER_HAND_LEFT: number;
    WALKER_HAND_RIGHT: number;
    WALKER_SERVO_ENABLED: number;
}>;
export class WalkerGaitModeCmd {
    gaitModeCode: number;
    servoPowerBit: number;
    walkStepHzX10: number;
    stepLengthMm: number;
    watchdogMs: number;
    constructor(init?: { gaitModeCode?: number; servoPowerBit?: number; walkStepHzX10?: number; stepLengthMm?: number; watchdogMs?: number });
    static sample(): WalkerGaitModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WalkerGaitModeCmd | null;
}
export class WalkerLimbJointCmd {
    limbGroupCode: number;
    jointIndex: number;
    posQMrad: number;
    velDqMradS: number;
    stiffnessPermille: number;
    constructor(init?: { limbGroupCode?: number; jointIndex?: number; posQMrad?: number; velDqMradS?: number; stiffnessPermille?: number });
    static sample(): WalkerLimbJointCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WalkerLimbJointCmd | null;
}
export class WalkerHandGraspCmd {
    handSideCode: number;
    candidateScorePermille: number;
    graspWidthUm: number;
    graspForceMn: number;
    objectClassId: number;
    constructor(init?: { handSideCode?: number; candidateScorePermille?: number; graspWidthUm?: number; graspForceMn?: number; objectClassId?: number });
    static sample(): WalkerHandGraspCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WalkerHandGraspCmd | null;
}
export class WalkerHumanoidTelemetry {
    gaitModeCode: number;
    battSocPct: number;
    jointQMrad: number;
    servoTempMc: number;
    graspContactBit: number;
    constructor(init?: { gaitModeCode?: number; battSocPct?: number; jointQMrad?: number; servoTempMc?: number; graspContactBit?: number });
    static sample(): WalkerHumanoidTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WalkerHumanoidTelemetry | null;
}
export class WalkerGaitLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    switchWalkerGaitMode(cmd: WalkerGaitModeCmd, dst: Uint8Array): IoResult;
}
export class WalkerLimbMotionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishLimbJointTarget(cmd: WalkerLimbJointCmd, dst: Uint8Array): IoResult;
}
export class WalkerHandGraspClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    executeGraspCandidate(cmd: WalkerHandGraspCmd, dst: Uint8Array): IoResult;
}
export class WalkerHumanoidTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeWalkerTelemetry(cmd: WalkerHumanoidTelemetry, dst: Uint8Array): IoResult;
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
