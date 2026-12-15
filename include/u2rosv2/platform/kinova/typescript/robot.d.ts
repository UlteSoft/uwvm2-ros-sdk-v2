/** Complete TypeScript declarations for uwrosv2/platform/kinova/robot. */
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
    PROFILE_JACO_1_0_0_1_0_0: number;
    PROFILE_JACO_1_0_1_1_0_1: number;
    PROFILE_JACO_INDIGO_0_0_1: number;
    PROFILE_JACO_JACO_0_0_1_0_0_1: number;
    PROFILE_JACO_KINETIC_0_0_1: number;
    PROFILE_JACO_MELODIC_0_0_1: number;
    PROFILE_JACO_NOETIC_0_0_1: number;
    PROFILE_JACO_V1_1_0_1_1_0: number;
    PROFILE_JACO_V1_1_1_1_1_1: number;
    PROFILE_JACO_V1_2_1_1_2_1: number;
    PROFILE_KORTEX_2_0_0: number;
    PROFILE_KORTEX_2_1_0: number;
    PROFILE_KORTEX_2_2_0: number;
    PROFILE_KORTEX_2_3_0: number;
    PROFILE_KORTEX_2_5_0: number;
    PROFILE_KORTEX_2_6_0: number;
    PROFILE_KORTEX_2_7_0: number;
    PROFILE_KORTEX_2_8_0: number;
    PROFILE_KORTEX_3_2_0: number;
    PROFILE_KORTEX_3_3_0: number;
    PROFILE_KORTEX_3_4_0: number;
    PROFILE_LINK6_HUMBLE_1_0_0: number;
    PROFILE_LINK6_JAZZY_1_0_0: number;
    PROFILE_MOVO_KINETIC_1_0_0: number;
    PROFILE_MOVO_MASTER_1_0_0: number;
    PROFILE_MOVO_V1_0_0_1_0_0: number;
    PROFILE_MOVO_V1_1_0_1_1_0: number;
    PROFILE_ROS1_1_1_4_1_1_4: number;
    PROFILE_ROS1_KINETIC_2_2_2: number;
    PROFILE_ROS1_MELODIC_2_2_2: number;
    PROFILE_ROS1_NOETIC_2_2_2: number;
    PROFILE_ROS1_V1_1_6_1_1_6: number;
    PROFILE_ROS1_V2_0_0_2_0_0: number;
    PROFILE_ROS1_V2_1_0_2_1_0: number;
    PROFILE_ROS1_V2_1_1_2_1_1: number;
    PROFILE_ROS1_V2_2_0_2_2_0: number;
    PROFILE_ROS1_V2_2_1_2_2_1: number;
    PROFILE_ROS1_V2_2_2_2_2_2: number;
    PROFILE_ROS1_V2_3_0_2_3_0: number;
    PROFILE_ROS1_V2_5_2_2_5_2: number;
    PROFILE_ROS2_0_1_0_0_1_0: number;
    PROFILE_ROS2_0_2_0_0_2_0: number;
    PROFILE_ROS2_0_2_1_0_2_1: number;
    PROFILE_ROS2_0_2_2_0_2_2: number;
    PROFILE_ROS2_0_2_3_0_2_3: number;
    PROFILE_ROS2_0_2_4_0_2_4: number;
    PROFILE_ROS2_0_2_5_0_2_5: number;
    PROFILE_ROS2_0_2_6_0_2_6: number;
    PROFILE_ROS2_04_24_2023_FREEZE_0_1_0: number;
    PROFILE_ROS2_HUMBLE_0_2_3: number;
    PROFILE_ROS2_JAZZY_0_2_6: number;
    PROFILE_ROS2_MAIN_0_2_5: number;
    PROFILE_VISION1_1_1_4_1_1_4: number;
    PROFILE_VISION1_MASTER_1_0_0: number;
    PROFILE_VISION2_ROS2_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL: number;
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: number;
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE: number;
    WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE: number;
    WIRE_TYPE_STD_MSGS_MSG_HEADER: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: number;
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: number;
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT: number;
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: number;
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: number;
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL: number;
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK: number;
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: number;
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: number;
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: number;
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: number;
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: number;
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: number;
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: number;
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: number;
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: number;
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: number;
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: number;
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: number;
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: number;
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
    feedback_id_identifier: number;
    jitter_comm: number;
    voltage: number;
    temperature_motor: number;
    constructor(init?: { feedback_id_identifier?: number; jitter_comm?: number; voltage?: number; temperature_motor?: number });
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
    KORTEX_SERVO_SINGLE_LEVEL: number;
    KORTEX_SERVO_LOW_LEVEL: number;
    KORTEX_ARM_READY: number;
    KORTEX_FAULT_CLEAR: number;
    KORTEX_CTRL_POSITION: number;
    KORTEX_CTRL_TORQUE: number;
    KORTEX_GRIPPER_POSITION: number;
    KORTEX_TOOL_TWIST: number;
}>;
export class KortexServoingModeCmd {
    servoingModeCode: number;
    ctrlModeCode: number;
    clearFaultsBit: number;
    brakeEngageBit: number;
    sessionId: number;
    constructor(init?: { servoingModeCode?: number; ctrlModeCode?: number; clearFaultsBit?: number; brakeEngageBit?: number; sessionId?: number });
    static sample(): KortexServoingModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KortexServoingModeCmd | null;
}
export class KortexCyclicActuatorCmd {
    actuatorIdx: number;
    cmdFlags: number;
    positionMdeg: number;
    velocityMdegS: number;
    torqueMnm: number;
    constructor(init?: { actuatorIdx?: number; cmdFlags?: number; positionMdeg?: number; velocityMdegS?: number; torqueMnm?: number });
    static sample(): KortexCyclicActuatorCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KortexCyclicActuatorCmd | null;
}
export class KortexGripperFingerCmd {
    gripperModeCode: number;
    fingerId: number;
    positionPermille: number;
    speedPermille: number;
    forcePermille: number;
    constructor(init?: { gripperModeCode?: number; fingerId?: number; positionPermille?: number; speedPermille?: number; forcePermille?: number });
    static sample(): KortexGripperFingerCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KortexGripperFingerCmd | null;
}
export class KortexCyclicTelemetry {
    armStateCode: number;
    busVoltageMv: number;
    actuatorPosMdeg: number;
    motorCurrentMa: number;
    faultBankA: number;
    constructor(init?: { armStateCode?: number; busVoltageMv?: number; actuatorPosMdeg?: number; motorCurrentMa?: number; faultBankA?: number });
    static sample(): KortexCyclicTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): KortexCyclicTelemetry | null;
}
export class KortexBaseConfigClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configureServoingAndFaults(cmd: KortexServoingModeCmd, dst: Uint8Array): IoResult;
}
export class KortexBaseCyclicClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    refreshCyclicActuatorCmd(cmd: KortexCyclicActuatorCmd, dst: Uint8Array): IoResult;
}
export class KortexGripperClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendGripperCommand(cmd: KortexGripperFingerCmd, dst: Uint8Array): IoResult;
}
export class KortexFeedbackTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeActuatorCyclicFeedback(cmd: KortexCyclicTelemetry, dst: Uint8Array): IoResult;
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
