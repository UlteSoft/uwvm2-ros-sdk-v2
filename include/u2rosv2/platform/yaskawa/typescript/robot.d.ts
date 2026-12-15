/** Complete TypeScript declarations for uwrosv2/platform/yaskawa/robot. */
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
    PROFILE_MOTOROS2_0_2_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY: number;
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED: number;
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM: number;
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD: number;
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS: number;
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY: number;
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE: number;
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK: number;
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP: number;
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF: number;
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA: number;
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME: number;
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY: number;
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
    number: number;
    sub_code: number;
    datetime_sec: number;
    datetime_nanosec: number;
    constructor(init?: { number?: number; sub_code?: number; datetime_sec?: number; datetime_nanosec?: number });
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
    MOTOROS2_READY_CODE: number;
    MOTOROS2_SERVOS_ON: number;
    MOTOROS2_TRAJ_ACTIVE: number;
    MOTOROS2_TRAJ_ABORT: number;
    MOTOROS2_ERR_NOT_READY: number;
    MOTOROS2_IO_INPUT: number;
    MOTOROS2_IO_OUTPUT: number;
    MOTOROS2_GROUP_R1: number;
}>;
export class MotoRos2TrajModeCmd {
    trajModeOp: number;
    servoEnableBit: number;
    motionGroupIdx: number;
    clearAlarmBit: number;
    watchdogMs: number;
    constructor(init?: { trajModeOp?: number; servoEnableBit?: number; motionGroupIdx?: number; clearAlarmBit?: number; watchdogMs?: number });
    static sample(): MotoRos2TrajModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): MotoRos2TrajModeCmd | null;
}
export class MotoRos2JointTrajPtCmd {
    groupIdx: number;
    jointIdx: number;
    posMrad: number;
    velMradS: number;
    timeFromStartMs: number;
    constructor(init?: { groupIdx?: number; jointIdx?: number; posMrad?: number; velMradS?: number; timeFromStartMs?: number });
    static sample(): MotoRos2JointTrajPtCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): MotoRos2JointTrajPtCmd | null;
}
export class MotoRos2SingleIoCmd {
    ioWriteBit: number;
    ioAddress: number;
    ioByteVal: number;
    groupIoWidth: number;
    registerVal: number;
    constructor(init?: { ioWriteBit?: number; ioAddress?: number; ioByteVal?: number; groupIoWidth?: number; registerVal?: number });
    static sample(): MotoRos2SingleIoCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): MotoRos2SingleIoCmd | null;
}
export class MotoRos2ControllerTelemetry {
    motionReadyBit: number;
    errorCode: number;
    servosOnBit: number;
    measQMrad: number;
    teachPendantMode: number;
    constructor(init?: { motionReadyBit?: number; errorCode?: number; servosOnBit?: number; measQMrad?: number; teachPendantMode?: number });
    static sample(): MotoRos2ControllerTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): MotoRos2ControllerTelemetry | null;
}
export class MotoRos2ServoModeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    startTrajectoryMode(cmd: MotoRos2TrajModeCmd, dst: Uint8Array): IoResult;
}
export class MotoRos2TrajQueueClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendJointTrajectoryPoint(cmd: MotoRos2JointTrajPtCmd, dst: Uint8Array): IoResult;
}
export class MotoRos2IoRegisterClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    writeSingleIoAddress(cmd: MotoRos2SingleIoCmd, dst: Uint8Array): IoResult;
}
export class MotoRos2StatusTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeErrorInfoAndStatus(cmd: MotoRos2ControllerTelemetry, dst: Uint8Array): IoResult;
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
