/** Complete TypeScript declarations for uwrosv2/platform/booster/robot. */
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
    PROFILE_DDS_0_1_0: number;
    PROFILE_ROBOCUP_0_0_0: number;
    PROFILE_ROS2_0_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG: number;
    WIRE_TYPE_STD_MSGS_MSG_HEADER: number;
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID: number;
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE: number;
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: number;
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE: number;
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK: number;
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK: number;
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN: number;
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING: number;
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP: number;
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY: number;
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL: number;
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: number;
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: number;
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
    rpy: number;
    gyro: number;
    acc: number;
    constructor(init?: { rpy?: number; gyro?: number; acc?: number });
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
    BOOSTER_MODE_DAMPING: number;
    BOOSTER_MODE_PREPARE: number;
    BOOSTER_MODE_WALKING: number;
    BOOSTER_MODE_CUSTOM: number;
    BOOSTER_HAND_LEFT: number;
    BOOSTER_HAND_RIGHT: number;
    BOOSTER_LED_READY: number;
    BOOSTER_SUBTITLE_EN: number;
}>;
export class BoosterLocoModeCmd {
    locoModeCode: number;
    prepareHeightMm: number;
    gaitEnableBit: number;
    recoverTriggerBit: number;
    apiTokenId: number;
    constructor(init?: { locoModeCode?: number; prepareHeightMm?: number; gaitEnableBit?: number; recoverTriggerBit?: number; apiTokenId?: number });
    static sample(): BoosterLocoModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): BoosterLocoModeCmd | null;
}
export class BoosterLowMotorCmd {
    motorSlotIdx: number;
    posQMrad: number;
    velDqMradS: number;
    kpGainMilli: number;
    kdGainMilli: number;
    constructor(init?: { motorSlotIdx?: number; posQMrad?: number; velDqMradS?: number; kpGainMilli?: number; kdGainMilli?: number });
    static sample(): BoosterLowMotorCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): BoosterLowMotorCmd | null;
}
export class BoosterHeadHandAuxCmd {
    handSideCode: number;
    headPitchMrad: number;
    headYawMrad: number;
    handClosePermille: number;
    ledPatternCode: number;
    constructor(init?: { handSideCode?: number; headPitchMrad?: number; headYawMrad?: number; handClosePermille?: number; ledPatternCode?: number });
    static sample(): BoosterHeadHandAuxCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): BoosterHeadHandAuxCmd | null;
}
export class BoosterDiagTelemetry {
    locoModeCode: number;
    imuPitchMrad: number;
    bodyVxMmS: number;
    battSocPct: number;
    tempMaxMc: number;
    constructor(init?: { locoModeCode?: number; imuPitchMrad?: number; bodyVxMmS?: number; battSocPct?: number; tempMaxMc?: number });
    static sample(): BoosterDiagTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): BoosterDiagTelemetry | null;
}
export class BoosterLocoModeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    changeLocomotionMode(cmd: BoosterLocoModeCmd, dst: Uint8Array): IoResult;
}
export class BoosterLowMotorClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishLowLevelMotorCmd(cmd: BoosterLowMotorCmd, dst: Uint8Array): IoResult;
}
export class BoosterHeadHandAuxClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    rotateHeadAndControlHand(cmd: BoosterHeadHandAuxCmd, dst: Uint8Array): IoResult;
}
export class BoosterDiagTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeImuAndMotorDiag(cmd: BoosterDiagTelemetry, dst: Uint8Array): IoResult;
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
