/** Complete TypeScript declarations for uwrosv2/platform/limx/robot. */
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
    PROFILE_LIMXSDK_ROS2_1_0_0: number;
    PROFILE_LIMXSDK_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO: number;
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND: number;
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK: number;
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING: number;
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK: number;
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN: number;
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR: number;
    CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF: number;
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION: number;
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL: number;
    CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF: number;
    CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF: number;
    CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ: number;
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
    estimate_height: number;
    header_seq: number;
    constructor(init?: { estimate_height?: number; header_seq?: number });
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
    LIMX_MODE_IDLE: number;
    LIMX_MODE_STAND: number;
    LIMX_MODE_WALK: number;
    LIMX_MODE_DAMPING: number;
    LIMX_MOTOR_KP_ACTIVE: number;
    LIMX_PERCEPT_FLAT: number;
    LIMX_PERCEPT_STAIRS: number;
    LIMX_IMU_CALIB_OK: number;
}>;
export class LimxLocomotionModeCmd {
    locoModeCode: number;
    perceptModeCode: number;
    motorEnableBit: number;
    standHeightMm: number;
    watchdogMs: number;
    constructor(init?: { locoModeCode?: number; perceptModeCode?: number; motorEnableBit?: number; standHeightMm?: number; watchdogMs?: number });
    static sample(): LimxLocomotionModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): LimxLocomotionModeCmd | null;
}
export class LimxPointFootMotorCmd {
    legSlotIdx: number;
    motorIdx: number;
    qDesMrad: number;
    dqDesMradS: number;
    tauFfMnm: number;
    constructor(init?: { legSlotIdx?: number; motorIdx?: number; qDesMrad?: number; dqDesMradS?: number; tauFfMnm?: number });
    static sample(): LimxPointFootMotorCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): LimxPointFootMotorCmd | null;
}
export class LimxSensorCalibCmd {
    calibActionCode: number;
    heightGridHz: number;
    imuRateHz: number;
    frameWidthCells: number;
    diagVerboseBit: number;
    constructor(init?: { calibActionCode?: number; heightGridHz?: number; imuRateHz?: number; frameWidthCells?: number; diagVerboseBit?: number });
    static sample(): LimxSensorCalibCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): LimxSensorCalibCmd | null;
}
export class LimxDiagnosticTelemetry {
    locoModeCode: number;
    estHeightMm: number;
    imuPitchMrad: number;
    battVoltageMv: number;
    diagFaultMask: number;
    constructor(init?: { locoModeCode?: number; estHeightMm?: number; imuPitchMrad?: number; battVoltageMv?: number; diagFaultMask?: number });
    static sample(): LimxDiagnosticTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): LimxDiagnosticTelemetry | null;
}
export class LimxStandLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    switchLocomotionMode(cmd: LimxLocomotionModeCmd, dst: Uint8Array): IoResult;
}
export class LimxLowLevelMotorClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishRobotCmd(cmd: LimxPointFootMotorCmd, dst: Uint8Array): IoResult;
}
export class LimxImuCalibrationClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    triggerPerceptionAndCalib(cmd: LimxSensorCalibCmd, dst: Uint8Array): IoResult;
}
export class LimxDiagnosticTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeHeightAndDiag(cmd: LimxDiagnosticTelemetry, dst: Uint8Array): IoResult;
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
