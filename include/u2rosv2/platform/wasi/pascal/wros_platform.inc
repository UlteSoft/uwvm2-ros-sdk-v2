{ WROS Pascal platform bridge for wasi (uwvm_ros_v2.platform_extension.wasi.v1) }
{ Default version: 256, profile: 127807053 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: WASI Snapshot Preview 1 Capability-Safe System SDK (8 DOF @ 1000 Hz) }
{ Official native_method[0]: wasi::args_get; MuJoCo: humanoid.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 28;
  WrosMujocoNv = 27;
  WrosMujocoNu = 21;
  WrosMujocoDirectSteps = 128;
  WasiRightFdRead = 2;
  WasiRightFdSeek = 4;
  WasiRightFdWrite = 64;
  WasiRightPathOpen = 8192;
  WasiClockRealtime = 0;
  WasiClockMonotonic = 1;
  WasiEventClock = 0;
  WasiErrnoSuccess = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  WasiRightsModeCmd = record
    FdNum: LongInt;
    FiletypeCode: LongInt;
    FdflagsMask: LongInt;
    RightsBaseMask: LongInt;
    NoinheritEnvBit: LongInt;
  end;
  WasiFdReadWriteCmd = record
    FdNum: LongInt;
    IoOpCode: LongInt;
    IovLenBytes: LongInt;
    SeekWhenceCode: LongInt;
    SeekOffset: LongInt;
  end;
  WasiClockPollSubCmd = record
    ClockId: LongInt;
    TimeoutUs: LongInt;
    PrecisionUs: LongInt;
    AbsTimeBit: LongInt;
    SubTagId: LongInt;
  end;
  WasiFdStatTelemetry = record
    FsFiletypeCode: LongInt;
    FsFlagsMask: LongInt;
    BytesXferred: LongInt;
    ErrnoCode: LongInt;
    MonotonicTicksUs: LongInt;
  end;
function wros_plat_dom_dof: LongWord; external;
function wros_plat_dom_control_hz: LongWord; external;
function wros_plat_verify_domain_workflow: Integer; external;
function wros_plat_has_native_method_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;
function wros_plat_has_native_group_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;
function wros_plat_has_first_native_method: Integer; external;
function wros_plat_mujoco_admit_target_mrad(angle_mrad: Integer): Integer; external;
function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s: Integer): Integer; external;
function wros_plat_mujoco_encode_driver_submit_32(seq_lo, dl_lo, dl_hi: Integer; angle_mrad: Integer; var out_b: WrosMujocoBuf; cap: Integer): Integer; external;
function wros_plat_mujoco_decode_driver_result_32(var frame: WrosMujocoBuf; flen: Integer; var status_lo, blen_lo, seq_lo: Integer): Integer; external;
function wros_plat_verify_mujoco_protocol: Integer; external;
{ Subsystem WasiCapabilityGrantClient.VerifyPreopenFdStat -> WasiRightsModeCmd (wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get) }
function WasiCapabilityGrantClient_VerifyPreopenFdStat(cap, seq: QWord; var fields: WasiRightsModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_wasi_capability_grant_client_verify_preopen_fd_stat';
{ Subsystem WasiDescriptorIoClient.ExecuteBoundedFdIo -> WasiFdReadWriteCmd (wasi_snapshot_preview1::fd_read / fd_write / fd_seek) }
function WasiDescriptorIoClient_ExecuteBoundedFdIo(cap, seq: QWord; var fields: WasiFdReadWriteCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_wasi_descriptor_io_client_execute_bounded_fd_io';
{ Subsystem WasiClockPollClient.SampleClockAndPoll -> WasiClockPollSubCmd (wasi_snapshot_preview1::clock_time_get / poll_oneoff) }
function WasiClockPollClient_SampleClockAndPoll(cap, seq: QWord; var fields: WasiClockPollSubCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_wasi_clock_poll_client_sample_clock_and_poll';
{ Subsystem WasiFdStatTelemetryClient.DecodeFdStatStruct -> WasiFdStatTelemetry (__wasi_fdstat_t) }
function WasiFdStatTelemetryClient_DecodeFdStatStruct(cap, seq: QWord; var fields: WasiFdStatTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_wasi_fd_stat_telemetry_client_decode_fd_stat_struct';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
