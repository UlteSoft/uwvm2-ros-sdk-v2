/** Complete TypeScript declarations for uwrosv2/platform/unitree/robot. */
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
    PROFILE_UNITREE_ROS2_2_0_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_UNITREE_GO_BMSSTATE: number;
    WIRE_TYPE_UNITREE_GO_IMUSTATE: number;
    WIRE_TYPE_UNITREE_GO_AUXFLOAT32: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES: number;
    CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES: number;
    CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT: number;
    CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE: number;
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT: number;
    CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT: number;
    CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT: number;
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
    current: number;
    cycle: number;
    cell_vol: number;
    constructor(init?: { soc?: number; current?: number; cycle?: number; cell_vol?: number });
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
    UNITREE_SPORT_DAMP: number;
    UNITREE_SPORT_BALANCE_STAND: number;
    UNITREE_SPORT_STAND_UP: number;
    UNITREE_SPORT_SIT: number;
    UNITREE_SPORT_SPEED_LEVEL: number;
    UNITREE_MOTOR_POS_STOP: number;
    UNITREE_VUI_GREEN: number;
    UNITREE_BMS_ACTIVE: number;
}>;
export class UnitreeSportModeCmd {
    sportApiId: number;
    speedLevel: number;
    vxMmS: number;
    vyMmS: number;
    vyawMradS: number;
    constructor(init?: { sportApiId?: number; speedLevel?: number; vxMmS?: number; vyMmS?: number; vyawMradS?: number });
    static sample(): UnitreeSportModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UnitreeSportModeCmd | null;
}
export class UnitreeLowMotorCmd {
    motorIndex: number;
    qMrad: number;
    dqMradS: number;
    tauMnm: number;
    kpMilli: number;
    constructor(init?: { motorIndex?: number; qMrad?: number; dqMradS?: number; tauMnm?: number; kpMilli?: number });
    static sample(): UnitreeLowMotorCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UnitreeLowMotorCmd | null;
}
export class UnitreeVuiAvoidCmd {
    vuiVolumeLvl: number;
    ledBrightness: number;
    ledColorCode: number;
    avoidEnableBit: number;
    radarFreqHz: number;
    constructor(init?: { vuiVolumeLvl?: number; ledBrightness?: number; ledColorCode?: number; avoidEnableBit?: number; radarFreqHz?: number });
    static sample(): UnitreeVuiAvoidCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UnitreeVuiAvoidCmd | null;
}
export class UnitreeBmsSportTelemetry {
    bmsSocPct: number;
    bmsCurrentMa: number;
    bmsCycleCnt: number;
    cellTempC: number;
    tickMs: number;
    constructor(init?: { bmsSocPct?: number; bmsCurrentMa?: number; bmsCycleCnt?: number; cellTempC?: number; tickMs?: number });
    static sample(): UnitreeBmsSportTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UnitreeBmsSportTelemetry | null;
}
export class UnitreeSportClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    callSportApiCommand(cmd: UnitreeSportModeCmd, dst: Uint8Array): IoResult;
}
export class UnitreeLowLevelMotorClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    publishLowCmdMotor(cmd: UnitreeLowMotorCmd, dst: Uint8Array): IoResult;
}
export class UnitreeVuiObstacleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configureVuiAndAvoidance(cmd: UnitreeVuiAvoidCmd, dst: Uint8Array): IoResult;
}
export class UnitreeBmsTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeBmsAndSportState(cmd: UnitreeBmsSportTelemetry, dst: Uint8Array): IoResult;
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
