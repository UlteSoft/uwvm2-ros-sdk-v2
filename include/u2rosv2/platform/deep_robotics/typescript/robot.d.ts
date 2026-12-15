/** Complete TypeScript declarations for uwrosv2/platform/deep_robotics/robot. */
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
    PROFILE_DR02_MONITOR_1_0_0: number;
    PROFILE_DR02_PRO_SIM_1_2_0: number;
    PROFILE_DR02_PRO_1_4_0: number;
    PROFILE_DR02_STD_SIM_1_2_0: number;
    PROFILE_DR02_STD_1_3_0: number;
    PROFILE_DRDDS_1_1_0: number;
    PROFILE_LITE3_TRANSFER_0_0_0: number;
    PROFILE_LITE3_UDP_0_1_0: number;
    PROFILE_LITE3_1_3_0: number;
    PROFILE_M20_MONITOR_1_0_0: number;
    PROFILE_M20_PRO_1_4_1: number;
    PROFILE_M20_1_4_1: number;
    PROFILE_M20S_MONITOR_1_0_0: number;
    PROFILE_M20S_1_4_1: number;
    PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0: number;
    PROFILE_S10_MONITOR_1_0_0: number;
    PROFILE_S10_PIPER_1_0_0: number;
    PROFILE_S10_1_4_1: number;
    PROFILE_X30_MONITOR_3_0_26: number;
    PROFILE_X30_ROS1_4_0_0: number;
    PROFILE_X30_UDP_2_2_90: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD: number;
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE: number;
    WIRE_TYPE_DRDDS_MSG_NAVSAT: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: number;
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE: number;
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT: number;
    WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE: number;
    WIRE_TYPE_STD_MSGS_MSG_HEADER: number;
    WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY: number;
    WIRE_TYPE_STD_MSGS_MSG_STRING: number;
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU: number;
    WIRE_TYPE_DRDDS_MSG_IMUDATA: number;
    WIRE_TYPE_DRDDS_MSG_MOTIONINFO: number;
    WIRE_TYPE_DRDDS_MSG_GAITVALUE: number;
    WIRE_TYPE_DRDDS_MSG_STDMSGINT32: number;
    WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTSCMD: number;
    WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTS: number;
    WIRE_TYPE_DRDDS_MSG_STEERVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTDATACMD: number;
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: number;
    WIRE_TYPE_DRDDS_MSG_JOINTSDATA: number;
    WIRE_TYPE_DRDDS_MSG_STEER: number;
    WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32: number;
    WIRE_TYPE_DRDDS_MSG_BATTERYDATA: number;
    WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE: number;
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE: number;
    WIRE_TYPE_DRDDS_MSG_NAVSATVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTDATA: number;
    WIRE_TYPE_DRDDS_MSG_STDSTATUS: number;
    WIRE_TYPE_DRDDS_MSG_JOINTVALUE: number;
    WIRE_TYPE_DRDDS_MSG_NAVCMD: number;
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: number;
    WIRE_TYPE_DRDDS_MSG_FAULTEVENT: number;
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE: number;
    WIRE_TYPE_DRDDS_MSG_GAIT: number;
    WIRE_TYPE_DRDDS_MSG_METATYPE: number;
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATE: number;
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST: number;
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE: number;
    WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE: number;
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE: number;
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN: number;
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_START: number;
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP: number;
    CONST_DRDDS_MSG_GAIT_GAIT_TROT: number;
    CONST_DRDDS_MSG_GAIT_GAIT_PRONK: number;
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND: number;
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING: number;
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
    roll: number;
    yaw: number;
    omega_z: number;
    acc_z: number;
    constructor(init?: { roll?: number; yaw?: number; omega_z?: number; acc_z?: number });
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
    DR_MODE_PASSIVE: number;
    DR_MODE_STAND_UP: number;
    DR_MODE_TROT: number;
    DR_MODE_JOINT_RT: number;
    DR_GAIT_NORMAL: number;
    DR_GAIT_STAIRS: number;
    DR_PAYLOAD_POWER_ON: number;
    DR_IMU_NOMINAL: number;
}>;
export class DeepRoboticsGaitModeCmd {
    robotModeCode: number;
    gaitTypeCode: number;
    bodyHeightMm: number;
    standEnableBit: number;
    watchdogMs: number;
    constructor(init?: { robotModeCode?: number; gaitTypeCode?: number; bodyHeightMm?: number; standEnableBit?: number; watchdogMs?: number });
    static sample(): DeepRoboticsGaitModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DeepRoboticsGaitModeCmd | null;
}
export class DeepRoboticsJointTorqueCmd {
    legIndex: number;
    jointIndex: number;
    posQMrad: number;
    velDqMradS: number;
    torqueFfMnm: number;
    constructor(init?: { legIndex?: number; jointIndex?: number; posQMrad?: number; velDqMradS?: number; torqueFfMnm?: number });
    static sample(): DeepRoboticsJointTorqueCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DeepRoboticsJointTorqueCmd | null;
}
export class DeepRoboticsPayloadIoCmd {
    payloadRailBit: number;
    lidarPowerBit: number;
    headlightPct: number;
    gaitStepHeightMm: number;
    auxPortIdx: number;
    constructor(init?: { payloadRailBit?: number; lidarPowerBit?: number; headlightPct?: number; gaitStepHeightMm?: number; auxPortIdx?: number });
    static sample(): DeepRoboticsPayloadIoCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DeepRoboticsPayloadIoCmd | null;
}
export class DeepRoboticsStateTelemetry {
    robotModeCode: number;
    imuRollMrad: number;
    footContactMask: number;
    battVoltageMv: number;
    jointTempMc: number;
    constructor(init?: { robotModeCode?: number; imuRollMrad?: number; footContactMask?: number; battVoltageMv?: number; jointTempMc?: number });
    static sample(): DeepRoboticsStateTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): DeepRoboticsStateTelemetry | null;
}
export class DeepRoboticsGaitModeClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setLocomotionGait(cmd: DeepRoboticsGaitModeCmd, dst: Uint8Array): IoResult;
}
export class DeepRoboticsJointTorqueClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendLegJointCommand(cmd: DeepRoboticsJointTorqueCmd, dst: Uint8Array): IoResult;
}
export class DeepRoboticsPayloadIoClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configurePayloadRails(cmd: DeepRoboticsPayloadIoCmd, dst: Uint8Array): IoResult;
}
export class DeepRoboticsStateTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeImuAndContact(cmd: DeepRoboticsStateTelemetry, dst: Uint8Array): IoResult;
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
