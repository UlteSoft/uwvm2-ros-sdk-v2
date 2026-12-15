/** Complete TypeScript declarations for uwrosv2/platform/ufactory/robot. */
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
    PROFILE_XARM_ROS2_2_0_0: number;
    PROFILE_XARM_ROS_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_XARM_MSGS_IOSTATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP: number;
    CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR: number;
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG: number;
    CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT: number;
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
    digital_1: number;
    digital_2: number;
    analog_1: number;
    analog_2: number;
    constructor(init?: { digital_1?: number; digital_2?: number; analog_1?: number; analog_2?: number });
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
    XARM_MODE_POS_TRAJ: number;
    XARM_MODE_SERVO_J: number;
    XARM_MODE_JOINT_TEACH: number;
    XARM_MODE_CART_VEL: number;
    XARM_STATE_SPORT: number;
    XARM_STATE_READY: number;
    XARM_STATE_STOP: number;
    XARM_ERR_NONE: number;
}>;
export class XArmAxisStateModeCmd {
    motionEnableBit: number;
    ctrlModeCode: number;
    robotStateReq: number;
    cleanErrorBit: number;
    axisDofCnt: number;
    constructor(init?: { motionEnableBit?: number; ctrlModeCode?: number; robotStateReq?: number; cleanErrorBit?: number; axisDofCnt?: number });
    static sample(): XArmAxisStateModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): XArmAxisStateModeCmd | null;
}
export class XArmServoJointCmd {
    servoStreamBit: number;
    axisIndex: number;
    angleMdeg: number;
    speedMdegS: number;
    accMdegS2: number;
    constructor(init?: { servoStreamBit?: number; axisIndex?: number; angleMdeg?: number; speedMdegS?: number; accMdegS2?: number });
    static sample(): XArmServoJointCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): XArmServoJointCmd | null;
}
export class XArmGripperIoCmd {
    gripperEnableBit: number;
    gripperPosTicks: number;
    gripperSpeedTicks: number;
    tgpioDoMask: number;
    cgpioDoMask: number;
    constructor(init?: { gripperEnableBit?: number; gripperPosTicks?: number; gripperSpeedTicks?: number; tgpioDoMask?: number; cgpioDoMask?: number });
    static sample(): XArmGripperIoCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): XArmGripperIoCmd | null;
}
export class XArmRealtimeTelemetry {
    errCode: number;
    warnCode: number;
    digitalIoWord: number;
    measQMdeg: number;
    collisionSens: number;
    constructor(init?: { errCode?: number; warnCode?: number; digitalIoWord?: number; measQMdeg?: number; collisionSens?: number });
    static sample(): XArmRealtimeTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): XArmRealtimeTelemetry | null;
}
export class XArmMotionStateClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    enableAndConfigureMode(cmd: XArmAxisStateModeCmd, dst: Uint8Array): IoResult;
}
export class XArmServoMotionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendServoJointSetpoint(cmd: XArmServoJointCmd, dst: Uint8Array): IoResult;
}
export class XArmGripperCioClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    controlGripperAndGpio(cmd: XArmGripperIoCmd, dst: Uint8Array): IoResult;
}
export class XArmRealtimeTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeIoAndErrorState(cmd: XArmRealtimeTelemetry, dst: Uint8Array): IoResult;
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
