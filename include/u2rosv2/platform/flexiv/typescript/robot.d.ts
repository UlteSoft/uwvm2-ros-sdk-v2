/** Complete TypeScript declarations for uwrosv2/platform/flexiv/robot. */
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
    PROFILE_FOXY_HEAD_0_9_0: number;
    PROFILE_FOXY_0_6_0: number;
    PROFILE_FOXY_0_6_1: number;
    PROFILE_FOXY_0_7_0: number;
    PROFILE_FOXY_0_8_0: number;
    PROFILE_FOXY_0_9_0: number;
    PROFILE_HUMBLE_V1_HEAD_1_9_4: number;
    PROFILE_HUMBLE_0_10_0: number;
    PROFILE_HUMBLE_0_8_0: number;
    PROFILE_HUMBLE_0_9_1: number;
    PROFILE_HUMBLE_1_4_0: number;
    PROFILE_HUMBLE_1_5_0: number;
    PROFILE_HUMBLE_1_5_1: number;
    PROFILE_HUMBLE_1_6_0: number;
    PROFILE_HUMBLE_1_7_0: number;
    PROFILE_HUMBLE_1_8_0: number;
    PROFILE_HUMBLE_1_9_0: number;
    PROFILE_HUMBLE_1_9_1: number;
    PROFILE_HUMBLE_1_9_3: number;
    PROFILE_HUMBLE_1_9_4: number;
    PROFILE_HUMBLE_2_0_0: number;
    PROFILE_HUMBLE_2_1_0: number;
    PROFILE_JAZZY_V1_HEAD_1_9_4: number;
    PROFILE_JAZZY_1_8_0: number;
    PROFILE_JAZZY_1_9_0: number;
    PROFILE_JAZZY_1_9_1: number;
    PROFILE_JAZZY_1_9_3: number;
    PROFILE_JAZZY_1_9_4: number;
    PROFILE_JAZZY_2_0_0: number;
    PROFILE_JAZZY_2_1_0: number;
    PROFILE_LYRICAL_V1_HEAD_1_9_4: number;
    PROFILE_LYRICAL_1_9_4: number;
    PROFILE_MAIN_HEAD_0_10_0: number;
    PROFILE_NOETIC_0_10_0: number;
    PROFILE_NOETIC_0_6_1: number;
    PROFILE_NOETIC_0_7_0: number;
    PROFILE_NOETIC_0_8_0: number;
    PROFILE_NOETIC_0_9_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT: number;
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND: number;
    WIRE_TYPE_STD_MSGS_MSG_HEADER: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: number;
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE: number;
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: number;
    WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: number;
    WIRE_TYPE_FLEXIV_MSGS_MSG_MODE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND: number;
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: number;
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: number;
    WIRE_TYPE_STD_MSGS_MSG_BOOL: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK: number;
    WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL: number;
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: number;
    WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL: number;
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL: number;
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: number;
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: number;
    WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES: number;
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: number;
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: number;
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS: number;
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK: number;
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: number;
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: number;
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: number;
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
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE: number;
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN: number;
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
    pin: number;
    state: boolean;
    constructor(init?: { pin?: number; state?: boolean });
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
    FLEXIV_MODE_IDLE: number;
    FLEXIV_MODE_RT_JOINT_POSITION: number;
    FLEXIV_MODE_RT_JOINT_TORQUE: number;
    FLEXIV_MODE_NRT_CARTESIAN: number;
    FLEXIV_MODE_NRT_PLAN_EXEC: number;
    FLEXIV_GRIPPER_MOVE: number;
    FLEXIV_GRIPPER_GRASP: number;
    FLEXIV_FAULT_NONE: number;
}>;
export class FlexivOperationalModeCmd {
    rdkModeCode: number;
    enableDriveBit: number;
    clearFaultBit: number;
    planIndexId: number;
    watchdogMs: number;
    constructor(init?: { rdkModeCode?: number; enableDriveBit?: number; clearFaultBit?: number; planIndexId?: number; watchdogMs?: number });
    static sample(): FlexivOperationalModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FlexivOperationalModeCmd | null;
}
export class FlexivRtJointTorqueCmd {
    controlModeCode: number;
    axisIndex: number;
    posQMrad: number;
    torqueMnm: number;
    maxVelMradS: number;
    constructor(init?: { controlModeCode?: number; axisIndex?: number; posQMrad?: number; torqueMnm?: number; maxVelMradS?: number });
    static sample(): FlexivRtJointTorqueCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FlexivRtJointTorqueCmd | null;
}
export class FlexivCartesianImpedanceCmd {
    gripperOpCode: number;
    widthUm: number;
    forceLimitMn: number;
    transStiffNM: number;
    doPortMask: number;
    constructor(init?: { gripperOpCode?: number; widthUm?: number; forceLimitMn?: number; transStiffNM?: number; doPortMask?: number });
    static sample(): FlexivCartesianImpedanceCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FlexivCartesianImpedanceCmd | null;
}
export class FlexivRobotStatesTelemetry {
    rdkModeCode: number;
    faultStateBit: number;
    jointQMrad: number;
    extForceMn: number;
    digitalInMask: number;
    constructor(init?: { rdkModeCode?: number; faultStateBit?: number; jointQMrad?: number; extForceMn?: number; digitalInMask?: number });
    static sample(): FlexivRobotStatesTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FlexivRobotStatesTelemetry | null;
}
export class FlexivModeLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    enableAndSetRdkMode(cmd: FlexivOperationalModeCmd, dst: Uint8Array): IoResult;
}
export class FlexivRtTorqueMotionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    streamJointTorqueCommand(cmd: FlexivRtJointTorqueCmd, dst: Uint8Array): IoResult;
}
export class FlexivCartesianGripperClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setCartesianStiffnessAndGripper(cmd: FlexivCartesianImpedanceCmd, dst: Uint8Array): IoResult;
}
export class FlexivRobotStatesClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeRobotStatesAndDigitalIo(cmd: FlexivRobotStatesTelemetry, dst: Uint8Array): IoResult;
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
