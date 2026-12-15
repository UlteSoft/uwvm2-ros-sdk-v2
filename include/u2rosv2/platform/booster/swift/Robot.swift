// Complete booster RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.booster.v1"
public let wrosDefaultVersion: UInt32 = 0
public let wrosDefaultProfileId: UInt32 = 1381128135
public let wrosProfileCount: UInt32 = 3
public let wrosWireTypeCount: UInt32 = 44
public let wrosOfficialRecordCount: UInt32 = 44
public let wrosOfficialConstantCount: UInt32 = 22
public let wrosRouteCount: UInt32 = 256
public let wrosFeedbackRouteCount: UInt32 = 77
public let wrosCommandRouteCount: UInt32 = 179
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_DDS_0_1_0: UInt32 = 2156572553
public let WROS_PROFILE_ROBOCUP_0_0_0: UInt32 = 3719475107
public let WROS_PROFILE_ROS2_0_0_0: UInt32 = 1381128135
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER: UInt32 = 133884411
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: UInt32 = 232456162
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG: UInt32 = 921379441
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE: UInt32 = 1212298560
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: UInt32 = 1264000006
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND: UInt32 = 1328383740
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: UInt32 = 1403995258
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: UInt32 = 1505041768
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG: UInt32 = 1539807115
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE: UInt32 = 1566055396
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: UInt32 = 1571244019
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD: UInt32 = 1574650312
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE: UInt32 = 1590628540
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_IMU: UInt32 = 1719955074
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD: UInt32 = 1741710169
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG: UInt32 = 1759816953
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID: UInt32 = 1794595277
public let WROS_WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: UInt32 = 1872740098
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS: UInt32 = 1896550415
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE: UInt32 = 1912194301
public let WROS_WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: UInt32 = 1939916691
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS: UInt32 = 2035415419
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: UInt32 = 2356305858
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST: UInt32 = 2423911084
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: UInt32 = 2430634955
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG: UInt32 = 2625770875
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: UInt32 = 2818941008
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST: UInt32 = 2949663358
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG: UInt32 = 3202059037
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE: UInt32 = 3345205692
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM: UInt32 = 3398891788
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: UInt32 = 3512663715
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: UInt32 = 3617021779
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE: UInt32 = 3714408117
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: UInt32 = 3741478445
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE: UInt32 = 3785134926
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE: UInt32 = 3951959874
public let WROS_WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG: UInt32 = 4207518768
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK: Int32 = 1
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END: Int32 = 1
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START: Int32 = 1
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP: Int32 = 1
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN: Int32 = 2
public let WROS_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING: Int32 = 1
public let WROS_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP: Int32 = 3
public let WROS_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL: Int32 = 0
public let WROS_CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL: Int32 = 1
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: Int32 = 7
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: Int32 = 8
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: Int32 = 3
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: Int32 = 5
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: Int32 = 1
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: Int32 = 4
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: Int32 = 6
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: Int32 = 2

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
public let wrosDomainDof: UInt32 = 23
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 30
public let wrosMujocoNv: Int32 = 29
public let wrosMujocoNu: Int32 = 23
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "B1LocoClient::Init"
public let BOOSTER_MODE_DAMPING: Int32 = 0
public let BOOSTER_MODE_PREPARE: Int32 = 1
public let BOOSTER_MODE_WALKING: Int32 = 2
public let BOOSTER_MODE_CUSTOM: Int32 = 3
public let BOOSTER_HAND_LEFT: Int32 = 0
public let BOOSTER_HAND_RIGHT: Int32 = 1
public let BOOSTER_LED_READY: Int32 = 2
public let BOOSTER_SUBTITLE_EN: Int32 = 1

@frozen public struct BoosterLocoModeCmd {
    public static let magic: Int32 = 1464992769
    public var locoModeCode: Int32
    public var prepareHeightMm: Int32
    public var gaitEnableBit: Int32
    public var recoverTriggerBit: Int32
    public var apiTokenId: Int32
    public init(locoModeCode: Int32, prepareHeightMm: Int32, gaitEnableBit: Int32, recoverTriggerBit: Int32, apiTokenId: Int32) {
        self.locoModeCode = locoModeCode
        self.prepareHeightMm = prepareHeightMm
        self.gaitEnableBit = gaitEnableBit
        self.recoverTriggerBit = recoverTriggerBit
        self.apiTokenId = apiTokenId
    }
    public static func sample() -> BoosterLocoModeCmd {
        return BoosterLocoModeCmd(locoModeCode: 2, prepareHeightMm: 680, gaitEnableBit: 1, recoverTriggerBit: 0, apiTokenId: 2001)
    }
    public func validate() -> Bool {
        if locoModeCode < 0 || locoModeCode > 5 { return false }
        if prepareHeightMm < 200 || prepareHeightMm > 900 { return false }
        if gaitEnableBit < 0 || gaitEnableBit > 1 { return false }
        if recoverTriggerBit < 0 || recoverTriggerBit > 1 { return false }
        if apiTokenId < 1000 || apiTokenId > 9999 { return false }
        return true
    }
}

@frozen public struct BoosterLowMotorCmd {
    public static let magic: Int32 = 1464992770
    public var motorSlotIdx: Int32
    public var posQMrad: Int32
    public var velDqMradS: Int32
    public var kpGainMilli: Int32
    public var kdGainMilli: Int32
    public init(motorSlotIdx: Int32, posQMrad: Int32, velDqMradS: Int32, kpGainMilli: Int32, kdGainMilli: Int32) {
        self.motorSlotIdx = motorSlotIdx
        self.posQMrad = posQMrad
        self.velDqMradS = velDqMradS
        self.kpGainMilli = kpGainMilli
        self.kdGainMilli = kdGainMilli
    }
    public static func sample() -> BoosterLowMotorCmd {
        return BoosterLowMotorCmd(motorSlotIdx: 4, posQMrad: 350, velDqMradS: 900, kpGainMilli: 45000, kdGainMilli: 2500)
    }
    public func validate() -> Bool {
        if motorSlotIdx < 0 || motorSlotIdx > 22 { return false }
        if posQMrad < -3142 || posQMrad > 3142 { return false }
        if velDqMradS < -8000 || velDqMradS > 8000 { return false }
        if kpGainMilli < 0 || kpGainMilli > 500000 { return false }
        if kdGainMilli < 0 || kdGainMilli > 50000 { return false }
        return true
    }
}

@frozen public struct BoosterHeadHandAuxCmd {
    public static let magic: Int32 = 1464992771
    public var handSideCode: Int32
    public var headPitchMrad: Int32
    public var headYawMrad: Int32
    public var handClosePermille: Int32
    public var ledPatternCode: Int32
    public init(handSideCode: Int32, headPitchMrad: Int32, headYawMrad: Int32, handClosePermille: Int32, ledPatternCode: Int32) {
        self.handSideCode = handSideCode
        self.headPitchMrad = headPitchMrad
        self.headYawMrad = headYawMrad
        self.handClosePermille = handClosePermille
        self.ledPatternCode = ledPatternCode
    }
    public static func sample() -> BoosterHeadHandAuxCmd {
        return BoosterHeadHandAuxCmd(handSideCode: 0, headPitchMrad: 150, headYawMrad: -100, handClosePermille: 500, ledPatternCode: 2)
    }
    public func validate() -> Bool {
        if handSideCode < 0 || handSideCode > 1 { return false }
        if headPitchMrad < -600 || headPitchMrad > 600 { return false }
        if headYawMrad < -1200 || headYawMrad > 1200 { return false }
        if handClosePermille < 0 || handClosePermille > 1000 { return false }
        if ledPatternCode < 0 || ledPatternCode > 7 { return false }
        return true
    }
}

@frozen public struct BoosterDiagTelemetry {
    public static let magic: Int32 = 1464992772
    public var locoModeCode: Int32
    public var imuPitchMrad: Int32
    public var bodyVxMmS: Int32
    public var battSocPct: Int32
    public var tempMaxMc: Int32
    public init(locoModeCode: Int32, imuPitchMrad: Int32, bodyVxMmS: Int32, battSocPct: Int32, tempMaxMc: Int32) {
        self.locoModeCode = locoModeCode
        self.imuPitchMrad = imuPitchMrad
        self.bodyVxMmS = bodyVxMmS
        self.battSocPct = battSocPct
        self.tempMaxMc = tempMaxMc
    }
    public static func sample() -> BoosterDiagTelemetry {
        return BoosterDiagTelemetry(locoModeCode: 2, imuPitchMrad: 12, bodyVxMmS: 800, battSocPct: 89, tempMaxMc: 41200)
    }
    public func validate() -> Bool {
        if locoModeCode < 0 || locoModeCode > 5 { return false }
        if imuPitchMrad < -1570 || imuPitchMrad > 1570 { return false }
        if bodyVxMmS < -2000 || bodyVxMmS > 2500 { return false }
        if battSocPct < 0 || battSocPct > 100 { return false }
        if tempMaxMc < -10000 || tempMaxMc > 95000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_booster_loco_mode_client_change_locomotion_mode")
private func raw_wros_plat_booster_loco_mode_client_change_locomotion_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct BoosterLocoModeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func changeLocomotionMode(_ cmd: BoosterLocoModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.locoModeCode, cmd.prepareHeightMm, cmd.gaitEnableBit, cmd.recoverTriggerBit, cmd.apiTokenId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_booster_loco_mode_client_change_locomotion_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func changeLocomotionMode(_ cmd: BoosterLocoModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return changeLocomotionMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_booster_low_motor_client_publish_low_level_motor_cmd")
private func raw_wros_plat_booster_low_motor_client_publish_low_level_motor_cmd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct BoosterLowMotorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishLowLevelMotorCmd(_ cmd: BoosterLowMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.motorSlotIdx, cmd.posQMrad, cmd.velDqMradS, cmd.kpGainMilli, cmd.kdGainMilli)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_booster_low_motor_client_publish_low_level_motor_cmd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishLowLevelMotorCmd(_ cmd: BoosterLowMotorCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishLowLevelMotorCmd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand")
private func raw_wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct BoosterHeadHandAuxClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func rotateHeadAndControlHand(_ cmd: BoosterHeadHandAuxCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.handSideCode, cmd.headPitchMrad, cmd.headYawMrad, cmd.handClosePermille, cmd.ledPatternCode)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func rotateHeadAndControlHand(_ cmd: BoosterHeadHandAuxCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return rotateHeadAndControlHand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag")
private func raw_wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct BoosterDiagTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeImuAndMotorDiag(_ cmd: BoosterDiagTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.locoModeCode, cmd.imuPitchMrad, cmd.bodyVxMmS, cmd.battSocPct, cmd.tempMaxMc)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeImuAndMotorDiag(_ cmd: BoosterDiagTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeImuAndMotorDiag(cmd, dst: dst, written: &wr)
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
