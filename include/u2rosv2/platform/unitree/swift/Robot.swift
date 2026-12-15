// Complete unitree RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.unitree.v1"
public let wrosDefaultVersion: UInt32 = 131072
public let wrosDefaultProfileId: UInt32 = 3146355910
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 3
public let wrosOfficialRecordCount: UInt32 = 43
public let wrosOfficialConstantCount: UInt32 = 12
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_UNITREE_ROS2_2_0_0: UInt32 = 3146355910
public let WROS_WIRE_TYPE_UNITREE_GO_BMSSTATE: UInt32 = 1
public let WROS_WIRE_TYPE_UNITREE_GO_IMUSTATE: UInt32 = 2
public let WROS_WIRE_TYPE_UNITREE_GO_AUXFLOAT32: UInt32 = 3
public let WROS_CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES: Int32 = 1054
public let WROS_CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES: Int32 = 44
public let WROS_CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT: Int32 = 20
public let WROS_CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES: Int32 = 1987
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP: Int32 = 1001
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND: Int32 = 1002
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP: Int32 = 1004
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN: Int32 = 1005
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE: Int32 = 1008
public let WROS_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT: Int32 = 1009
public let WROS_CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT: Int32 = 20
public let WROS_CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT: Int32 = 8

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
public let wrosDomainDof: UInt32 = 20
public let wrosDomainControlHz: UInt32 = 1000
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 19
public let wrosMujocoNv: Int32 = 18
public let wrosMujocoNu: Int32 = 12
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "SportClient::Init"
public let UNITREE_SPORT_DAMP: Int32 = 1001
public let UNITREE_SPORT_BALANCE_STAND: Int32 = 1002
public let UNITREE_SPORT_STAND_UP: Int32 = 1004
public let UNITREE_SPORT_SIT: Int32 = 1009
public let UNITREE_SPORT_SPEED_LEVEL: Int32 = 1015
public let UNITREE_MOTOR_POS_STOP: Int32 = 21460000
public let UNITREE_VUI_GREEN: Int32 = 2
public let UNITREE_BMS_ACTIVE: Int32 = 1

@frozen public struct UnitreeSportModeCmd {
    public static let magic: Int32 = 1465000193
    public var sportApiId: Int32
    public var speedLevel: Int32
    public var vxMmS: Int32
    public var vyMmS: Int32
    public var vyawMradS: Int32
    public init(sportApiId: Int32, speedLevel: Int32, vxMmS: Int32, vyMmS: Int32, vyawMradS: Int32) {
        self.sportApiId = sportApiId
        self.speedLevel = speedLevel
        self.vxMmS = vxMmS
        self.vyMmS = vyMmS
        self.vyawMradS = vyawMradS
    }
    public static func sample() -> UnitreeSportModeCmd {
        return UnitreeSportModeCmd(sportApiId: 1004, speedLevel: 1, vxMmS: 800, vyMmS: 0, vyawMradS: 500)
    }
    public func validate() -> Bool {
        if sportApiId < 1001 || sportApiId > 1050 { return false }
        if speedLevel < -1 || speedLevel > 1 { return false }
        if vxMmS < -2500 || vxMmS > 3500 { return false }
        if vyMmS < -1500 || vyMmS > 1500 { return false }
        if vyawMradS < -4000 || vyawMradS > 4000 { return false }
        return true
    }
}

@frozen public struct UnitreeLowMotorCmd {
    public static let magic: Int32 = 1465000194
    public var motorIndex: Int32
    public var qMrad: Int32
    public var dqMradS: Int32
    public var tauMnm: Int32
    public var kpMilli: Int32
    public init(motorIndex: Int32, qMrad: Int32, dqMradS: Int32, tauMnm: Int32, kpMilli: Int32) {
        self.motorIndex = motorIndex
        self.qMrad = qMrad
        self.dqMradS = dqMradS
        self.tauMnm = tauMnm
        self.kpMilli = kpMilli
    }
    public static func sample() -> UnitreeLowMotorCmd {
        return UnitreeLowMotorCmd(motorIndex: 0, qMrad: 125, dqMradS: 600, tauMnm: 3200, kpMilli: 20000)
    }
    public func validate() -> Bool {
        if motorIndex < 0 || motorIndex > 19 { return false }
        if qMrad < -3142 || qMrad > 3142 { return false }
        if dqMradS < -12000 || dqMradS > 12000 { return false }
        if tauMnm < -45000 || tauMnm > 45000 { return false }
        if kpMilli < 0 || kpMilli > 200000 { return false }
        return true
    }
}

@frozen public struct UnitreeVuiAvoidCmd {
    public static let magic: Int32 = 1465000195
    public var vuiVolumeLvl: Int32
    public var ledBrightness: Int32
    public var ledColorCode: Int32
    public var avoidEnableBit: Int32
    public var radarFreqHz: Int32
    public init(vuiVolumeLvl: Int32, ledBrightness: Int32, ledColorCode: Int32, avoidEnableBit: Int32, radarFreqHz: Int32) {
        self.vuiVolumeLvl = vuiVolumeLvl
        self.ledBrightness = ledBrightness
        self.ledColorCode = ledColorCode
        self.avoidEnableBit = avoidEnableBit
        self.radarFreqHz = radarFreqHz
    }
    public static func sample() -> UnitreeVuiAvoidCmd {
        return UnitreeVuiAvoidCmd(vuiVolumeLvl: 6, ledBrightness: 8, ledColorCode: 2, avoidEnableBit: 1, radarFreqHz: 15)
    }
    public func validate() -> Bool {
        if vuiVolumeLvl < 0 || vuiVolumeLvl > 10 { return false }
        if ledBrightness < 0 || ledBrightness > 10 { return false }
        if ledColorCode < 0 || ledColorCode > 6 { return false }
        if avoidEnableBit < 0 || avoidEnableBit > 1 { return false }
        if radarFreqHz < 5 || radarFreqHz > 30 { return false }
        return true
    }
}

@frozen public struct UnitreeBmsSportTelemetry {
    public static let magic: Int32 = 1465000196
    public var bmsSocPct: Int32
    public var bmsCurrentMa: Int32
    public var bmsCycleCnt: Int32
    public var cellTempC: Int32
    public var tickMs: Int32
    public init(bmsSocPct: Int32, bmsCurrentMa: Int32, bmsCycleCnt: Int32, cellTempC: Int32, tickMs: Int32) {
        self.bmsSocPct = bmsSocPct
        self.bmsCurrentMa = bmsCurrentMa
        self.bmsCycleCnt = bmsCycleCnt
        self.cellTempC = cellTempC
        self.tickMs = tickMs
    }
    public static func sample() -> UnitreeBmsSportTelemetry {
        return UnitreeBmsSportTelemetry(bmsSocPct: 92, bmsCurrentMa: -4200, bmsCycleCnt: 38, cellTempC: 29, tickMs: 41347)
    }
    public func validate() -> Bool {
        if bmsSocPct < 0 || bmsSocPct > 100 { return false }
        if bmsCurrentMa < -60000 || bmsCurrentMa > 60000 { return false }
        if bmsCycleCnt < 0 || bmsCycleCnt > 5000 { return false }
        if cellTempC < -20 || cellTempC > 80 { return false }
        if tickMs < 0 || tickMs > 10000000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_unitree_sport_client_call_sport_api_command")
private func raw_wros_plat_unitree_sport_client_call_sport_api_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UnitreeSportClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func callSportApiCommand(_ cmd: UnitreeSportModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.sportApiId, cmd.speedLevel, cmd.vxMmS, cmd.vyMmS, cmd.vyawMradS)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_unitree_sport_client_call_sport_api_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func callSportApiCommand(_ cmd: UnitreeSportModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return callSportApiCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_unitree_low_level_motor_client_publish_low_cmd_motor")
private func raw_wros_plat_unitree_low_level_motor_client_publish_low_cmd_motor(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UnitreeLowLevelMotorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishLowCmdMotor(_ cmd: UnitreeLowMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.motorIndex, cmd.qMrad, cmd.dqMradS, cmd.tauMnm, cmd.kpMilli)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_unitree_low_level_motor_client_publish_low_cmd_motor(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishLowCmdMotor(_ cmd: UnitreeLowMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishLowCmdMotor(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_unitree_vui_obstacle_client_configure_vui_and_avoidance")
private func raw_wros_plat_unitree_vui_obstacle_client_configure_vui_and_avoidance(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UnitreeVuiObstacleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureVuiAndAvoidance(_ cmd: UnitreeVuiAvoidCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.vuiVolumeLvl, cmd.ledBrightness, cmd.ledColorCode, cmd.avoidEnableBit, cmd.radarFreqHz)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_unitree_vui_obstacle_client_configure_vui_and_avoidance(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureVuiAndAvoidance(_ cmd: UnitreeVuiAvoidCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureVuiAndAvoidance(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_unitree_bms_telemetry_client_decode_bms_and_sport_state")
private func raw_wros_plat_unitree_bms_telemetry_client_decode_bms_and_sport_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UnitreeBmsTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeBmsAndSportState(_ cmd: UnitreeBmsSportTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.bmsSocPct, cmd.bmsCurrentMa, cmd.bmsCycleCnt, cmd.cellTempC, cmd.tickMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_unitree_bms_telemetry_client_decode_bms_and_sport_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeBmsAndSportState(_ cmd: UnitreeBmsSportTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeBmsAndSportState(cmd, dst: dst, written: &wr)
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
