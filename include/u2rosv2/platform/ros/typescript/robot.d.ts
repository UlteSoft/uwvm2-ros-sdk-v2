/** Complete TypeScript declarations for uwrosv2/platform/ros/robot. */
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
    PROFILE_COMMON_2_0_0: number;
    PROFILE_ROS1_1_15_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_GEOMETRY_MSGS_QUATERNION: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2: number;
    CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1: number;
    CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL: number;
    CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES: number;
    CONST_TF2_ROS_TF_STATIC_TRUE: number;
    CONST_TF2_ROS_TF_STATIC_FALSE: number;
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: number;
    CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE: number;
    CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES: number;
    CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES: number;
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: number;
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: number;
    CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE: number;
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
    x: number;
    y: number;
    z: number;
    w: number;
    constructor(init?: { x?: number; y?: number; z?: number; w?: number });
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
    ROS_BRIDGE_INACTIVE: number;
    ROS_BRIDGE_ROS1_TO_ROS2: number;
    ROS_BRIDGE_ROS2_TO_ROS1: number;
    ROS_BRIDGE_BIDIRECTIONAL: number;
    ROS_QOS_RELIABLE: number;
    ROS_QOS_BEST_EFFORT: number;
    ROS_TF_STATIC: number;
    ROS_TF_DYNAMIC: number;
}>;
export class RosBridgeRouteModeCmd {
    bridgeDirCode: number;
    qosReliability: number;
    latchDurability: number;
    queueDepth: number;
    bridgeChannelId: number;
    constructor(init?: { bridgeDirCode?: number; qosReliability?: number; latchDurability?: number; queueDepth?: number; bridgeChannelId?: number });
    static sample(): RosBridgeRouteModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RosBridgeRouteModeCmd | null;
}
export class RosTf2TransformFrameCmd {
    tfStaticBit: number;
    quatXMilli: number;
    quatYMilli: number;
    quatZMilli: number;
    quatWMilli: number;
    constructor(init?: { tfStaticBit?: number; quatXMilli?: number; quatYMilli?: number; quatZMilli?: number; quatWMilli?: number });
    static sample(): RosTf2TransformFrameCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RosTf2TransformFrameCmd | null;
}
export class RosRelayTopicCmd {
    topicHashMod: number;
    payloadCapBytes: number;
    bigEndianBit: number;
    rmwWrapBit: number;
    throttleHz: number;
    constructor(init?: { topicHashMod?: number; payloadCapBytes?: number; bigEndianBit?: number; rmwWrapBit?: number; throttleHz?: number });
    static sample(): RosRelayTopicCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RosRelayTopicCmd | null;
}
export class RosBridgeTelemetry {
    bridgeDirCode: number;
    txMsgCount: number;
    dropCount: number;
    transcodeLatUs: number;
    clockSkewUs: number;
    constructor(init?: { bridgeDirCode?: number; txMsgCount?: number; dropCount?: number; transcodeLatUs?: number; clockSkewUs?: number });
    static sample(): RosBridgeTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): RosBridgeTelemetry | null;
}
export class RosBridgeLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configureBridgeDirection(cmd: RosBridgeRouteModeCmd, dst: Uint8Array): IoResult;
}
export class RosTf2TransformClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    broadcastTransformQuaternion(cmd: RosTf2TransformFrameCmd, dst: Uint8Array): IoResult;
}
export class RosRelayChannelClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    transcodeAndRelayTopic(cmd: RosRelayTopicCmd, dst: Uint8Array): IoResult;
}
export class RosBridgeTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeBridgeHealth(cmd: RosBridgeTelemetry, dst: Uint8Array): IoResult;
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
