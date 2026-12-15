/** Complete TypeScript declarations for uwrosv2/platform/fourier/robot. */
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
    PROFILE_AURORA_CLIENT_0_1_1: number;
    PROFILE_AURORA_CLIENT_0_1_8: number;
    PROFILE_AURORA_1_3_0: number;
    PROFILE_AURORA_1_3_0_MAIN: number;
    PROFILE_AURORA_4_0_6: number;
    PROFILE_AURORA_4_0_6_INTEGRATION: number;
    PROFILE_AURORA_4_1_0: number;
    PROFILE_AURORA_4_1_1: number;
    PROFILE_AURORA_4_1_1_PREMERGE: number;
    PROFILE_DEXHAND_0_2_2: number;
    PROFILE_DEXHAND_0_2_4: number;
    PROFILE_DHX_0_0_2: number;
    PROFILE_DYNALINK_GR1_0_0_0: number;
    PROFILE_DYNALINK_GR2_0_0_0: number;
    PROFILE_DYNALINK_M4_0_0_0: number;
    PROFILE_DYNALINK_N1_4_0_0: number;
    PROFILE_FSA_CPP_2_0_0_2: number;
    PROFILE_FSA_CPP_3_0_0_15: number;
    PROFILE_FSA_0_1_1: number;
    PROFILE_FSA_0_2_4: number;
    PROFILE_FSA_0_2_6: number;
    PROFILE_FSA_0_2_7: number;
    PROFILE_FSA_0_2_8: number;
    PROFILE_FSA_0_2_9: number;
    PROFILE_FSA_0_3_1: number;
    PROFILE_FSA_0_3_10: number;
    PROFILE_FSA_0_3_11: number;
    PROFILE_FSA_0_3_12: number;
    PROFILE_FSA_0_3_13: number;
    PROFILE_FSA_0_3_14: number;
    PROFILE_FSA_0_3_15: number;
    PROFILE_FSA_0_3_16: number;
    PROFILE_FSA_0_3_17: number;
    PROFILE_FSA_0_3_2: number;
    PROFILE_FSA_0_3_3: number;
    PROFILE_FSA_0_3_6: number;
    PROFILE_FSA_0_3_7: number;
    PROFILE_FSA_0_3_8: number;
    PROFILE_FSA_0_3_9: number;
    PROFILE_GRX_CLIENT_0_1_0: number;
    PROFILE_GRX_CLIENT_0_1_1: number;
    PROFILE_GRX_CLIENT_0_1_1_RC_3: number;
    PROFILE_GRX_CLIENT_0_1_1_RC_6: number;
    PROFILE_GRX_CLIENT_0_1_2: number;
    PROFILE_GRX_CLIENT_0_1_3: number;
    PROFILE_GRX_CLIENT_0_1_4: number;
    PROFILE_GRX_CLIENT_0_1_5: number;
    PROFILE_GRX_CLIENT_0_2_0_DEVEL: number;
    PROFILE_GRX_CLIENT_0_2_0_MAIN: number;
    PROFILE_GRX_CLIENT_0_2_0A1: number;
    PROFILE_GRX_CLIENT_0_2_0A3: number;
    PROFILE_GRX_CLIENT_0_2_0A4: number;
    PROFILE_GRX_CLIENT_0_2_0A5: number;
    PROFILE_GRX_CLIENT_0_2_0A6: number;
    PROFILE_GRX_CLIENT_0_2_0A7: number;
    PROFILE_GRX_CLIENT_0_2_0A8: number;
    PROFILE_GRX_DDS_0_1_0B0: number;
    PROFILE_GRX_DDS_0_1_2B0: number;
    PROFILE_GRX_DDS_0_1_3B0: number;
    PROFILE_GRX_DDS_0_1_4B0: number;
    PROFILE_GRX_DDS_0_1_5B0: number;
    PROFILE_GRX_DDS_0_1_6B0: number;
    PROFILE_GRX_DDS_0_1_7B0: number;
    PROFILE_GRX_DDS_0_1_8B0: number;
    PROFILE_GRX_DDS_0_1_9B0: number;
    PROFILE_GRX_DDS_0_2_1A0: number;
    PROFILE_GRX_DDS_0_2_2A0: number;
    PROFILE_GRX_DDS_0_2_3A0: number;
    PROFILE_GRX_DDS_0_2_3B0: number;
    PROFILE_GRX_DDS_0_2_4A0: number;
    PROFILE_GRX_DDS_0_2_4B0: number;
    PROFILE_GRX_DDS_0_2_5_DEV1: number;
    PROFILE_GRX_DDS_0_2_5B0: number;
    PROFILE_GRX_DDS_0_2_6_DEV1: number;
    PROFILE_GRX_DDS_0_2_6_DEV2: number;
    PROFILE_GRX_DDS_0_2_6B0: number;
    PROFILE_GRX_DDS_0_2_7A0: number;
    PROFILE_GRX_DDS_0_2_7B0: number;
    PROFILE_GRX_DDS_0_2_8_DEV1: number;
    PROFILE_GRX_DDS_0_2_8A0: number;
    PROFILE_GRX_DDS_0_2_8B0: number;
    PROFILE_GRX_DEPLOY_0_0_0: number;
    PROFILE_NOETIC_0_0_0: number;
    PROFILE_NOETIC_0_0_0_FEATURE_STAND: number;
    PROFILE_ROCS_1_1_3: number;
    PROFILE_ROCS_1_1_4: number;
    PROFILE_ROCS_1_2_0: number;
    PROFILE_ROCS_1_2_1: number;
    PROFILE_ROCS_1_2_2: number;
    PROFILE_ROCS_1_2_3: number;
    PROFILE_ROCS_1_2_4: number;
    PROFILE_ROCS_1_2_6: number;
    PROFILE_ROCS_1_2_7: number;
    PROFILE_ROCS_1_2_8: number;
    PROFILE_ROCS_1_3_0: number;
    PROFILE_ROCS_1_3_1: number;
    PROFILE_ROCS_1_3_10: number;
    PROFILE_ROCS_1_3_11: number;
    PROFILE_ROCS_1_3_2: number;
    PROFILE_ROCS_1_3_3: number;
    PROFILE_ROCS_1_3_4: number;
    PROFILE_ROCS_1_3_5: number;
    PROFILE_ROCS_1_3_6: number;
    PROFILE_ROCS_1_3_7: number;
    PROFILE_ROCS_1_3_8: number;
    PROFILE_ROCS_1_3_9: number;
    PROFILE_WEBOTS_0_0_1: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: number;
    WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: number;
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: number;
    WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_FOURIER_FSMSTATE_PASSIVE: number;
    CONST_FOURIER_FSMSTATE_PD_STAND: number;
    CONST_FOURIER_FSMSTATE_WALK: number;
    CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: number;
    CONST_FOURIER_UPPERBODYMODE_IDLE: number;
    CONST_FOURIER_UPPERBODYMODE_ACTUATED: number;
    CONST_FOURIER_HANDSIDE_LEFT: number;
    CONST_FOURIER_HANDSIDE_RIGHT: number;
    CONST_FOURIER_CONTROLMODE_TORQUE: number;
    CONST_FOURIER_CONTROLMODE_VELOCITY: number;
    CONST_FOURIER_CONTROLMODE_POSITION: number;
    CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: number;
    CONST_FOURIER_AURORASTATUS_OK: number;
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
    timestamp: bigint;
    q: number;
    q_dot: number;
    lf_touch: number;
    rf_touch: number;
    constructor(init?: { timestamp?: bigint; q?: number; q_dot?: number; lf_touch?: number; rf_touch?: number });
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
    FOURIER_FSM_PASSIVE: number;
    FOURIER_FSM_STAND_UP: number;
    FOURIER_FSM_WALK: number;
    FOURIER_FSM_RL_CONTROL: number;
    FOURIER_PD_LOW_LEVEL: number;
    FOURIER_HAND_LEFT: number;
    FOURIER_HAND_RIGHT: number;
    FOURIER_UPPER_ACTIVE: number;
}>;
export class FourierFsmStateCmd {
    fsmStateCode: number;
    upperModeCode: number;
    vxCmdMmS: number;
    vyawMradS: number;
    safetyStandBit: number;
    constructor(init?: { fsmStateCode?: number; upperModeCode?: number; vxCmdMmS?: number; vyawMradS?: number; safetyStandBit?: number });
    static sample(): FourierFsmStateCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FourierFsmStateCmd | null;
}
export class FourierWholeBodyPdCmd {
    bodySegmentCode: number;
    jointIndex: number;
    qDesMrad: number;
    dqDesMradS: number;
    kpGainMilli: number;
    constructor(init?: { bodySegmentCode?: number; jointIndex?: number; qDesMrad?: number; dqDesMradS?: number; kpGainMilli?: number });
    static sample(): FourierWholeBodyPdCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FourierWholeBodyPdCmd | null;
}
export class FourierDexHandCmd {
    handSideCode: number;
    fingerIdx: number;
    anglePermille: number;
    forceCapMn: number;
    speedPermille: number;
    constructor(init?: { handSideCode?: number; fingerIdx?: number; anglePermille?: number; forceCapMn?: number; speedPermille?: number });
    static sample(): FourierDexHandCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FourierDexHandCmd | null;
}
export class FourierAuroraTelemetry {
    fsmStateCode: number;
    baseVxMmS: number;
    jointQMrad: number;
    imuPitchMrad: number;
    battSocPct: number;
    constructor(init?: { fsmStateCode?: number; baseVxMmS?: number; jointQMrad?: number; imuPitchMrad?: number; battSocPct?: number });
    static sample(): FourierAuroraTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): FourierAuroraTelemetry | null;
}
export class FourierFsmLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setAuroraFsmState(cmd: FourierFsmStateCmd, dst: Uint8Array): IoResult;
}
export class FourierWholeBodyPdClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setJointPdCommand(cmd: FourierWholeBodyPdCmd, dst: Uint8Array): IoResult;
}
export class FourierDexHandClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setDexHandFingers(cmd: FourierDexHandCmd, dst: Uint8Array): IoResult;
}
export class FourierAuroraTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeAuroraState(cmd: FourierAuroraTelemetry, dst: Uint8Array): IoResult;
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
