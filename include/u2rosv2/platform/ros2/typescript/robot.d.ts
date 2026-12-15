/** Complete TypeScript declarations for uwrosv2/platform/ros2/robot. */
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
    PROFILE_HUMBLE_2_0_0: number;
    PROFILE_JAZZY_2_0_0: number;
    PROFILE_KHI_ROS2_1_0_0: number;
    PROFILE_MELFA_ROS2_1_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_BUILTIN_INTERFACES_DURATION: number;
    WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT: number;
    WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO: number;
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE: number;
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE: number;
    WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: number;
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: number;
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: number;
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: number;
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: number;
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: number;
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: number;
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: number;
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: number;
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: number;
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
    sec: number;
    nanosec: number;
    constructor(init?: { sec?: number; nanosec?: number });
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
    ROS2_LC_UNCONFIGURED: number;
    ROS2_LC_INACTIVE: number;
    ROS2_LC_ACTIVE: number;
    ROS2_LC_FINALIZED: number;
    ROS2_QOS_SYSTEM_DEFAULT: number;
    ROS2_QOS_SENSOR_DATA: number;
    ROS2_QOS_RELIABLE: number;
    ROS2_ACTION_EXECUTING: number;
}>;
export class Ros2LifecycleTransitionCmd {
    transitionId: number;
    targetStateId: number;
    intraProcessBit: number;
    executorThreads: number;
    livelinessMs: number;
    constructor(init?: { transitionId?: number; targetStateId?: number; intraProcessBit?: number; executorThreads?: number; livelinessMs?: number });
    static sample(): Ros2LifecycleTransitionCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros2LifecycleTransitionCmd | null;
}
export class Ros2QosPublishCmd {
    reliabilityCode: number;
    durabilityCode: number;
    historyDepth: number;
    deadlineMs: number;
    durationSec: number;
    constructor(init?: { reliabilityCode?: number; durabilityCode?: number; historyDepth?: number; deadlineMs?: number; durationSec?: number });
    static sample(): Ros2QosPublishCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros2QosPublishCmd | null;
}
export class Ros2ActionGoalCmd {
    goalOpCode: number;
    uuidTagHi: number;
    feedbackRateHz: number;
    timeoutMs: number;
    cancelAllBit: number;
    constructor(init?: { goalOpCode?: number; uuidTagHi?: number; feedbackRateHz?: number; timeoutMs?: number; cancelAllBit?: number });
    static sample(): Ros2ActionGoalCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros2ActionGoalCmd | null;
}
export class Ros2ExecutorTelemetry {
    lifecycleStateId: number;
    durSec: number;
    durSubsecUs: number;
    qosDeadlineMissed: number;
    executorJitterUs: number;
    constructor(init?: { lifecycleStateId?: number; durSec?: number; durSubsecUs?: number; qosDeadlineMissed?: number; executorJitterUs?: number });
    static sample(): Ros2ExecutorTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros2ExecutorTelemetry | null;
}
export class Ros2LifecycleNodeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    triggerLifecycleTransition(cmd: Ros2LifecycleTransitionCmd, dst: Uint8Array): IoResult;
}
export class Ros2QosPublisherClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishWithQosProfile(cmd: Ros2QosPublishCmd, dst: Uint8Array): IoResult;
}
export class Ros2ActionServiceClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendGoalOrCancelAction(cmd: Ros2ActionGoalCmd, dst: Uint8Array): IoResult;
}
export class Ros2ExecutorTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    readDurationAndQosMetrics(cmd: Ros2ExecutorTelemetry, dst: Uint8Array): IoResult;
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
