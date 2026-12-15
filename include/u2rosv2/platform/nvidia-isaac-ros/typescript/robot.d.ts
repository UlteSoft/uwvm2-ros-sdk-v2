/** Complete TypeScript declarations for uwrosv2/platform/nvidia-isaac-ros/robot. */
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
    PROFILE_ISAAC_ROS_3_1_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN: number;
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS: number;
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED: number;
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32: number;
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8: number;
    CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST: number;
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT: number;
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED: number;
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST: number;
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64: number;
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32: number;
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED: number;
    CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST: number;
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
    rank: number;
    dims: number;
    constructor(init?: { rank?: number; dims?: number });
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
    NITROS_GRAPH_UNCONFIGURED: number;
    NITROS_GRAPH_ACTIVE: number;
    NITROS_GPU_ZERO_COPY: number;
    VSLAM_TRACKING_OK: number;
    VSLAM_TRACKING_LOST: number;
    NVBLOX_ESDF_READY: number;
    APRILTAG_DETECTOR_ON: number;
    ISAAC_ROS_SUCCESS: number;
}>;
export class NitrosGraphConfigCmd {
    graphStateReq: number;
    zeroCopyGpuBit: number;
    poolSlotsCnt: number;
    cudaDeviceIdx: number;
    fpsTargetHz: number;
    constructor(init?: { graphStateReq?: number; zeroCopyGpuBit?: number; poolSlotsCnt?: number; cudaDeviceIdx?: number; fpsTargetHz?: number });
    static sample(): NitrosGraphConfigCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NitrosGraphConfigCmd | null;
}
export class VisualSlamPoseQueryCmd {
    trackingOpCode: number;
    imuFusionBit: number;
    initXMm: number;
    initYMm: number;
    initYawMrad: number;
    constructor(init?: { trackingOpCode?: number; imuFusionBit?: number; initXMm?: number; initYMm?: number; initYawMrad?: number });
    static sample(): VisualSlamPoseQueryCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): VisualSlamPoseQueryCmd | null;
}
export class NvbloxMeshSliceCmd {
    esdfSliceEnable: number;
    voxelSizeMm: number;
    sliceHeightMm: number;
    clearRadiusMm: number;
    meshRateHz: number;
    constructor(init?: { esdfSliceEnable?: number; voxelSizeMm?: number; sliceHeightMm?: number; clearRadiusMm?: number; meshRateHz?: number });
    static sample(): NvbloxMeshSliceCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NvbloxMeshSliceCmd | null;
}
export class NitrosPerfTelemetry {
    vslamStateCode: number;
    trackedFeatures: number;
    tensorHeightPx: number;
    tensorWidthPx: number;
    pipelineLatUs: number;
    constructor(init?: { vslamStateCode?: number; trackedFeatures?: number; tensorHeightPx?: number; tensorWidthPx?: number; pipelineLatUs?: number });
    static sample(): NitrosPerfTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): NitrosPerfTelemetry | null;
}
export class NitrosGraphLifecycleClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    activateNitrosPipeline(cmd: NitrosGraphConfigCmd, dst: Uint8Array): IoResult;
}
export class VisualSlamTrackingClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    runVisualSlamReset(cmd: VisualSlamPoseQueryCmd, dst: Uint8Array): IoResult;
}
export class NvbloxReconstructionClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    updateNvbloxEsdfSlice(cmd: NvbloxMeshSliceCmd, dst: Uint8Array): IoResult;
}
export class NitrosPerfTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeTensorAndSlamMetrics(cmd: NitrosPerfTelemetry, dst: Uint8Array): IoResult;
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
