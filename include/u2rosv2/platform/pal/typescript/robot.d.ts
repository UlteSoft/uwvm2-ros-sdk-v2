/** Complete TypeScript declarations for uwrosv2/platform/pal/robot. */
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
    PROFILE_PAL_MSGS_0_15_0: number;
    PROFILE_PAL_MSGS_ROS2_2_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL: number;
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH: number;
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM: number;
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW: number;
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW: number;
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED: number;
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND: number;
    CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE: number;
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN: number;
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT: number;
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION: number;
    CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE: number;
    CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF: number;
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
    charge_state: number;
    battery_percentage: number;
    constructor(init?: { charge_state?: number; battery_percentage?: number });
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
    PAL_CHARGE_FULL: number;
    PAL_CHARGE_HIGH: number;
    PAL_CHARGE_MEDIUM: number;
    PAL_CHARGE_LOW: number;
    PAL_MOTION_STOPPED: number;
    PAL_MOTION_ACTIVE: number;
    PAL_GRIPPER_OPEN: number;
    PAL_TTS_EN: number;
}>;
export class PalPlayMotionModeCmd {
    motionPresetCode: number;
    skipPlanningBit: number;
    controllerSlotIdx: number;
    activateCtrlBit: number;
    watchdogMs: number;
    constructor(init?: { motionPresetCode?: number; skipPlanningBit?: number; controllerSlotIdx?: number; activateCtrlBit?: number; watchdogMs?: number });
    static sample(): PalPlayMotionModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): PalPlayMotionModeCmd | null;
}
export class PalWholeBodyJointCmd {
    groupIdx: number;
    jointIdx: number;
    torsoLiftMm: number;
    armQMrad: number;
    baseVxMmS: number;
    constructor(init?: { groupIdx?: number; jointIdx?: number; torsoLiftMm?: number; armQMrad?: number; baseVxMmS?: number });
    static sample(): PalWholeBodyJointCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): PalWholeBodyJointCmd | null;
}
export class PalGripperSpeechCmd {
    gripperOpCode: number;
    fingerGapUm: number;
    effortMn: number;
    ttsPhraseId: number;
    headTiltMrad: number;
    constructor(init?: { gripperOpCode?: number; fingerGapUm?: number; effortMn?: number; ttsPhraseId?: number; headTiltMrad?: number });
    static sample(): PalGripperSpeechCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): PalGripperSpeechCmd | null;
}
export class PalControllerTelemetry {
    chargeLevelCode: number;
    battVoltageMv: number;
    torsoMeasMm: number;
    armMeasMrad: number;
    estopActiveBit: number;
    constructor(init?: { chargeLevelCode?: number; battVoltageMv?: number; torsoMeasMm?: number; armMeasMrad?: number; estopActiveBit?: number });
    static sample(): PalControllerTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): PalControllerTelemetry | null;
}
export class PalMotionManagerClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    executePlayMotionPreset(cmd: PalPlayMotionModeCmd, dst: Uint8Array): IoResult;
}
export class PalWholeBodyTrajClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendTorsoAndArmGoal(cmd: PalWholeBodyJointCmd, dst: Uint8Array): IoResult;
}
export class PalGripperTtsClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    commandGripperAndTts(cmd: PalGripperSpeechCmd, dst: Uint8Array): IoResult;
}
export class PalDiagnosticsClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    readBatteryAndDiagnostics(cmd: PalControllerTelemetry, dst: Uint8Array): IoResult;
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
