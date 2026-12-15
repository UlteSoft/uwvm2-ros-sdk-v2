/** Complete TypeScript declarations for uwrosv2/platform/trossen/robot. */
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
    PROFILE_INTERBOTIX_ROS2_2_0_0: number;
    PROFILE_INTERBOTIX_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE: number;
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C: number;
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT: number;
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS: number;
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C: number;
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM: number;
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM: number;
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
    temps: number;
    constructor(init?: { temps?: number });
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
    INTERBOTIX_OP_POSITION: number;
    INTERBOTIX_OP_EXT_POSITION: number;
    INTERBOTIX_OP_VELOCITY: number;
    INTERBOTIX_OP_PWM: number;
    INTERBOTIX_TORQUE_ON: number;
    INTERBOTIX_TORQUE_OFF: number;
    INTERBOTIX_GRIPPER_RELEASE: number;
    INTERBOTIX_GRIPPER_GRASP: number;
}>;
export class InterbotixOperatingModeCmd {
    cmdTargetType: number;
    operatingMode: number;
    torqueEnableBit: number;
    profileVelMs: number;
    profileAccMs: number;
    constructor(init?: { cmdTargetType?: number; operatingMode?: number; torqueEnableBit?: number; profileVelMs?: number; profileAccMs?: number });
    static sample(): InterbotixOperatingModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): InterbotixOperatingModeCmd | null;
}
export class InterbotixJointGroupCmd {
    groupIdx: number;
    jointIdx: number;
    angleMrad: number;
    movingTimeMs: number;
    accelTimeMs: number;
    constructor(init?: { groupIdx?: number; jointIdx?: number; angleMrad?: number; movingTimeMs?: number; accelTimeMs?: number });
    static sample(): InterbotixJointGroupCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): InterbotixJointGroupCmd | null;
}
export class InterbotixGripperPwmCmd {
    gripperModeCode: number;
    pwmCmdTicks: number;
    delayMs: number;
    pressurePermille: number;
    sleepPoseBit: number;
    constructor(init?: { gripperModeCode?: number; pwmCmdTicks?: number; delayMs?: number; pressurePermille?: number; sleepPoseBit?: number });
    static sample(): InterbotixGripperPwmCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): InterbotixGripperPwmCmd | null;
}
export class InterbotixArmTelemetry {
    jointCount: number;
    waistTempC: number;
    shoulderTempC: number;
    measQMrad: number;
    torqueEnabledBit: number;
    constructor(init?: { jointCount?: number; waistTempC?: number; shoulderTempC?: number; measQMrad?: number; torqueEnabledBit?: number });
    static sample(): InterbotixArmTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): InterbotixArmTelemetry | null;
}
export class InterbotixModeConfigClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setOperatingModeAndTorque(cmd: InterbotixOperatingModeCmd, dst: Uint8Array): IoResult;
}
export class InterbotixJointGroupClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishJointGroupCommand(cmd: InterbotixJointGroupCmd, dst: Uint8Array): IoResult;
}
export class InterbotixGripperPwmClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    actuateGripperPwm(cmd: InterbotixGripperPwmCmd, dst: Uint8Array): IoResult;
}
export class InterbotixArmTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    readJointTempsAndLoads(cmd: InterbotixArmTelemetry, dst: Uint8Array): IoResult;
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
