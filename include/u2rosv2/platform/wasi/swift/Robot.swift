// Complete wasi RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
@_extern(c, "wros_plat_version")
public func wrosPlatformVersion() -> UInt32
@_extern(c, "wros_plat_profile")
public func wrosPlatformProfile() -> UInt32
@_extern(c, "wros_plat_agp_page_count")
public func wrosAgpPageCount(_ totalLen: UInt64, _ pageCap: UInt32) -> UInt64
@_extern(c, "wros_plat_recode_observation")
public func wrosRecodeObservation(_ src: UnsafeRawPointer, _ size: UInt,
    _ dst: UnsafeMutableRawPointer, _ capacity: UInt, _ reading: Int32, _ bits: UInt64) -> UInt
@_extern(c, "wros_plat_verify_robot")
public func wrosVerifyRobotClient() -> Int32
@_extern(c, "wros_plat_verify_agp")
public func wrosVerifyAgp() -> Int32
@_extern(c, "wros_plat_verify_parity")
public func wrosVerifyParity() -> Int32

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.wasi.v1"
public let wrosDefaultVersion: UInt32 = 256
public let wrosDefaultProfileId: UInt32 = 127807053
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 18
public let WROS_PROFILE_WASIP1_0_1_0: UInt32 = 127807053
public let WROS_WIRE_TYPE_WASI_FDSTAT_T: UInt32 = 1
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN: Int32 = 0
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE: Int32 = 1
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE: Int32 = 2
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY: Int32 = 3
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE: Int32 = 4
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM: Int32 = 5
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM: Int32 = 6
public let WROS_CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK: Int32 = 7
public let WROS_CONST_WASI_FDSTAT_T_FDFLAG_APPEND: Int32 = 1
public let WROS_CONST_WASI_FDSTAT_T_FDFLAG_DSYNC: Int32 = 2
public let WROS_CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK: Int32 = 4
public let WROS_CONST_WASI_FDSTAT_T_FDFLAG_RSYNC: Int32 = 8
public let WROS_CONST_WASI_FDSTAT_T_FDFLAG_SYNC: Int32 = 16

@_extern(c, "wros_plat_dom_dof")
public func wrosDomainDofQuery() -> UInt32
@_extern(c, "wros_plat_dom_control_hz")
public func wrosDomainControlHzQuery() -> UInt32
@_extern(c, "wros_plat_verify_domain_workflow")
public func wrosVerifyDomainWorkflow() -> Int32
@_extern(c, "wros_plat_has_first_native_method")
public func wrosHasFirstNativeMethod() -> Int32
@_extern(c, "wros_plat_has_native_method_n")
private func raw_wros_has_native_method_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_has_native_group_n")
private func raw_wros_has_native_group_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_mujoco_admit_target_mrad")
public func wrosMujocoAdmitTargetMrad(_ angleMrad: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_compute_pd_milli")
public func wrosMujocoComputePdMilli(_ targetMrad: Int32, _ qposMrad: Int32, _ qvelMradS: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_encode_driver_submit")
public func wrosMujocoEncodeDriverSubmit(_ seq: UInt64, _ deadlineNs: UInt64, _ angleMrad: Int32, _ out: UnsafeMutablePointer<UInt8>, _ cap: Int) -> Int
@_extern(c, "wros_plat_mujoco_decode_driver_result")
public func wrosMujocoDecodeDriverResult(_ frame: UnsafePointer<UInt8>, _ len: Int, _ statusOut: UnsafeMutablePointer<UInt64>, _ bodyLenOut: UnsafeMutablePointer<UInt64>, _ seqOut: UnsafeMutablePointer<UInt64>) -> Int32
@_extern(c, "wros_plat_verify_mujoco_protocol")
public func wrosVerifyMujocoProtocol() -> Int32
public func wrosHasNativeMethod(_ name: StaticString) -> Bool { raw_wros_has_native_method_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public func wrosHasNativeGroup(_ name: StaticString) -> Bool { raw_wros_has_native_group_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public let wrosDomainDof: UInt32 = 8
public let wrosDomainControlHz: UInt32 = 1000
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 28
public let wrosMujocoNv: Int32 = 27
public let wrosMujocoNu: Int32 = 21
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "wasi::args_get"
public let WASI_RIGHT_FD_READ: Int32 = 2
public let WASI_RIGHT_FD_SEEK: Int32 = 4
public let WASI_RIGHT_FD_WRITE: Int32 = 64
public let WASI_RIGHT_PATH_OPEN: Int32 = 8192
public let WASI_CLOCK_REALTIME: Int32 = 0
public let WASI_CLOCK_MONOTONIC: Int32 = 1
public let WASI_EVENT_CLOCK: Int32 = 0
public let WASI_ERRNO_SUCCESS: Int32 = 0

@frozen public struct WasiRightsModeCmd {
    public static let magic: Int32 = 1465000705
    public var fdNum: Int32
    public var filetypeCode: Int32
    public var fdflagsMask: Int32
    public var rightsBaseMask: Int32
    public var noinheritEnvBit: Int32
    public init(fdNum: Int32, filetypeCode: Int32, fdflagsMask: Int32, rightsBaseMask: Int32, noinheritEnvBit: Int32) {
        self.fdNum = fdNum
        self.filetypeCode = filetypeCode
        self.fdflagsMask = fdflagsMask
        self.rightsBaseMask = rightsBaseMask
        self.noinheritEnvBit = noinheritEnvBit
    }
    public static func sample() -> WasiRightsModeCmd {
        return WasiRightsModeCmd(fdNum: 3, filetypeCode: 3, fdflagsMask: 4, rightsBaseMask: 8198, noinheritEnvBit: 1)
    }
    public func validate() -> Bool {
        if fdNum < 0 || fdNum > 1024 { return false }
        if filetypeCode < 0 || filetypeCode > 7 { return false }
        if fdflagsMask < 0 || fdflagsMask > 31 { return false }
        if rightsBaseMask < 0 || rightsBaseMask > 65535 { return false }
        if noinheritEnvBit < 0 || noinheritEnvBit > 1 { return false }
        return true
    }
}

@frozen public struct WasiFdReadWriteCmd {
    public static let magic: Int32 = 1465000706
    public var fdNum: Int32
    public var ioOpCode: Int32
    public var iovLenBytes: Int32
    public var seekWhenceCode: Int32
    public var seekOffset: Int32
    public init(fdNum: Int32, ioOpCode: Int32, iovLenBytes: Int32, seekWhenceCode: Int32, seekOffset: Int32) {
        self.fdNum = fdNum
        self.ioOpCode = ioOpCode
        self.iovLenBytes = iovLenBytes
        self.seekWhenceCode = seekWhenceCode
        self.seekOffset = seekOffset
    }
    public static func sample() -> WasiFdReadWriteCmd {
        return WasiFdReadWriteCmd(fdNum: 1, ioOpCode: 1, iovLenBytes: 4096, seekWhenceCode: 0, seekOffset: 0)
    }
    public func validate() -> Bool {
        if fdNum < 0 || fdNum > 1024 { return false }
        if ioOpCode < 0 || ioOpCode > 3 { return false }
        if iovLenBytes < 0 || iovLenBytes > 1048576 { return false }
        if seekWhenceCode < 0 || seekWhenceCode > 2 { return false }
        if seekOffset < -1048576 || seekOffset > 1048576 { return false }
        return true
    }
}

@frozen public struct WasiClockPollSubCmd {
    public static let magic: Int32 = 1465000707
    public var clockId: Int32
    public var timeoutUs: Int32
    public var precisionUs: Int32
    public var absTimeBit: Int32
    public var subTagId: Int32
    public init(clockId: Int32, timeoutUs: Int32, precisionUs: Int32, absTimeBit: Int32, subTagId: Int32) {
        self.clockId = clockId
        self.timeoutUs = timeoutUs
        self.precisionUs = precisionUs
        self.absTimeBit = absTimeBit
        self.subTagId = subTagId
    }
    public static func sample() -> WasiClockPollSubCmd {
        return WasiClockPollSubCmd(clockId: 1, timeoutUs: 10000, precisionUs: 100, absTimeBit: 0, subTagId: 42)
    }
    public func validate() -> Bool {
        if clockId < 0 || clockId > 3 { return false }
        if timeoutUs < 1 || timeoutUs > 10000000 { return false }
        if precisionUs < 0 || precisionUs > 100000 { return false }
        if absTimeBit < 0 || absTimeBit > 1 { return false }
        if subTagId < 1 || subTagId > 99999 { return false }
        return true
    }
}

@frozen public struct WasiFdStatTelemetry {
    public static let magic: Int32 = 1465000708
    public var fsFiletypeCode: Int32
    public var fsFlagsMask: Int32
    public var bytesXferred: Int32
    public var errnoCode: Int32
    public var monotonicTicksUs: Int32
    public init(fsFiletypeCode: Int32, fsFlagsMask: Int32, bytesXferred: Int32, errnoCode: Int32, monotonicTicksUs: Int32) {
        self.fsFiletypeCode = fsFiletypeCode
        self.fsFlagsMask = fsFlagsMask
        self.bytesXferred = bytesXferred
        self.errnoCode = errnoCode
        self.monotonicTicksUs = monotonicTicksUs
    }
    public static func sample() -> WasiFdStatTelemetry {
        return WasiFdStatTelemetry(fsFiletypeCode: 4, fsFlagsMask: 4, bytesXferred: 4096, errnoCode: 0, monotonicTicksUs: 12500)
    }
    public func validate() -> Bool {
        if fsFiletypeCode < 0 || fsFiletypeCode > 7 { return false }
        if fsFlagsMask < 0 || fsFlagsMask > 31 { return false }
        if bytesXferred < 0 || bytesXferred > 10485760 { return false }
        if errnoCode < 0 || errnoCode > 76 { return false }
        if monotonicTicksUs < 0 || monotonicTicksUs > 10000000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_wasi_capability_grant_client_verify_preopen_fd_stat")
private func raw_wros_plat_wasi_capability_grant_client_verify_preopen_fd_stat(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WasiCapabilityGrantClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func verifyPreopenFdStat(_ cmd: WasiRightsModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.fdNum, cmd.filetypeCode, cmd.fdflagsMask, cmd.rightsBaseMask, cmd.noinheritEnvBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_wasi_capability_grant_client_verify_preopen_fd_stat(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func verifyPreopenFdStat(_ cmd: WasiRightsModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return verifyPreopenFdStat(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_wasi_descriptor_io_client_execute_bounded_fd_io")
private func raw_wros_plat_wasi_descriptor_io_client_execute_bounded_fd_io(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WasiDescriptorIoClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func executeBoundedFdIo(_ cmd: WasiFdReadWriteCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.fdNum, cmd.ioOpCode, cmd.iovLenBytes, cmd.seekWhenceCode, cmd.seekOffset)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_wasi_descriptor_io_client_execute_bounded_fd_io(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func executeBoundedFdIo(_ cmd: WasiFdReadWriteCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return executeBoundedFdIo(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_wasi_clock_poll_client_sample_clock_and_poll")
private func raw_wros_plat_wasi_clock_poll_client_sample_clock_and_poll(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WasiClockPollClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sampleClockAndPoll(_ cmd: WasiClockPollSubCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.clockId, cmd.timeoutUs, cmd.precisionUs, cmd.absTimeBit, cmd.subTagId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_wasi_clock_poll_client_sample_clock_and_poll(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sampleClockAndPoll(_ cmd: WasiClockPollSubCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sampleClockAndPoll(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_wasi_fd_stat_telemetry_client_decode_fd_stat_struct")
private func raw_wros_plat_wasi_fd_stat_telemetry_client_decode_fd_stat_struct(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WasiFdStatTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeFdStatStruct(_ cmd: WasiFdStatTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.fsFiletypeCode, cmd.fsFlagsMask, cmd.bytesXferred, cmd.errnoCode, cmd.monotonicTicksUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_wasi_fd_stat_telemetry_client_decode_fd_stat_struct(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeFdStatStruct(_ cmd: WasiFdStatTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeFdStatStruct(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_encode_at")
public func wros_plat_encode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_decode_at")
public func wros_plat_decode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_submit_at")
public func wros_plat_feedback_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_take_at")
public func wros_plat_feedback_take_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_submit_at")
public func wros_plat_command_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_result_at")
public func wros_plat_command_result_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
