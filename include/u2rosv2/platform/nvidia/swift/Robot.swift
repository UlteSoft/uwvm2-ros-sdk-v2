// Complete nvidia RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.nvidia.v1"
public let wrosDefaultVersion: UInt32 = 196864
public let wrosDefaultProfileId: UInt32 = 4155559655
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 19
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_ISAAC_NOVA_3_1_0: UInt32 = 4155559655
public let WROS_WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS: UInt32 = 1
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED: Int32 = 1
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY: Int32 = 2
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT: Int32 = 0
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT: Int32 = 1
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL: Int32 = 0
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN: Int32 = 1
public let WROS_CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS: Int32 = 2
public let WROS_CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS: Int32 = 1
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT: Int32 = 2
public let WROS_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER: Int32 = 3
public let WROS_CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS: Int32 = 0
public let WROS_CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP: Int32 = 1
public let WROS_CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF: Int32 = 2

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
public let wrosDomainDof: UInt32 = 4
public let wrosDomainControlHz: UInt32 = 100
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 15
public let wrosMujocoNv: Int32 = 14
public let wrosMujocoNu: Int32 = 8
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "NovaNode::OnConfigure"
public let NOVA_STATE_UNCONFIGURED: Int32 = 1
public let NOVA_STATE_ACTIVE: Int32 = 3
public let NOVA_NAV_TELEOP: Int32 = 1
public let NOVA_NAV_AUTONOMOUS: Int32 = 2
public let NOVA_HAWK_SYNC_ON: Int32 = 1
public let NOVA_LIDAR_XT32: Int32 = 2
public let NOVA_CORRELATE_OK: Int32 = 0
public let NOVA_FAULT_NONE: Int32 = 0

@frozen public struct NovaLifecycleModeCmd {
    public static let magic: Int32 = 1464996865
    public var lifecycleReqCode: Int32
    public var navModeCode: Int32
    public var rmpDriveEnable: Int32
    public var sensorRigMask: Int32
    public var watchdogMs: Int32
    public init(lifecycleReqCode: Int32, navModeCode: Int32, rmpDriveEnable: Int32, sensorRigMask: Int32, watchdogMs: Int32) {
        self.lifecycleReqCode = lifecycleReqCode
        self.navModeCode = navModeCode
        self.rmpDriveEnable = rmpDriveEnable
        self.sensorRigMask = sensorRigMask
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> NovaLifecycleModeCmd {
        return NovaLifecycleModeCmd(lifecycleReqCode: 3, navModeCode: 2, rmpDriveEnable: 1, sensorRigMask: 15, watchdogMs: 200)
    }
    public func validate() -> Bool {
        if lifecycleReqCode < 1 || lifecycleReqCode > 4 { return false }
        if navModeCode < 0 || navModeCode > 3 { return false }
        if rmpDriveEnable < 0 || rmpDriveEnable > 1 { return false }
        if sensorRigMask < 0 || sensorRigMask > 63 { return false }
        if watchdogMs < 20 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct NovaChassisNavCmd {
    public static let magic: Int32 = 1464996866
    public var cmdPriorityCode: Int32
    public var vxMmS: Int32
    public var vyMmS: Int32
    public var wzMradS: Int32
    public var wheelLimitRpm: Int32
    public init(cmdPriorityCode: Int32, vxMmS: Int32, vyMmS: Int32, wzMradS: Int32, wheelLimitRpm: Int32) {
        self.cmdPriorityCode = cmdPriorityCode
        self.vxMmS = vxMmS
        self.vyMmS = vyMmS
        self.wzMradS = wzMradS
        self.wheelLimitRpm = wheelLimitRpm
    }
    public static func sample() -> NovaChassisNavCmd {
        return NovaChassisNavCmd(cmdPriorityCode: 2, vxMmS: 1100, vyMmS: 0, wzMradS: 350, wheelLimitRpm: 180)
    }
    public func validate() -> Bool {
        if cmdPriorityCode < 0 || cmdPriorityCode > 4 { return false }
        if vxMmS < -2000 || vxMmS > 2000 { return false }
        if vyMmS < -500 || vyMmS > 500 { return false }
        if wzMradS < -2500 || wzMradS > 2500 { return false }
        if wheelLimitRpm < 10 || wheelLimitRpm > 400 { return false }
        return true
    }
}

@frozen public struct NovaSensorSyncCmd {
    public static let magic: Int32 = 1464996867
    public var syncEnableBit: Int32
    public var hawkFpsHz: Int32
    public var lidarHz: Int32
    public var ptpOffsetUs: Int32
    public var exposureUs: Int32
    public init(syncEnableBit: Int32, hawkFpsHz: Int32, lidarHz: Int32, ptpOffsetUs: Int32, exposureUs: Int32) {
        self.syncEnableBit = syncEnableBit
        self.hawkFpsHz = hawkFpsHz
        self.lidarHz = lidarHz
        self.ptpOffsetUs = ptpOffsetUs
        self.exposureUs = exposureUs
    }
    public static func sample() -> NovaSensorSyncCmd {
        return NovaSensorSyncCmd(syncEnableBit: 1, hawkFpsHz: 30, lidarHz: 10, ptpOffsetUs: 12, exposureUs: 8500)
    }
    public func validate() -> Bool {
        if syncEnableBit < 0 || syncEnableBit > 1 { return false }
        if hawkFpsHz < 10 || hawkFpsHz > 60 { return false }
        if lidarHz < 5 || lidarHz > 20 { return false }
        if ptpOffsetUs < -1000 || ptpOffsetUs > 1000 { return false }
        if exposureUs < 100 || exposureUs > 30000 { return false }
        return true
    }
}

@frozen public struct NovaHealthTelemetry {
    public static let magic: Int32 = 1464996868
    public var platformStateCode: Int32
    public var leftTicksDelta: Int32
    public var rightTicksDelta: Int32
    public var correlateErrUs: Int32
    public var orinTempMc: Int32
    public init(platformStateCode: Int32, leftTicksDelta: Int32, rightTicksDelta: Int32, correlateErrUs: Int32, orinTempMc: Int32) {
        self.platformStateCode = platformStateCode
        self.leftTicksDelta = leftTicksDelta
        self.rightTicksDelta = rightTicksDelta
        self.correlateErrUs = correlateErrUs
        self.orinTempMc = orinTempMc
    }
    public static func sample() -> NovaHealthTelemetry {
        return NovaHealthTelemetry(platformStateCode: 3, leftTicksDelta: 2048, rightTicksDelta: 2052, correlateErrUs: 45, orinTempMc: 54200)
    }
    public func validate() -> Bool {
        if platformStateCode < 1 || platformStateCode > 4 { return false }
        if leftTicksDelta < -100000 || leftTicksDelta > 100000 { return false }
        if rightTicksDelta < -100000 || rightTicksDelta > 100000 { return false }
        if correlateErrUs < 0 || correlateErrUs > 5000 { return false }
        if orinTempMc < 0 || orinTempMc > 95000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_nova_system_lifecycle_client_activate_nova_manager")
private func raw_wros_plat_nova_system_lifecycle_client_activate_nova_manager(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NovaSystemLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func activateNovaManager(_ cmd: NovaLifecycleModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.lifecycleReqCode, cmd.navModeCode, cmd.rmpDriveEnable, cmd.sensorRigMask, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nova_system_lifecycle_client_activate_nova_manager(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func activateNovaManager(_ cmd: NovaLifecycleModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return activateNovaManager(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_nova_odometry_nav_client_send_carter_twist_command")
private func raw_wros_plat_nova_odometry_nav_client_send_carter_twist_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NovaOdometryNavClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendCarterTwistCommand(_ cmd: NovaChassisNavCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.cmdPriorityCode, cmd.vxMmS, cmd.vyMmS, cmd.wzMradS, cmd.wheelLimitRpm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nova_odometry_nav_client_send_carter_twist_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendCarterTwistCommand(_ cmd: NovaChassisNavCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendCarterTwistCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync")
private func raw_wros_plat_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NovaHawkSensorSyncClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureHawkPtpSync(_ cmd: NovaSensorSyncCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.syncEnableBit, cmd.hawkFpsHz, cmd.lidarHz, cmd.ptpOffsetUs, cmd.exposureUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureHawkPtpSync(_ cmd: NovaSensorSyncCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureHawkPtpSync(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_nova_health_telemetry_client_decode_encoder_ticks")
private func raw_wros_plat_nova_health_telemetry_client_decode_encoder_ticks(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NovaHealthTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeEncoderTicks(_ cmd: NovaHealthTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.platformStateCode, cmd.leftTicksDelta, cmd.rightTicksDelta, cmd.correlateErrUs, cmd.orinTempMc)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nova_health_telemetry_client_decode_encoder_ticks(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeEncoderTicks(_ cmd: NovaHealthTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeEncoderTicks(cmd, dst: dst, written: &wr)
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
