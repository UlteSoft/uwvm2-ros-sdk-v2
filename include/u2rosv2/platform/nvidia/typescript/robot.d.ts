/** Complete TypeScript declarations for uwrosv2/platform/nvidia/robot. */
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
    PROFILE_ISAAC_NOVA_3_1_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN: number;
    CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS: number;
    CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT: number;
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER: number;
    CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS: number;
    CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP: number;
    CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF: number;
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
    left_ticks: number;
    right_ticks: number;
    encoder_timestamp: bigint;
    constructor(init?: { left_ticks?: number; right_ticks?: number; encoder_timestamp?: bigint });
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
    NOVA_STATE_UNCONFIGURED: number;
    NOVA_STATE_ACTIVE: number;
    NOVA_NAV_TELEOP: number;
    NOVA_NAV_AUTONOMOUS: number;
    NOVA_HAWK_SYNC_ON: number;
    NOVA_LIDAR_XT32: number;
    NOVA_CORRELATE_OK: number;
    NOVA_FAULT_NONE: number;
}>;
export class NovaLifecycleModeCmd {
    lifecycleReqCode: number;
    navModeCode: number;
    rmpDriveEnable: number;
    sensorRigMask: number;
    watchdogMs: number;
    constructor(init?: { lifecycleReqCode?: number; navModeCode?: number; rmpDriveEnable?: number; sensorRigMask?: number; watchdogMs?: number });
    static sample(): NovaLifecycleModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NovaLifecycleModeCmd | null;
}
export class NovaChassisNavCmd {
    cmdPriorityCode: number;
    vxMmS: number;
    vyMmS: number;
    wzMradS: number;
    wheelLimitRpm: number;
    constructor(init?: { cmdPriorityCode?: number; vxMmS?: number; vyMmS?: number; wzMradS?: number; wheelLimitRpm?: number });
    static sample(): NovaChassisNavCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NovaChassisNavCmd | null;
}
export class NovaSensorSyncCmd {
    syncEnableBit: number;
    hawkFpsHz: number;
    lidarHz: number;
    ptpOffsetUs: number;
    exposureUs: number;
    constructor(init?: { syncEnableBit?: number; hawkFpsHz?: number; lidarHz?: number; ptpOffsetUs?: number; exposureUs?: number });
    static sample(): NovaSensorSyncCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NovaSensorSyncCmd | null;
}
export class NovaHealthTelemetry {
    platformStateCode: number;
    leftTicksDelta: number;
    rightTicksDelta: number;
    correlateErrUs: number;
    orinTempMc: number;
    constructor(init?: { platformStateCode?: number; leftTicksDelta?: number; rightTicksDelta?: number; correlateErrUs?: number; orinTempMc?: number });
    static sample(): NovaHealthTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NovaHealthTelemetry | null;
}
export class NovaSystemLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    activateNovaManager(cmd: NovaLifecycleModeCmd, dst: Uint8Array): IoResult;
}
export class NovaOdometryNavClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendCarterTwistCommand(cmd: NovaChassisNavCmd, dst: Uint8Array): IoResult;
}
export class NovaHawkSensorSyncClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configureHawkPtpSync(cmd: NovaSensorSyncCmd, dst: Uint8Array): IoResult;
}
export class NovaHealthTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeEncoderTicks(cmd: NovaHealthTelemetry, dst: Uint8Array): IoResult;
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
