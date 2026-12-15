/** Complete TypeScript declarations for uwrosv2/platform/nvidia-isaac-sim/robot. */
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
    PROFILE_ISAAC_SIM_4_2_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_ROSGRAPH_MSGS_CLOCK: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED: number;
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING: number;
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED: number;
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED: number;
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH: number;
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED: number;
    CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF: number;
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH: number;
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
    clock_sec: number;
    clock_nanosec: number;
    constructor(init?: { clock_sec?: number; clock_nanosec?: number });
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
    ISAAC_SIM_TIMELINE_STOP: number;
    ISAAC_SIM_TIMELINE_PLAY: number;
    ISAAC_SIM_TIMELINE_PAUSE: number;
    ISAAC_SIM_CTRL_POSITION: number;
    ISAAC_SIM_CTRL_VELOCITY: number;
    ISAAC_SIM_SENSOR_RGBD: number;
    ISAAC_SIM_PHYSX_GPU: number;
    ISAAC_SIM_STEP_OK: number;
}>;
export class IsaacSimStepModeCmd {
    timelineStateCode: number;
    physxGpuBit: number;
    physicsDtUs: number;
    substepsCnt: number;
    stepFramesCnt: number;
    constructor(init?: { timelineStateCode?: number; physxGpuBit?: number; physicsDtUs?: number; substepsCnt?: number; stepFramesCnt?: number });
    static sample(): IsaacSimStepModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): IsaacSimStepModeCmd | null;
}
export class IsaacSimArticulationCmd {
    driveModeCode: number;
    jointIndex: number;
    targetPosMrad: number;
    targetVelMradS: number;
    maxEffortMnm: number;
    constructor(init?: { driveModeCode?: number; jointIndex?: number; targetPosMrad?: number; targetVelMradS?: number; maxEffortMnm?: number });
    static sample(): IsaacSimArticulationCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): IsaacSimArticulationCmd | null;
}
export class IsaacSimSensorRigCmd {
    rtxLidarEnable: number;
    rgbdCameraEnable: number;
    renderWidthPx: number;
    renderHeightPx: number;
    publishFpsHz: number;
    constructor(init?: { rtxLidarEnable?: number; rgbdCameraEnable?: number; renderWidthPx?: number; renderHeightPx?: number; publishFpsHz?: number });
    static sample(): IsaacSimSensorRigCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): IsaacSimSensorRigCmd | null;
}
export class IsaacSimPhysicsTelemetry {
    timelineStateCode: number;
    simSec: number;
    simSubsecUs: number;
    physxStepUs: number;
    activeContacts: number;
    constructor(init?: { timelineStateCode?: number; simSec?: number; simSubsecUs?: number; physxStepUs?: number; activeContacts?: number });
    static sample(): IsaacSimPhysicsTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): IsaacSimPhysicsTelemetry | null;
}
export class IsaacSimTimelineClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    setSimulationTimeline(cmd: IsaacSimStepModeCmd, dst: Uint8Array): IoResult;
}
export class IsaacSimArticulationClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    commandArticulationJoints(cmd: IsaacSimArticulationCmd, dst: Uint8Array): IoResult;
}
export class IsaacSimSensorCaptureClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    configureRtxSensorRig(cmd: IsaacSimSensorRigCmd, dst: Uint8Array): IoResult;
}
export class IsaacSimPhysicsTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeSimClockTelemetry(cmd: IsaacSimPhysicsTelemetry, dst: Uint8Array): IoResult;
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
