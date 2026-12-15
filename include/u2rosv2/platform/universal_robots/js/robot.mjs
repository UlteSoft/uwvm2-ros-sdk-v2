/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for universal_robots. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1";
export const DEFAULT_VERSION = 459520;
export const DEFAULT_PROFILE_ID = 3501097133;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 1;
export const WIRE_TYPE_COUNT = 3;
export const OFFICIAL_RECORD_COUNT = 96;
export const OFFICIAL_CONSTANT_COUNT = 114;
export const ROUTE_COUNT = 3;
export const ROUTE_SAMPLE_COUNT = 3;
export const FEEDBACK_ROUTE_COUNT = 1;
export const COMMAND_ROUTE_COUNT = 2;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_UR_ROS2_7_3_0: 3501097133,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: 1,
    WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: 2,
    WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: 3,
});

export const OfficialConstants = Object.freeze({
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: "MANUAL",
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: "AUTOMATIC",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: "DRAFT",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: "FINAL",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: "STOPPED",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: "PLAYING",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: "PAUSED",
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: -1,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: 0,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: 1,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: 2,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: 3,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: 4,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: 5,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: 6,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: 7,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: 1,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: 2,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: 3,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: 4,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: 5,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: 6,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: 7,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: 9,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: 10,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: 11,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: 12,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: 13,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: 1,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: 2,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: 3,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: 4,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: 5,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: 6,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: 7,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: 9,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: 10,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: 11,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: 12,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: 13,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: 14,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: 15,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: 16,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: 17,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: 18,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: 19,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: 20,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: 22,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: 23,
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: "PROGRAMMER",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: "OPERATOR",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: "NONE",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: "LOCKED",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: "RESTRICTED",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: "controller",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: "software",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: "system",
    CONST_UR_MSGS_MSG_ANALOG_CURRENT: 0,
    CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: 1,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: 0,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: 1,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: 249,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: 253,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: 255,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: 1,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: 2,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: 2,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: 4,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: 5,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: 6,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: 7,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: 8,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: 9,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: 10,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: 11,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: 12,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: 13,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: 14,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: 15,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: 16,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: 17,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: 18,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: 19,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: 20,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: 21,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: 2,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: 4,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: 5,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: 12,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: 24,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: 48,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: -1,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: -2,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: 1,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "ur_dashboard_msgs/msg/OperationalMode", "ur_dashboard_msgs/msg/ProgramInformation", "ur_dashboard_msgs/msg/ProgramState", "ur_dashboard_msgs/msg/RobotMode",
    "ur_dashboard_msgs/msg/SafetyMode", "ur_dashboard_msgs/msg/SafetyStatus", "ur_dashboard_msgs/msg/UserRole", "ur_dashboard_msgs/msg/VersionInformation",
    "ur_dashboard_msgs/srv/AddToLog_Request", "ur_dashboard_msgs/srv/AddToLog_Response", "ur_dashboard_msgs/srv/DownloadProgram_Request", "ur_dashboard_msgs/srv/DownloadProgram_Response",
    "ur_dashboard_msgs/srv/DownloadSupportFile_Request", "ur_dashboard_msgs/srv/DownloadSupportFile_Response", "ur_dashboard_msgs/srv/GenerateFlightReport_Request", "ur_dashboard_msgs/srv/GenerateFlightReport_Response",
    "ur_dashboard_msgs/srv/GenerateSupportFile_Request", "ur_dashboard_msgs/srv/GenerateSupportFile_Response", "ur_dashboard_msgs/srv/GetLoadedProgram_Request", "ur_dashboard_msgs/srv/GetLoadedProgram_Response",
    "ur_dashboard_msgs/srv/GetOperationalMode_Request", "ur_dashboard_msgs/srv/GetOperationalMode_Response", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response",
    "ur_dashboard_msgs/srv/GetProgramState_Request", "ur_dashboard_msgs/srv/GetProgramState_Response", "ur_dashboard_msgs/srv/GetPrograms_Request", "ur_dashboard_msgs/srv/GetPrograms_Response",
    "ur_dashboard_msgs/srv/GetRobotMode_Request", "ur_dashboard_msgs/srv/GetRobotMode_Response", "ur_dashboard_msgs/srv/GetRobotModel_Request", "ur_dashboard_msgs/srv/GetRobotModel_Response",
    "ur_dashboard_msgs/srv/GetSafetyMode_Request", "ur_dashboard_msgs/srv/GetSafetyMode_Response", "ur_dashboard_msgs/srv/GetSafetyStatus_Request", "ur_dashboard_msgs/srv/GetSafetyStatus_Response",
    "ur_dashboard_msgs/srv/GetSerialNumber_Request", "ur_dashboard_msgs/srv/GetSerialNumber_Response", "ur_dashboard_msgs/srv/GetUserRole_Request", "ur_dashboard_msgs/srv/GetUserRole_Response",
    "ur_dashboard_msgs/srv/IsInRemoteControl_Request", "ur_dashboard_msgs/srv/IsInRemoteControl_Response", "ur_dashboard_msgs/srv/IsProgramRunning_Request", "ur_dashboard_msgs/srv/IsProgramRunning_Response",
    "ur_dashboard_msgs/srv/IsProgramSaved_Request", "ur_dashboard_msgs/srv/IsProgramSaved_Response", "ur_dashboard_msgs/srv/Load_Request", "ur_dashboard_msgs/srv/Load_Response",
    "ur_dashboard_msgs/srv/Popup_Request", "ur_dashboard_msgs/srv/Popup_Response", "ur_dashboard_msgs/srv/RawRequest_Request", "ur_dashboard_msgs/srv/RawRequest_Response",
    "ur_dashboard_msgs/srv/SetOperationalMode_Request", "ur_dashboard_msgs/srv/SetOperationalMode_Response", "ur_dashboard_msgs/srv/SetUserRole_Request", "ur_dashboard_msgs/srv/SetUserRole_Response",
    "ur_dashboard_msgs/srv/UploadProgram_Request", "ur_dashboard_msgs/srv/UploadProgram_Response", "ur_dashboard_msgs/action/SetMode_Goal", "ur_dashboard_msgs/action/SetMode_Result",
    "ur_dashboard_msgs/action/SetMode_Feedback", "ur_msgs/msg/Analog", "ur_msgs/msg/Digital", "ur_msgs/msg/FrictionModelParameters",
    "ur_msgs/msg/IOStates", "ur_msgs/msg/MasterboardDataMsg", "ur_msgs/msg/RobotModeDataMsg", "ur_msgs/msg/RobotStateRTMsg",
    "ur_msgs/msg/ToolDataMsg", "ur_msgs/msg/ToolDataT1Msg", "ur_msgs/msg/ToolDataT2Msg", "ur_msgs/srv/GetRobotSoftwareVersion_Request",
    "ur_msgs/srv/GetRobotSoftwareVersion_Response", "ur_msgs/srv/SetAnalogOutput_Request", "ur_msgs/srv/SetAnalogOutput_Response", "ur_msgs/srv/SetForceMode_Request",
    "ur_msgs/srv/SetForceMode_Response", "ur_msgs/srv/SetFrictionModelParameters_Request", "ur_msgs/srv/SetFrictionModelParameters_Response", "ur_msgs/srv/SetGravity_Request",
    "ur_msgs/srv/SetGravity_Response", "ur_msgs/srv/SetIO_Request", "ur_msgs/srv/SetIO_Response", "ur_msgs/srv/SetPayload_Request",
    "ur_msgs/srv/SetPayload_Response", "ur_msgs/srv/SetSpeedSliderFraction_Request", "ur_msgs/srv/SetSpeedSliderFraction_Response", "ur_msgs/action/FollowJointTrajectoryUntil_Goal",
    "ur_msgs/action/FollowJointTrajectoryUntil_Result", "ur_msgs/action/FollowJointTrajectoryUntil_Feedback", "ur_msgs/action/SendScript_Goal", "ur_msgs/action/SendScript_Result",
    "ur_msgs/action/SendScript_Feedback", "ur_msgs/action/ToolContact_Goal", "ur_msgs/action/ToolContact_Result", "ur_msgs/action/ToolContact_Feedback"
]);
export const ROUTES = Object.freeze([
    "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/universal_robots/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/universal_robots/call", "/universal_robots/publish"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x03]);
const _OBS_REQS = [[0, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.status = init.status !== undefined ? init.status : 3;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.status = res[0];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setInt8(pos0, this.status, le0);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["universal_robots.wire.encode", "universal_robots.wire.decode", "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["universal_robots.version"](); }
    profile() { return globalThis.wros.raw["universal_robots.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("universal_robots.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("universal_robots.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("universal_robots.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("universal_robots.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("universal_robots.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("universal_robots.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 6;
export const DOMAIN_CONTROL_HZ = 500;
export const DomainEnums = Object.freeze({
    UR_MODE_POWER_OFF: 3,
    UR_MODE_IDLE: 5,
    UR_MODE_RUNNING: 7,
    UR_SAFETY_NORMAL: 1,
    UR_SAFETY_PROTECTIVE_STOP: 3,
    UR_PROG_STOPPED: 0,
    UR_PROG_PLAYING: 1,
    UR_TOOL_VOLTAGE_24V: 24,
});

export class UrDashboardModeCmd {
    constructor(init = {}) {
        this.dashboardOpCode = init.dashboardOpCode !== undefined ? init.dashboardOpCode : 1;
        this.robotModeTarget = init.robotModeTarget !== undefined ? init.robotModeTarget : 7;
        this.safetyResetBit = init.safetyResetBit !== undefined ? init.safetyResetBit : 1;
        this.programSlotId = init.programSlotId !== undefined ? init.programSlotId : 12;
        this.speedSliderPct = init.speedSliderPct !== undefined ? init.speedSliderPct : 80;
    }
    static sample() { return new UrDashboardModeCmd(); }
    validate() {
        if (!Number.isInteger(this.dashboardOpCode) || this.dashboardOpCode < 0 || this.dashboardOpCode > 8) return false;
        if (!Number.isInteger(this.robotModeTarget) || this.robotModeTarget < 0 || this.robotModeTarget > 8) return false;
        if (!Number.isInteger(this.safetyResetBit) || this.safetyResetBit < 0 || this.safetyResetBit > 1) return false;
        if (!Number.isInteger(this.programSlotId) || this.programSlotId < 0 || this.programSlotId > 1024) return false;
        if (!Number.isInteger(this.speedSliderPct) || this.speedSliderPct < 1 || this.speedSliderPct > 100) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 34; out[2] = 82; out[3] = 87;
        const v0 = this.dashboardOpCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.robotModeTarget | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.safetyResetBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.programSlotId | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.speedSliderPct | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000449) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 8) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 8) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1024) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 100) return null;
        const r = Object.create(UrDashboardModeCmd.prototype);
        r.dashboardOpCode = v0;
        r.robotModeTarget = v1;
        r.safetyResetBit = v2;
        r.programSlotId = v3;
        r.speedSliderPct = v4;
        return r;
    }
}

export class UrRtdeServoJCmd {
    constructor(init = {}) {
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 2;
        this.qDesMrad = init.qDesMrad !== undefined ? init.qDesMrad : 1570;
        this.dqDesMradS = init.dqDesMradS !== undefined ? init.dqDesMradS : 900;
        this.lookaheadMs = init.lookaheadMs !== undefined ? init.lookaheadMs : 100;
        this.gainP = init.gainP !== undefined ? init.gainP : 300;
    }
    static sample() { return new UrRtdeServoJCmd(); }
    validate() {
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (!Number.isInteger(this.qDesMrad) || this.qDesMrad < -6283 || this.qDesMrad > 6283) return false;
        if (!Number.isInteger(this.dqDesMradS) || this.dqDesMradS < -3300 || this.dqDesMradS > 3300) return false;
        if (!Number.isInteger(this.lookaheadMs) || this.lookaheadMs < 30 || this.lookaheadMs > 200) return false;
        if (!Number.isInteger(this.gainP) || this.gainP < 100 || this.gainP > 2000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 34; out[2] = 82; out[3] = 87;
        const v0 = this.axisIndex | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.qDesMrad | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.dqDesMradS | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.lookaheadMs | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.gainP | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000450) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -6283 || v1 > 6283) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3300 || v2 > 3300) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 30 || v3 > 200) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 100 || v4 > 2000) return null;
        const r = Object.create(UrRtdeServoJCmd.prototype);
        r.axisIndex = v0;
        r.qDesMrad = v1;
        r.dqDesMradS = v2;
        r.lookaheadMs = v3;
        r.gainP = v4;
        return r;
    }
}

export class UrToolIoPayloadCmd {
    constructor(init = {}) {
        this.toolVoltageV = init.toolVoltageV !== undefined ? init.toolVoltageV : 24;
        this.doutPinIdx = init.doutPinIdx !== undefined ? init.doutPinIdx : 2;
        this.doutLevelBit = init.doutLevelBit !== undefined ? init.doutLevelBit : 1;
        this.payloadMassG = init.payloadMassG !== undefined ? init.payloadMassG : 1250;
        this.aoutPermille = init.aoutPermille !== undefined ? init.aoutPermille : 500;
    }
    static sample() { return new UrToolIoPayloadCmd(); }
    validate() {
        if (!Number.isInteger(this.toolVoltageV) || this.toolVoltageV < 0 || this.toolVoltageV > 24) return false;
        if (!Number.isInteger(this.doutPinIdx) || this.doutPinIdx < 0 || this.doutPinIdx > 17) return false;
        if (!Number.isInteger(this.doutLevelBit) || this.doutLevelBit < 0 || this.doutLevelBit > 1) return false;
        if (!Number.isInteger(this.payloadMassG) || this.payloadMassG < 0 || this.payloadMassG > 20000) return false;
        if (!Number.isInteger(this.aoutPermille) || this.aoutPermille < 0 || this.aoutPermille > 1000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 34; out[2] = 82; out[3] = 87;
        const v0 = this.toolVoltageV | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.doutPinIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.doutLevelBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.payloadMassG | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.aoutPermille | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000451) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 24) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 17) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 20000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1000) return null;
        const r = Object.create(UrToolIoPayloadCmd.prototype);
        r.toolVoltageV = v0;
        r.doutPinIdx = v1;
        r.doutLevelBit = v2;
        r.payloadMassG = v3;
        r.aoutPermille = v4;
        return r;
    }
}

export class UrRtdeReceiveTelemetry {
    constructor(init = {}) {
        this.robotModeCode = init.robotModeCode !== undefined ? init.robotModeCode : 7;
        this.safetyModeCode = init.safetyModeCode !== undefined ? init.safetyModeCode : 1;
        this.programRunning = init.programRunning !== undefined ? init.programRunning : 1;
        this.actualQMrad = init.actualQMrad !== undefined ? init.actualQMrad : 1569;
        this.speedScalingPct = init.speedScalingPct !== undefined ? init.speedScalingPct : 80;
    }
    static sample() { return new UrRtdeReceiveTelemetry(); }
    validate() {
        if (!Number.isInteger(this.robotModeCode) || this.robotModeCode < 0 || this.robotModeCode > 8) return false;
        if (!Number.isInteger(this.safetyModeCode) || this.safetyModeCode < 1 || this.safetyModeCode > 11) return false;
        if (!Number.isInteger(this.programRunning) || this.programRunning < 0 || this.programRunning > 1) return false;
        if (!Number.isInteger(this.actualQMrad) || this.actualQMrad < -6283 || this.actualQMrad > 6283) return false;
        if (!Number.isInteger(this.speedScalingPct) || this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 34; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.safetyModeCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.programRunning | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.actualQMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.speedScalingPct | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000452) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 8) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 11) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -6283 || v3 > 6283) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 100) return null;
        const r = Object.create(UrRtdeReceiveTelemetry.prototype);
        r.robotModeCode = v0;
        r.safetyModeCode = v1;
        r.programRunning = v2;
        r.actualQMrad = v3;
        r.speedScalingPct = v4;
        return r;
    }
}

export class UrDashboardClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    powerOnAndReleaseBrakes(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class UrRtdeControlClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendRtdeServoJ(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class UrToolIoClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setToolVoltageAndPayload(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class UrRtdeReceiveClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    readRtdeAndSafetyStatus(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 6;
export const MUJOCO_NV = 6;
export const MUJOCO_NU = 6;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
];
const NATIVE_GROUP_CHUNKS = [
    ",ur_dashboard_msgs,ur_msgs,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
