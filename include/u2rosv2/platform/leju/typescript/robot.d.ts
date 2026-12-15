/** Complete TypeScript declarations for uwrosv2/platform/leju/robot. */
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
    PROFILE_KUAVO_ROS2_1_0_0: number;
    PROFILE_KUAVO_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_KUAVO_MSGS_BATTERYINFO: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP: number;
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO: number;
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN: number;
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING: number;
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING: number;
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT: number;
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT: number;
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT: number;
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE: number;
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK: number;
    CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ: number;
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL: number;
    CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK: number;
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
    voltage: number;
    current: number;
    percentage: number;
    temperatures: number;
    constructor(init?: { voltage?: number; current?: number; percentage?: number; temperatures?: number });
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
    KUAVO_PHASE_PASSIVE: number;
    KUAVO_PHASE_STAND: number;
    KUAVO_PHASE_TROT_WALK: number;
    KUAVO_PHASE_ARM_TRAJ: number;
    KUAVO_ARM_MODE_AUTO: number;
    KUAVO_HAND_SIDE_LEFT: number;
    KUAVO_HAND_SIDE_RIGHT: number;
    KUAVO_BMS_NORMAL: number;
}>;
export class KuavoPhaseModeCmd {
    gaitPhaseCode: number;
    armCtrlMode: number;
    chassisEnableBit: number;
    calibZeroBit: number;
    watchdogMs: number;
    constructor(init?: { gaitPhaseCode?: number; armCtrlMode?: number; chassisEnableBit?: number; calibZeroBit?: number; watchdogMs?: number });
    static sample(): KuavoPhaseModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KuavoPhaseModeCmd | null;
}
export class KuavoWholeBodyJointCmd {
    jointSlotIdx: number;
    qDesMrad: number;
    dqDesMradS: number;
    cmdVxMmS: number;
    cmdWzMradS: number;
    constructor(init?: { jointSlotIdx?: number; qDesMrad?: number; dqDesMradS?: number; cmdVxMmS?: number; cmdWzMradS?: number });
    static sample(): KuavoWholeBodyJointCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KuavoWholeBodyJointCmd | null;
}
export class KuavoDexHandHeadCmd {
    handSideCode: number;
    fingerMask: number;
    graspPermille: number;
    headYawMrad: number;
    headPitchMrad: number;
    constructor(init?: { handSideCode?: number; fingerMask?: number; graspPermille?: number; headYawMrad?: number; headPitchMrad?: number });
    static sample(): KuavoDexHandHeadCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KuavoDexHandHeadCmd | null;
}
export class KuavoHumanoidTelemetry {
    gaitPhaseCode: number;
    packVoltageMv: number;
    battSocPct: number;
    jointQMrad: number;
    tempMaxMc: number;
    constructor(init?: { gaitPhaseCode?: number; packVoltageMv?: number; battSocPct?: number; jointQMrad?: number; tempMaxMc?: number });
    static sample(): KuavoHumanoidTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KuavoHumanoidTelemetry | null;
}
export class KuavoPhaseLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    changeGaitPhaseAndArmMode(cmd: KuavoPhaseModeCmd, dst: Uint8Array): IoResult;
}
export class KuavoWholeBodyMotionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishWholeBodyCmd(cmd: KuavoWholeBodyJointCmd, dst: Uint8Array): IoResult;
}
export class KuavoDexHandHeadClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    controlDexHandAndHead(cmd: KuavoDexHandHeadCmd, dst: Uint8Array): IoResult;
}
export class KuavoHumanoidTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    readBatteryAndSensors(cmd: KuavoHumanoidTelemetry, dst: Uint8Array): IoResult;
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
