/** Complete TypeScript declarations for uwrosv2/platform/ros1/robot. */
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
    PROFILE_NOETIC_1_15_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_STD_MSGS_TIME: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED: number;
    CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY: number;
    CONST_STD_MSGS_TIME_TIME_WIRE_BYTES: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED: number;
    CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST: number;
    CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE: number;
    CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES: number;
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
    data_sec: number;
    data_nsec: number;
    constructor(init?: { data_sec?: number; data_nsec?: number });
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
    ROS1_NODE_STOPPED: number;
    ROS1_NODE_SPINNING: number;
    ROS1_TCP_NODELAY: number;
    ROS1_LATCH_TRUE: number;
    ROS1_GOAL_PENDING: number;
    ROS1_GOAL_ACTIVE: number;
    ROS1_GOAL_SUCCEEDED: number;
    ROS1_PARAM_FOUND: number;
}>;
export class Ros1NodeLifecycleCmd {
    spinModeCode: number;
    spinRateHz: number;
    tcpNodelayBit: number;
    paramCacheKb: number;
    masterPollMs: number;
    constructor(init?: { spinModeCode?: number; spinRateHz?: number; tcpNodelayBit?: number; paramCacheKb?: number; masterPollMs?: number });
    static sample(): Ros1NodeLifecycleCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros1NodeLifecycleCmd | null;
}
export class Ros1TopicPublishCmd {
    queueSizeMsgs: number;
    latchFlagBit: number;
    headerSeqNum: number;
    stampSec: number;
    stampSubsecUs: number;
    constructor(init?: { queueSizeMsgs?: number; latchFlagBit?: number; headerSeqNum?: number; stampSec?: number; stampSubsecUs?: number });
    static sample(): Ros1TopicPublishCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros1TopicPublishCmd | null;
}
export class Ros1ServiceGoalCmd {
    rpcKindCode: number;
    goalIdNum: number;
    waitTimeoutMs: number;
    persistentBit: number;
    preemptReqBit: number;
    constructor(init?: { rpcKindCode?: number; goalIdNum?: number; waitTimeoutMs?: number; persistentBit?: number; preemptReqBit?: number });
    static sample(): Ros1ServiceGoalCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros1ServiceGoalCmd | null;
}
export class Ros1MasterGraphTelemetry {
    nodeStateCode: number;
    timeSec: number;
    timeSubsecUs: number;
    subCount: number;
    droppedMsgs: number;
    constructor(init?: { nodeStateCode?: number; timeSec?: number; timeSubsecUs?: number; subCount?: number; droppedMsgs?: number });
    static sample(): Ros1MasterGraphTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): Ros1MasterGraphTelemetry | null;
}
export class Ros1NodeHandleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    initNodeHandleAndRate(cmd: Ros1NodeLifecycleCmd, dst: Uint8Array): IoResult;
}
export class Ros1TopicPublisherClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishRos1Message(cmd: Ros1TopicPublishCmd, dst: Uint8Array): IoResult;
}
export class Ros1ServiceActionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    callServiceOrActionGoal(cmd: Ros1ServiceGoalCmd, dst: Uint8Array): IoResult;
}
export class Ros1GraphTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeRos1TimeAndStats(cmd: Ros1MasterGraphTelemetry, dst: Uint8Array): IoResult;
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
