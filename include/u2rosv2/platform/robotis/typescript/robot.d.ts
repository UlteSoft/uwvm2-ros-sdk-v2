/** Complete TypeScript declarations for uwrosv2/platform/robotis/robot. */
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
    PROFILE_TURTLEBOT3_ROS2_2_2_6: number;
    PROFILE_TURTLEBOT3_1_2_6: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE: number;
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE: number;
    CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0: number;
    CONST_DYNAMIXEL_SDK_COMM_SUCCESS: number;
    CONST_DYNAMIXEL_SDK_COMM_TX_FAIL: number;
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
    bumper: number;
    left_encoder: number;
    right_encoder: number;
    battery: number;
    constructor(init?: { bumper?: number; left_encoder?: number; right_encoder?: number; battery?: number });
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
    DXL_TORQUE_DISABLE: number;
    DXL_TORQUE_ENABLE: number;
    DXL_MODE_CURRENT: number;
    DXL_MODE_VELOCITY: number;
    DXL_MODE_POSITION: number;
    DXL_MODE_EXT_POSITION: number;
    TB3_BUMPER_NONE: number;
    DXL_COMM_SUCCESS: number;
}>;
export class DynamixelOperatingModeCmd {
    dxlMotorId: number;
    operatingMode: number;
    torqueEnableBit: number;
    protocolVer: number;
    baudrateCode: number;
    constructor(init?: { dxlMotorId?: number; operatingMode?: number; torqueEnableBit?: number; protocolVer?: number; baudrateCode?: number });
    static sample(): DynamixelOperatingModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DynamixelOperatingModeCmd | null;
}
export class DynamixelSyncGoalCmd {
    servoCount: number;
    targetMotorId: number;
    goalTickPos: number;
    profileVelTicks: number;
    goalCurrentMa: number;
    constructor(init?: { servoCount?: number; targetMotorId?: number; goalTickPos?: number; profileVelTicks?: number; goalCurrentMa?: number });
    static sample(): DynamixelSyncGoalCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DynamixelSyncGoalCmd | null;
}
export class DynamixelRegisterIoCmd {
    regAddr: number;
    regWidthBytes: number;
    regVal: number;
    tb3SoundId: number;
    ledStatusBit: number;
    constructor(init?: { regAddr?: number; regWidthBytes?: number; regVal?: number; tb3SoundId?: number; ledStatusBit?: number });
    static sample(): DynamixelRegisterIoCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DynamixelRegisterIoCmd | null;
}
export class DynamixelBusTelemetry {
    bumperStateMask: number;
    battVoltageMv: number;
    leftEncTicks: number;
    rightEncTicks: number;
    hwErrStatus: number;
    constructor(init?: { bumperStateMask?: number; battVoltageMv?: number; leftEncTicks?: number; rightEncTicks?: number; hwErrStatus?: number });
    static sample(): DynamixelBusTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DynamixelBusTelemetry | null;
}
export class DynamixelTorqueModeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setOperatingModeAndTorque(cmd: DynamixelOperatingModeCmd, dst: Uint8Array): IoResult;
}
export class DynamixelSyncWriteClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    groupSyncWriteGoalPositions(cmd: DynamixelSyncGoalCmd, dst: Uint8Array): IoResult;
}
export class DynamixelControlTableClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    writeControlTableRegister(cmd: DynamixelRegisterIoCmd, dst: Uint8Array): IoResult;
}
export class DynamixelBusTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeTurtleBot3SensorState(cmd: DynamixelBusTelemetry, dst: Uint8Array): IoResult;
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
