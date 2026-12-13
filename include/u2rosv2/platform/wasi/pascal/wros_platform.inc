{ WROS Pascal platform bridge for wasi (uwvm_ros_v2.platform_extension.wasi.v1) }
{ Default version: 256, profile: 127807053 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    FdNum: Integer;
    FiletypeCode: Integer;
    FdflagsMask: Integer;
    RightsBaseMask: Integer;
    NoinheritEnvBit: Integer;
  end;
  WasiFdReadWriteCmd = record
    FdNum: Integer;
    IoOpCode: Integer;
    IovLenBytes: Integer;
    SeekWhenceCode: Integer;
    SeekOffset: Integer;
  end;
  WasiClockPollSubCmd = record
    ClockId: Integer;
    TimeoutUs: Integer;
    PrecisionUs: Integer;
    AbsTimeBit: Integer;
    SubTagId: Integer;
  end;
  WasiFdStatTelemetry = record
    FsFiletypeCode: Integer;
    FsFlagsMask: Integer;
    BytesXferred: Integer;
    ErrnoCode: Integer;
    MonotonicTicksUs: Integer;
  end;
function wros_plat_dom_dof: LongWord; external;
function wros_plat_dom_control_hz: LongWord; external;
function wros_plat_verify_domain_workflow: Integer; external;
function wros_plat_has_first_native_method: Integer; external;
function wros_plat_mujoco_admit_target_mrad(angle_mrad: Integer): Integer; external;
function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s: Integer): Integer; external;
function wros_plat_mujoco_encode_driver_submit_32(seq_lo, dl_lo, dl_hi: Integer; angle_mrad: Integer; var out_b: WrosMujocoBuf; cap: Integer): Integer; external;
function wros_plat_mujoco_decode_driver_result_32(var frame: WrosMujocoBuf; flen: Integer; var status_lo, blen_lo, seq_lo: Integer): Integer; external;
function wros_plat_verify_mujoco_protocol: Integer; external;
{ Subsystem WasiCapabilityGrantClient.VerifyPreopenFdStat -> WasiRightsModeCmd (wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get) }
{ Subsystem WasiDescriptorIoClient.ExecuteBoundedFdIo -> WasiFdReadWriteCmd (wasi_snapshot_preview1::fd_read / fd_write / fd_seek) }
{ Subsystem WasiClockPollClient.SampleClockAndPoll -> WasiClockPollSubCmd (wasi_snapshot_preview1::clock_time_get / poll_oneoff) }
{ Subsystem WasiFdStatTelemetryClient.DecodeFdStatStruct -> WasiFdStatTelemetry (__wasi_fdstat_t) }
