/** Complete TypeScript declarations for uwrosv2/platform/universal_robots/robot. */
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
    PROFILE_UR_ROS2_7_3_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: number;
    WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: number;
    WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: string;
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: string;
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: string;
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: string;
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: string;
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: string;
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: string;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: number;
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: number;
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: string;
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: string;
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: string;
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: string;
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: string;
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: string;
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: string;
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: string;
    CONST_UR_MSGS_MSG_ANALOG_CURRENT: number;
    CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: number;
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: number;
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: number;
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: number;
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: number;
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: number;
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: number;
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: number;
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: number;
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: number;
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: number;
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
    status: number;
    constructor(init?: { status?: number });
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
    UR_MODE_POWER_OFF: number;
    UR_MODE_IDLE: number;
    UR_MODE_RUNNING: number;
    UR_SAFETY_NORMAL: number;
    UR_SAFETY_PROTECTIVE_STOP: number;
    UR_PROG_STOPPED: number;
    UR_PROG_PLAYING: number;
    UR_TOOL_VOLTAGE_24V: number;
}>;
export class UrDashboardModeCmd {
    dashboardOpCode: number;
    robotModeTarget: number;
    safetyResetBit: number;
    programSlotId: number;
    speedSliderPct: number;
    constructor(init?: { dashboardOpCode?: number; robotModeTarget?: number; safetyResetBit?: number; programSlotId?: number; speedSliderPct?: number });
    static sample(): UrDashboardModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UrDashboardModeCmd | null;
}
export class UrRtdeServoJCmd {
    axisIndex: number;
    qDesMrad: number;
    dqDesMradS: number;
    lookaheadMs: number;
    gainP: number;
    constructor(init?: { axisIndex?: number; qDesMrad?: number; dqDesMradS?: number; lookaheadMs?: number; gainP?: number });
    static sample(): UrRtdeServoJCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UrRtdeServoJCmd | null;
}
export class UrToolIoPayloadCmd {
    toolVoltageV: number;
    doutPinIdx: number;
    doutLevelBit: number;
    payloadMassG: number;
    aoutPermille: number;
    constructor(init?: { toolVoltageV?: number; doutPinIdx?: number; doutLevelBit?: number; payloadMassG?: number; aoutPermille?: number });
    static sample(): UrToolIoPayloadCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UrToolIoPayloadCmd | null;
}
export class UrRtdeReceiveTelemetry {
    robotModeCode: number;
    safetyModeCode: number;
    programRunning: number;
    actualQMrad: number;
    speedScalingPct: number;
    constructor(init?: { robotModeCode?: number; safetyModeCode?: number; programRunning?: number; actualQMrad?: number; speedScalingPct?: number });
    static sample(): UrRtdeReceiveTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): UrRtdeReceiveTelemetry | null;
}
export class UrDashboardClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    powerOnAndReleaseBrakes(cmd: UrDashboardModeCmd, dst: Uint8Array): IoResult;
}
export class UrRtdeControlClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sendRtdeServoJ(cmd: UrRtdeServoJCmd, dst: Uint8Array): IoResult;
}
export class UrToolIoClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setToolVoltageAndPayload(cmd: UrToolIoPayloadCmd, dst: Uint8Array): IoResult;
}
export class UrRtdeReceiveClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    readRtdeAndSafetyStatus(cmd: UrRtdeReceiveTelemetry, dst: Uint8Array): IoResult;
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
