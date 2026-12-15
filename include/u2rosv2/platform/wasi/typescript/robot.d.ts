/** Complete TypeScript declarations for uwrosv2/platform/wasi/robot. */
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
    PROFILE_WASIP1_0_1_0: number;
}>;
export const WireTypes: Readonly<{
    WIRE_TYPE_WASI_FDSTAT_T: number;
}>;
export const OfficialConstants: Readonly<{
    CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN: number;
    CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE: number;
    CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE: number;
    CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY: number;
    CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE: number;
    CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM: number;
    CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM: number;
    CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK: number;
    CONST_WASI_FDSTAT_T_FDFLAG_APPEND: number;
    CONST_WASI_FDSTAT_T_FDFLAG_DSYNC: number;
    CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK: number;
    CONST_WASI_FDSTAT_T_FDFLAG_RSYNC: number;
    CONST_WASI_FDSTAT_T_FDFLAG_SYNC: number;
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
    fs_filetype: number;
    fs_flags: number;
    fs_rights_base: bigint;
    fs_rights_inheriting: bigint;
    constructor(init?: { fs_filetype?: number; fs_flags?: number; fs_rights_base?: bigint; fs_rights_inheriting?: bigint });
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
    WASI_RIGHT_FD_READ: number;
    WASI_RIGHT_FD_SEEK: number;
    WASI_RIGHT_FD_WRITE: number;
    WASI_RIGHT_PATH_OPEN: number;
    WASI_CLOCK_REALTIME: number;
    WASI_CLOCK_MONOTONIC: number;
    WASI_EVENT_CLOCK: number;
    WASI_ERRNO_SUCCESS: number;
}>;
export class WasiRightsModeCmd {
    fdNum: number;
    filetypeCode: number;
    fdflagsMask: number;
    rightsBaseMask: number;
    noinheritEnvBit: number;
    constructor(init?: { fdNum?: number; filetypeCode?: number; fdflagsMask?: number; rightsBaseMask?: number; noinheritEnvBit?: number });
    static sample(): WasiRightsModeCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WasiRightsModeCmd | null;
}
export class WasiFdReadWriteCmd {
    fdNum: number;
    ioOpCode: number;
    iovLenBytes: number;
    seekWhenceCode: number;
    seekOffset: number;
    constructor(init?: { fdNum?: number; ioOpCode?: number; iovLenBytes?: number; seekWhenceCode?: number; seekOffset?: number });
    static sample(): WasiFdReadWriteCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WasiFdReadWriteCmd | null;
}
export class WasiClockPollSubCmd {
    clockId: number;
    timeoutUs: number;
    precisionUs: number;
    absTimeBit: number;
    subTagId: number;
    constructor(init?: { clockId?: number; timeoutUs?: number; precisionUs?: number; absTimeBit?: number; subTagId?: number });
    static sample(): WasiClockPollSubCmd;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WasiClockPollSubCmd | null;
}
export class WasiFdStatTelemetry {
    fsFiletypeCode: number;
    fsFlagsMask: number;
    bytesXferred: number;
    errnoCode: number;
    monotonicTicksUs: number;
    constructor(init?: { fsFiletypeCode?: number; fsFlagsMask?: number; bytesXferred?: number; errnoCode?: number; monotonicTicksUs?: number });
    static sample(): WasiFdStatTelemetry;
    validate(): boolean;
    encode(out: Uint8Array): number;
    static decode(data: Uint8Array): WasiFdStatTelemetry | null;
}
export class WasiCapabilityGrantClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    verifyPreopenFdStat(cmd: WasiRightsModeCmd, dst: Uint8Array): IoResult;
}
export class WasiDescriptorIoClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    executeBoundedFdIo(cmd: WasiFdReadWriteCmd, dst: Uint8Array): IoResult;
}
export class WasiClockPollClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    sampleClockAndPoll(cmd: WasiClockPollSubCmd, dst: Uint8Array): IoResult;
}
export class WasiFdStatTelemetryClient {
    client: RobotClient;
    nextSeq: bigint;
    constructor(client: RobotClient);
    getNextSeq(): bigint;
    decodeFdStatStruct(cmd: WasiFdStatTelemetry, dst: Uint8Array): IoResult;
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
