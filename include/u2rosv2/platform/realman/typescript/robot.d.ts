/** Complete TypeScript declarations for uwrosv2/platform/realman/robot. */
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
    PROFILE_RM_ROS2_2_2_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65: number;
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75: number;
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT: number;
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE: number;
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN: number;
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP: number;
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2: number;
    CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT: number;
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT: number;
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED: number;
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5: number;
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10: number;
    CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP: number;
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
    joint_error: number;
    dof: number;
    constructor(init?: { joint_error?: number; dof?: number });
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
    REALMAN_ARM_DISABLED: number;
    REALMAN_ARM_ENABLED: number;
    REALMAN_MOVE_JOINT: number;
    REALMAN_MOVE_CANFD: number;
    REALMAN_GRIPPER_RELEASE: number;
    REALMAN_GRIPPER_PICK: number;
    REALMAN_COLLISION_STAGE_2: number;
    REALMAN_ERR_NONE: number;
}>;
export class RealmanArmEnableCmd {
    armEnableBit: number;
    clearErrBit: number;
    collisionStage: number;
    workFrameIdx: number;
    toolFrameIdx: number;
    constructor(init?: { armEnableBit?: number; clearErrBit?: number; collisionStage?: number; workFrameIdx?: number; toolFrameIdx?: number });
    static sample(): RealmanArmEnableCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RealmanArmEnableCmd | null;
}
export class RealmanMoveJServoCmd {
    cmdKindCode: number;
    jointIdx: number;
    angleMdeg: number;
    speedPct: number;
    followFlagBit: number;
    constructor(init?: { cmdKindCode?: number; jointIdx?: number; angleMdeg?: number; speedPct?: number; followFlagBit?: number });
    static sample(): RealmanMoveJServoCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RealmanMoveJServoCmd | null;
}
export class RealmanForceGripperCmd {
    effectorOpCode: number;
    gripperSpeedU16: number;
    gripperForceU16: number;
    forceZeroBit: number;
    handPostureIdx: number;
    constructor(init?: { effectorOpCode?: number; gripperSpeedU16?: number; gripperForceU16?: number; forceZeroBit?: number; handPostureIdx?: number });
    static sample(): RealmanForceGripperCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RealmanForceGripperCmd | null;
}
export class RealmanArmTelemetry {
    armErrCode: number;
    jointErrMask: number;
    measAngleMdeg: number;
    jointCurrentMa: number;
    forceFzMn: number;
    constructor(init?: { armErrCode?: number; jointErrMask?: number; measAngleMdeg?: number; jointCurrentMa?: number; forceFzMn?: number });
    static sample(): RealmanArmTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RealmanArmTelemetry | null;
}
export class RealmanArmStateClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setArmPowerAndCollision(cmd: RealmanArmEnableCmd, dst: Uint8Array): IoResult;
}
export class RealmanCanfdMoveClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendMovejCanfd(cmd: RealmanMoveJServoCmd, dst: Uint8Array): IoResult;
}
export class RealmanForceGripperClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    pickGripperAndZeroForce(cmd: RealmanForceGripperCmd, dst: Uint8Array): IoResult;
}
export class RealmanRealtimeTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeJointErrorAndState(cmd: RealmanArmTelemetry, dst: Uint8Array): IoResult;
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
