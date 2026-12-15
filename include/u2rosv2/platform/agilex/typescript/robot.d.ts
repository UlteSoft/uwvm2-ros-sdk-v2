/** Complete TypeScript declarations for uwrosv2/platform/agilex/robot. */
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
    PROFILE_BUNKER_ROS2_0_1_0: number;
    PROFILE_BUNKER_ROS_0_3_3: number;
    PROFILE_HUNTER_ROS2_0_0_0: number;
    PROFILE_HUNTER_ROS_0_0_0: number;
    PROFILE_LIMO_ROS2_0_0_1: number;
    PROFILE_LIMO_ROS_0_0_0: number;
    PROFILE_RANGER_ROS2_0_0_1: number;
    PROFILE_RANGER_ROS_0_1_0: number;
    PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3: number;
    PROFILE_SCOUT_ROS2_0_1_0: number;
    PROFILE_SCOUT_ROS_0_3_3: number;
    PROFILE_TITAN_ROS_0_1_0: number;
    PROFILE_TRACER_ROS2_0_1_0: number;
    PROFILE_TRACER_ROS_0_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS: number;
    WIRE_TYPE_STD_MSGS_MSG_HEADER: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: number;
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE: number;
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE: number;
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH: number;
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF: number;
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON: number;
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC: number;
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN: number;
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
    soc: number;
    battery_voltage: number;
    battery_current: number;
    alarm_status_1: number;
    constructor(init?: { soc?: number; battery_voltage?: number; battery_current?: number; alarm_status_1?: number });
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
    AGILEX_CTRL_IDLE: number;
    AGILEX_CTRL_CAN: number;
    AGILEX_CTRL_RC: number;
    AGILEX_LIGHT_CONST_ON: number;
    AGILEX_LIGHT_BREATH: number;
    AGILEX_PARK_OFF: number;
    AGILEX_PARK_ON: number;
    AGILEX_GRIPPER_ENABLE: number;
}>;
export class AgilexChassisModeCmd {
    ctrlModeCode: number;
    parkBrakeFlag: number;
    canBusIdx: number;
    baseStateReq: number;
    watchdogMs: number;
    constructor(init?: { ctrlModeCode?: number; parkBrakeFlag?: number; canBusIdx?: number; baseStateReq?: number; watchdogMs?: number });
    static sample(): AgilexChassisModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): AgilexChassisModeCmd | null;
}
export class AgilexTwistArmCmd {
    driveModeCode: number;
    armJointIdx: number;
    linearXMmS: number;
    angularZMradS: number;
    jointPosMrad: number;
    constructor(init?: { driveModeCode?: number; armJointIdx?: number; linearXMmS?: number; angularZMradS?: number; jointPosMrad?: number });
    static sample(): AgilexTwistArmCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): AgilexTwistArmCmd | null;
}
export class AgilexPiperGripperCmd {
    gripperEnableFlag: number;
    strokeUm: number;
    effortMn: number;
    lightModeCode: number;
    lightPct: number;
    constructor(init?: { gripperEnableFlag?: number; strokeUm?: number; effortMn?: number; lightModeCode?: number; lightPct?: number });
    static sample(): AgilexPiperGripperCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): AgilexPiperGripperCmd | null;
}
export class AgilexPlatformTelemetry {
    ctrlModeCode: number;
    bmsVoltageMv: number;
    bmsCurrentMa: number;
    measVelMmS: number;
    faultCodeWord: number;
    constructor(init?: { ctrlModeCode?: number; bmsVoltageMv?: number; bmsCurrentMa?: number; measVelMmS?: number; faultCodeWord?: number });
    static sample(): AgilexPlatformTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): AgilexPlatformTelemetry | null;
}
export class AgilexChassisModeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    enableCanControlMode(cmd: AgilexChassisModeCmd, dst: Uint8Array): IoResult;
}
export class AgilexMobilityArmClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendMotionTwistOrJoint(cmd: AgilexTwistArmCmd, dst: Uint8Array): IoResult;
}
export class AgilexPiperGripperClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setGripperAndLights(cmd: AgilexPiperGripperCmd, dst: Uint8Array): IoResult;
}
export class AgilexPlatformTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeBmsAndMotion(cmd: AgilexPlatformTelemetry, dst: Uint8Array): IoResult;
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
