// Complete deep_robotics RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
public let wrosDefaultVersion: UInt32 = 65792
public let wrosDefaultProfileId: UInt32 = 247606524
public let wrosProfileCount: UInt32 = 21
public let wrosWireTypeCount: UInt32 = 44
public let wrosOfficialRecordCount: UInt32 = 44
public let wrosOfficialConstantCount: UInt32 = 14
public let wrosRouteCount: UInt32 = 435
public let wrosFeedbackRouteCount: UInt32 = 197
public let wrosCommandRouteCount: UInt32 = 238
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_DR02_MONITOR_1_0_0: UInt32 = 1560655757
public let WROS_PROFILE_DR02_PRO_SIM_1_2_0: UInt32 = 4030549708
public let WROS_PROFILE_DR02_PRO_1_4_0: UInt32 = 2278995488
public let WROS_PROFILE_DR02_STD_SIM_1_2_0: UInt32 = 4005795130
public let WROS_PROFILE_DR02_STD_1_3_0: UInt32 = 2332643467
public let WROS_PROFILE_DRDDS_1_1_0: UInt32 = 247606524
public let WROS_PROFILE_LITE3_TRANSFER_0_0_0: UInt32 = 3410881450
public let WROS_PROFILE_LITE3_UDP_0_1_0: UInt32 = 2832499959
public let WROS_PROFILE_LITE3_1_3_0: UInt32 = 3602970516
public let WROS_PROFILE_M20_MONITOR_1_0_0: UInt32 = 2963382702
public let WROS_PROFILE_M20_PRO_1_4_1: UInt32 = 2960084068
public let WROS_PROFILE_M20_1_4_1: UInt32 = 1139889934
public let WROS_PROFILE_M20S_MONITOR_1_0_0: UInt32 = 3213968151
public let WROS_PROFILE_M20S_1_4_1: UInt32 = 13283751
public let WROS_PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0: UInt32 = 749285645
public let WROS_PROFILE_S10_MONITOR_1_0_0: UInt32 = 3586260183
public let WROS_PROFILE_S10_PIPER_1_0_0: UInt32 = 1476170863
public let WROS_PROFILE_S10_1_4_1: UInt32 = 422194407
public let WROS_PROFILE_X30_MONITOR_3_0_26: UInt32 = 4011931858
public let WROS_PROFILE_X30_ROS1_4_0_0: UInt32 = 3741754872
public let WROS_PROFILE_X30_UDP_2_2_90: UInt32 = 83968907
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD: UInt32 = 6503542
public let WROS_WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE: UInt32 = 88451506
public let WROS_WIRE_TYPE_DRDDS_MSG_NAVSAT: UInt32 = 320355540
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE: UInt32 = 455343043
public let WROS_WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT: UInt32 = 500446598
public let WROS_WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE: UInt32 = 898730677
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY: UInt32 = 1169682312
public let WROS_WIRE_TYPE_STD_MSGS_MSG_STRING: UInt32 = 1195749121
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_IMU: UInt32 = 1719955074
public let WROS_WIRE_TYPE_DRDDS_MSG_IMUDATA: UInt32 = 1833565664
public let WROS_WIRE_TYPE_DRDDS_MSG_MOTIONINFO: UInt32 = 2075917733
public let WROS_WIRE_TYPE_DRDDS_MSG_GAITVALUE: UInt32 = 2079150903
public let WROS_WIRE_TYPE_DRDDS_MSG_STDMSGINT32: UInt32 = 2207489839
public let WROS_WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE: UInt32 = 2261145161
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTSCMD: UInt32 = 2305776406
public let WROS_WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE: UInt32 = 2431855057
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTS: UInt32 = 2447685958
public let WROS_WIRE_TYPE_DRDDS_MSG_STEERVALUE: UInt32 = 2508219293
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTDATACMD: UInt32 = 2528055727
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTSDATA: UInt32 = 2828764262
public let WROS_WIRE_TYPE_DRDDS_MSG_STEER: UInt32 = 2889427812
public let WROS_WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32: UInt32 = 2891988608
public let WROS_WIRE_TYPE_DRDDS_MSG_BATTERYDATA: UInt32 = 2960186268
public let WROS_WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE: UInt32 = 2985065866
public let WROS_WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE: UInt32 = 3040727479
public let WROS_WIRE_TYPE_DRDDS_MSG_NAVSATVALUE: UInt32 = 3047259309
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE: UInt32 = 3090543092
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTDATA: UInt32 = 3199845825
public let WROS_WIRE_TYPE_DRDDS_MSG_STDSTATUS: UInt32 = 3224625190
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTVALUE: UInt32 = 3412194622
public let WROS_WIRE_TYPE_DRDDS_MSG_NAVCMD: UInt32 = 3535129880
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_DRDDS_MSG_FAULTEVENT: UInt32 = 3551257139
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE: UInt32 = 3644397911
public let WROS_WIRE_TYPE_DRDDS_MSG_GAIT: UInt32 = 3723199382
public let WROS_WIRE_TYPE_DRDDS_MSG_METATYPE: UInt32 = 3852858626
public let WROS_WIRE_TYPE_DRDDS_MSG_MOTIONSTATE: UInt32 = 3862930198
public let WROS_WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST: UInt32 = 3865500445
public let WROS_WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE: UInt32 = 3920556359
public let WROS_WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE: UInt32 = 4030343271
public let WROS_WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST: UInt32 = 4082438254
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT: Int32 = 6
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL: Int32 = 5
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG: Int32 = 0
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG: Int32 = 7
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR: Int32 = 4
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO: Int32 = 1
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE: Int32 = 2
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN: Int32 = 3
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_TYPE_START: Int32 = 1
public let WROS_CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP: Int32 = 2
public let WROS_CONST_DRDDS_MSG_GAIT_GAIT_TROT: Int32 = 1
public let WROS_CONST_DRDDS_MSG_GAIT_GAIT_PRONK: Int32 = 2
public let WROS_CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND: Int32 = 1
public let WROS_CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING: Int32 = 0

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
public let wrosMujocoNq: Int32 = 19
public let wrosMujocoNv: Int32 = 18
public let wrosMujocoNu: Int32 = 12
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "Sender::SendCmd"
public let DR_MODE_PASSIVE: Int32 = 0
public let DR_MODE_STAND_UP: Int32 = 1
public let DR_MODE_TROT: Int32 = 2
public let DR_MODE_JOINT_RT: Int32 = 4
public let DR_GAIT_NORMAL: Int32 = 0
public let DR_GAIT_STAIRS: Int32 = 1
public let DR_PAYLOAD_POWER_ON: Int32 = 1
public let DR_IMU_NOMINAL: Int32 = 0

@frozen public struct DeepRoboticsGaitModeCmd {
    public static let magic: Int32 = 1464993537
    public var robotModeCode: Int32
    public var gaitTypeCode: Int32
    public var bodyHeightMm: Int32
    public var standEnableBit: Int32
    public var watchdogMs: Int32
    public init(robotModeCode: Int32, gaitTypeCode: Int32, bodyHeightMm: Int32, standEnableBit: Int32, watchdogMs: Int32) {
        self.robotModeCode = robotModeCode
        self.gaitTypeCode = gaitTypeCode
        self.bodyHeightMm = bodyHeightMm
        self.standEnableBit = standEnableBit
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> DeepRoboticsGaitModeCmd {
        return DeepRoboticsGaitModeCmd(robotModeCode: 2, gaitTypeCode: 1, bodyHeightMm: 320, standEnableBit: 1, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if robotModeCode < 0 || robotModeCode > 6 { return false }
        if gaitTypeCode < 0 || gaitTypeCode > 4 { return false }
        if bodyHeightMm < 180 || bodyHeightMm > 480 { return false }
        if standEnableBit < 0 || standEnableBit > 1 { return false }
        if watchdogMs < 10 || watchdogMs > 2000 { return false }
        return true
    }
}

@frozen public struct DeepRoboticsJointTorqueCmd {
    public static let magic: Int32 = 1464993538
    public var legIndex: Int32
    public var jointIndex: Int32
    public var posQMrad: Int32
    public var velDqMradS: Int32
    public var torqueFfMnm: Int32
    public init(legIndex: Int32, jointIndex: Int32, posQMrad: Int32, velDqMradS: Int32, torqueFfMnm: Int32) {
        self.legIndex = legIndex
        self.jointIndex = jointIndex
        self.posQMrad = posQMrad
        self.velDqMradS = velDqMradS
        self.torqueFfMnm = torqueFfMnm
    }
    public static func sample() -> DeepRoboticsJointTorqueCmd {
        return DeepRoboticsJointTorqueCmd(legIndex: 0, jointIndex: 2, posQMrad: -780, velDqMradS: 1500, torqueFfMnm: 12000)
    }
    public func validate() -> Bool {
        if legIndex < 0 || legIndex > 3 { return false }
        if jointIndex < 0 || jointIndex > 11 { return false }
        if posQMrad < -3142 || posQMrad > 3142 { return false }
        if velDqMradS < -12000 || velDqMradS > 12000 { return false }
        if torqueFfMnm < -80000 || torqueFfMnm > 80000 { return false }
        return true
    }
}

@frozen public struct DeepRoboticsPayloadIoCmd {
    public static let magic: Int32 = 1464993539
    public var payloadRailBit: Int32
    public var lidarPowerBit: Int32
    public var headlightPct: Int32
    public var gaitStepHeightMm: Int32
    public var auxPortIdx: Int32
    public init(payloadRailBit: Int32, lidarPowerBit: Int32, headlightPct: Int32, gaitStepHeightMm: Int32, auxPortIdx: Int32) {
        self.payloadRailBit = payloadRailBit
        self.lidarPowerBit = lidarPowerBit
        self.headlightPct = headlightPct
        self.gaitStepHeightMm = gaitStepHeightMm
        self.auxPortIdx = auxPortIdx
    }
    public static func sample() -> DeepRoboticsPayloadIoCmd {
        return DeepRoboticsPayloadIoCmd(payloadRailBit: 1, lidarPowerBit: 1, headlightPct: 75, gaitStepHeightMm: 90, auxPortIdx: 1)
    }
    public func validate() -> Bool {
        if payloadRailBit < 0 || payloadRailBit > 1 { return false }
        if lidarPowerBit < 0 || lidarPowerBit > 1 { return false }
        if headlightPct < 0 || headlightPct > 100 { return false }
        if gaitStepHeightMm < 20 || gaitStepHeightMm > 180 { return false }
        if auxPortIdx < 0 || auxPortIdx > 7 { return false }
        return true
    }
}

@frozen public struct DeepRoboticsStateTelemetry {
    public static let magic: Int32 = 1464993540
    public var robotModeCode: Int32
    public var imuRollMrad: Int32
    public var footContactMask: Int32
    public var battVoltageMv: Int32
    public var jointTempMc: Int32
    public init(robotModeCode: Int32, imuRollMrad: Int32, footContactMask: Int32, battVoltageMv: Int32, jointTempMc: Int32) {
        self.robotModeCode = robotModeCode
        self.imuRollMrad = imuRollMrad
        self.footContactMask = footContactMask
        self.battVoltageMv = battVoltageMv
        self.jointTempMc = jointTempMc
    }
    public static func sample() -> DeepRoboticsStateTelemetry {
        return DeepRoboticsStateTelemetry(robotModeCode: 2, imuRollMrad: 8, footContactMask: 10, battVoltageMv: 49500, jointTempMc: 43000)
    }
    public func validate() -> Bool {
        if robotModeCode < 0 || robotModeCode > 6 { return false }
        if imuRollMrad < -1570 || imuRollMrad > 1570 { return false }
        if footContactMask < 0 || footContactMask > 15 { return false }
        if battVoltageMv < 36000 || battVoltageMv > 58800 { return false }
        if jointTempMc < -10000 || jointTempMc > 95000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait")
private func raw_wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DeepRoboticsGaitModeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setLocomotionGait(_ cmd: DeepRoboticsGaitModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.robotModeCode, cmd.gaitTypeCode, cmd.bodyHeightMm, cmd.standEnableBit, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setLocomotionGait(_ cmd: DeepRoboticsGaitModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setLocomotionGait(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command")
private func raw_wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DeepRoboticsJointTorqueClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendLegJointCommand(_ cmd: DeepRoboticsJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.legIndex, cmd.jointIndex, cmd.posQMrad, cmd.velDqMradS, cmd.torqueFfMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendLegJointCommand(_ cmd: DeepRoboticsJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendLegJointCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_deep_robotics_payload_io_client_configure_payload_rails")
private func raw_wros_plat_deep_robotics_payload_io_client_configure_payload_rails(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DeepRoboticsPayloadIoClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configurePayloadRails(_ cmd: DeepRoboticsPayloadIoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.payloadRailBit, cmd.lidarPowerBit, cmd.headlightPct, cmd.gaitStepHeightMm, cmd.auxPortIdx)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_deep_robotics_payload_io_client_configure_payload_rails(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configurePayloadRails(_ cmd: DeepRoboticsPayloadIoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configurePayloadRails(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact")
private func raw_wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DeepRoboticsStateTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeImuAndContact(_ cmd: DeepRoboticsStateTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.robotModeCode, cmd.imuRollMrad, cmd.footContactMask, cmd.battVoltageMv, cmd.jointTempMc)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeImuAndContact(_ cmd: DeepRoboticsStateTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeImuAndContact(cmd, dst: dst, written: &wr)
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
