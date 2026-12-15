// Complete limx RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.limx.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 1313700722
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_LIMXSDK_ROS2_1_0_0: UInt32 = 3293243281
public let WROS_PROFILE_LIMXSDK_1_0_0: UInt32 = 1313700722
public let WROS_WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT: UInt32 = 1
public let WROS_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO: Int32 = 0
public let WROS_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND: Int32 = 1
public let WROS_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK: Int32 = 2
public let WROS_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING: Int32 = 3
public let WROS_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK: Int32 = 0
public let WROS_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN: Int32 = 1
public let WROS_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR: Int32 = 2
public let WROS_CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF: Int32 = 6
public let WROS_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION: Int32 = 4
public let WROS_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL: Int32 = 3
public let WROS_CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF: Int32 = 31
public let WROS_CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF: Int32 = 8
public let WROS_CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ: Int32 = 500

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
public let wrosDomainDof: UInt32 = 12
public let wrosDomainControlHz: UInt32 = 1000
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 13
public let wrosMujocoNv: Int32 = 12
public let wrosMujocoNu: Int32 = 6
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "PointFoot::getInstance"
public let LIMX_MODE_IDLE: Int32 = 0
public let LIMX_MODE_STAND: Int32 = 1
public let LIMX_MODE_WALK: Int32 = 2
public let LIMX_MODE_DAMPING: Int32 = 3
public let LIMX_MOTOR_KP_ACTIVE: Int32 = 1
public let LIMX_PERCEPT_FLAT: Int32 = 0
public let LIMX_PERCEPT_STAIRS: Int32 = 1
public let LIMX_IMU_CALIB_OK: Int32 = 1

@frozen public struct LimxLocomotionModeCmd {
    public static let magic: Int32 = 1464996609
    public var locoModeCode: Int32
    public var perceptModeCode: Int32
    public var motorEnableBit: Int32
    public var standHeightMm: Int32
    public var watchdogMs: Int32
    public init(locoModeCode: Int32, perceptModeCode: Int32, motorEnableBit: Int32, standHeightMm: Int32, watchdogMs: Int32) {
        self.locoModeCode = locoModeCode
        self.perceptModeCode = perceptModeCode
        self.motorEnableBit = motorEnableBit
        self.standHeightMm = standHeightMm
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> LimxLocomotionModeCmd {
        return LimxLocomotionModeCmd(locoModeCode: 2, perceptModeCode: 1, motorEnableBit: 1, standHeightMm: 620, watchdogMs: 50)
    }
    public func validate() -> Bool {
        if locoModeCode < 0 || locoModeCode > 5 { return false }
        if perceptModeCode < 0 || perceptModeCode > 3 { return false }
        if motorEnableBit < 0 || motorEnableBit > 1 { return false }
        if standHeightMm < 350 || standHeightMm > 850 { return false }
        if watchdogMs < 5 || watchdogMs > 2000 { return false }
        return true
    }
}

@frozen public struct LimxPointFootMotorCmd {
    public static let magic: Int32 = 1464996610
    public var legSlotIdx: Int32
    public var motorIdx: Int32
    public var qDesMrad: Int32
    public var dqDesMradS: Int32
    public var tauFfMnm: Int32
    public init(legSlotIdx: Int32, motorIdx: Int32, qDesMrad: Int32, dqDesMradS: Int32, tauFfMnm: Int32) {
        self.legSlotIdx = legSlotIdx
        self.motorIdx = motorIdx
        self.qDesMrad = qDesMrad
        self.dqDesMradS = dqDesMradS
        self.tauFfMnm = tauFfMnm
    }
    public static func sample() -> LimxPointFootMotorCmd {
        return LimxPointFootMotorCmd(legSlotIdx: 0, motorIdx: 2, qDesMrad: -450, dqDesMradS: 800, tauFfMnm: 9500)
    }
    public func validate() -> Bool {
        if legSlotIdx < 0 || legSlotIdx > 1 { return false }
        if motorIdx < 0 || motorIdx > 11 { return false }
        if qDesMrad < -3142 || qDesMrad > 3142 { return false }
        if dqDesMradS < -12000 || dqDesMradS > 12000 { return false }
        if tauFfMnm < -80000 || tauFfMnm > 80000 { return false }
        return true
    }
}

@frozen public struct LimxSensorCalibCmd {
    public static let magic: Int32 = 1464996611
    public var calibActionCode: Int32
    public var heightGridHz: Int32
    public var imuRateHz: Int32
    public var frameWidthCells: Int32
    public var diagVerboseBit: Int32
    public init(calibActionCode: Int32, heightGridHz: Int32, imuRateHz: Int32, frameWidthCells: Int32, diagVerboseBit: Int32) {
        self.calibActionCode = calibActionCode
        self.heightGridHz = heightGridHz
        self.imuRateHz = imuRateHz
        self.frameWidthCells = frameWidthCells
        self.diagVerboseBit = diagVerboseBit
    }
    public static func sample() -> LimxSensorCalibCmd {
        return LimxSensorCalibCmd(calibActionCode: 1, heightGridHz: 30, imuRateHz: 500, frameWidthCells: 64, diagVerboseBit: 1)
    }
    public func validate() -> Bool {
        if calibActionCode < 0 || calibActionCode > 3 { return false }
        if heightGridHz < 5 || heightGridHz > 100 { return false }
        if imuRateHz < 100 || imuRateHz > 1000 { return false }
        if frameWidthCells < 8 || frameWidthCells > 256 { return false }
        if diagVerboseBit < 0 || diagVerboseBit > 1 { return false }
        return true
    }
}

@frozen public struct LimxDiagnosticTelemetry {
    public static let magic: Int32 = 1464996612
    public var locoModeCode: Int32
    public var estHeightMm: Int32
    public var imuPitchMrad: Int32
    public var battVoltageMv: Int32
    public var diagFaultMask: Int32
    public init(locoModeCode: Int32, estHeightMm: Int32, imuPitchMrad: Int32, battVoltageMv: Int32, diagFaultMask: Int32) {
        self.locoModeCode = locoModeCode
        self.estHeightMm = estHeightMm
        self.imuPitchMrad = imuPitchMrad
        self.battVoltageMv = battVoltageMv
        self.diagFaultMask = diagFaultMask
    }
    public static func sample() -> LimxDiagnosticTelemetry {
        return LimxDiagnosticTelemetry(locoModeCode: 2, estHeightMm: 615, imuPitchMrad: 10, battVoltageMv: 50400, diagFaultMask: 0)
    }
    public func validate() -> Bool {
        if locoModeCode < 0 || locoModeCode > 5 { return false }
        if estHeightMm < 0 || estHeightMm > 1200 { return false }
        if imuPitchMrad < -1570 || imuPitchMrad > 1570 { return false }
        if battVoltageMv < 36000 || battVoltageMv > 58800 { return false }
        if diagFaultMask < 0 || diagFaultMask > 255 { return false }
        return true
    }
}

@_extern(c, "wros_plat_limx_stand_lifecycle_client_switch_locomotion_mode")
private func raw_wros_plat_limx_stand_lifecycle_client_switch_locomotion_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct LimxStandLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func switchLocomotionMode(_ cmd: LimxLocomotionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.locoModeCode, cmd.perceptModeCode, cmd.motorEnableBit, cmd.standHeightMm, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_limx_stand_lifecycle_client_switch_locomotion_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func switchLocomotionMode(_ cmd: LimxLocomotionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return switchLocomotionMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_limx_low_level_motor_client_publish_robot_cmd")
private func raw_wros_plat_limx_low_level_motor_client_publish_robot_cmd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct LimxLowLevelMotorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishRobotCmd(_ cmd: LimxPointFootMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.legSlotIdx, cmd.motorIdx, cmd.qDesMrad, cmd.dqDesMradS, cmd.tauFfMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_limx_low_level_motor_client_publish_robot_cmd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishRobotCmd(_ cmd: LimxPointFootMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishRobotCmd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_limx_imu_calibration_client_trigger_perception_and_calib")
private func raw_wros_plat_limx_imu_calibration_client_trigger_perception_and_calib(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct LimxImuCalibrationClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func triggerPerceptionAndCalib(_ cmd: LimxSensorCalibCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.calibActionCode, cmd.heightGridHz, cmd.imuRateHz, cmd.frameWidthCells, cmd.diagVerboseBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_limx_imu_calibration_client_trigger_perception_and_calib(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func triggerPerceptionAndCalib(_ cmd: LimxSensorCalibCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return triggerPerceptionAndCalib(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_limx_diagnostic_telemetry_client_decode_height_and_diag")
private func raw_wros_plat_limx_diagnostic_telemetry_client_decode_height_and_diag(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct LimxDiagnosticTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeHeightAndDiag(_ cmd: LimxDiagnosticTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.locoModeCode, cmd.estHeightMm, cmd.imuPitchMrad, cmd.battVoltageMv, cmd.diagFaultMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_limx_diagnostic_telemetry_client_decode_height_and_diag(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeHeightAndDiag(_ cmd: LimxDiagnosticTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeHeightAndDiag(cmd, dst: dst, written: &wr)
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
