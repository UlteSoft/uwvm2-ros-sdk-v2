// Complete ubtech RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.ubtech.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 4288009472
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_TK_SDK_1_0_0: UInt32 = 4288009472
public let WROS_WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE: UInt32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND: Int32 = 0
public let WROS_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK: Int32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH: Int32 = 2
public let WROS_CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT: Int32 = 0
public let WROS_CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT: Int32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION: Int32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON: Int32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED: Int32 = 1
public let WROS_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP: Int32 = 3
public let WROS_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY: Int32 = 2
public let WROS_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE: Int32 = 3
public let WROS_CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF: Int32 = 0
public let WROS_CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE: Int32 = 0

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
public let wrosDomainDof: UInt32 = 32
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 27
public let wrosMujocoNv: Int32 = 26
public let wrosMujocoNu: Int32 = 20
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "WalkerSdk::Connect"
public let WALKER_GAIT_STAND: Int32 = 0
public let WALKER_GAIT_WALK: Int32 = 1
public let WALKER_GAIT_CROUCH: Int32 = 2
public let WALKER_LIMB_UPPER: Int32 = 1
public let WALKER_LIMB_LOWER: Int32 = 2
public let WALKER_HAND_LEFT: Int32 = 0
public let WALKER_HAND_RIGHT: Int32 = 1
public let WALKER_SERVO_ENABLED: Int32 = 1

@frozen public struct WalkerGaitModeCmd {
    public static let magic: Int32 = 1464999681
    public var gaitModeCode: Int32
    public var servoPowerBit: Int32
    public var walkStepHzX10: Int32
    public var stepLengthMm: Int32
    public var watchdogMs: Int32
    public init(gaitModeCode: Int32, servoPowerBit: Int32, walkStepHzX10: Int32, stepLengthMm: Int32, watchdogMs: Int32) {
        self.gaitModeCode = gaitModeCode
        self.servoPowerBit = servoPowerBit
        self.walkStepHzX10 = walkStepHzX10
        self.stepLengthMm = stepLengthMm
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> WalkerGaitModeCmd {
        return WalkerGaitModeCmd(gaitModeCode: 1, servoPowerBit: 1, walkStepHzX10: 15, stepLengthMm: 220, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if gaitModeCode < 0 || gaitModeCode > 5 { return false }
        if servoPowerBit < 0 || servoPowerBit > 1 { return false }
        if walkStepHzX10 < 5 || walkStepHzX10 > 30 { return false }
        if stepLengthMm < 0 || stepLengthMm > 450 { return false }
        if watchdogMs < 10 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct WalkerLimbJointCmd {
    public static let magic: Int32 = 1464999682
    public var limbGroupCode: Int32
    public var jointIndex: Int32
    public var posQMrad: Int32
    public var velDqMradS: Int32
    public var stiffnessPermille: Int32
    public init(limbGroupCode: Int32, jointIndex: Int32, posQMrad: Int32, velDqMradS: Int32, stiffnessPermille: Int32) {
        self.limbGroupCode = limbGroupCode
        self.jointIndex = jointIndex
        self.posQMrad = posQMrad
        self.velDqMradS = velDqMradS
        self.stiffnessPermille = stiffnessPermille
    }
    public static func sample() -> WalkerLimbJointCmd {
        return WalkerLimbJointCmd(limbGroupCode: 1, jointIndex: 6, posQMrad: 480, velDqMradS: 950, stiffnessPermille: 750)
    }
    public func validate() -> Bool {
        if limbGroupCode < 1 || limbGroupCode > 2 { return false }
        if jointIndex < 0 || jointIndex > 31 { return false }
        if posQMrad < -3142 || posQMrad > 3142 { return false }
        if velDqMradS < -6000 || velDqMradS > 6000 { return false }
        if stiffnessPermille < 0 || stiffnessPermille > 1000 { return false }
        return true
    }
}

@frozen public struct WalkerHandGraspCmd {
    public static let magic: Int32 = 1464999683
    public var handSideCode: Int32
    public var candidateScorePermille: Int32
    public var graspWidthUm: Int32
    public var graspForceMn: Int32
    public var objectClassId: Int32
    public init(handSideCode: Int32, candidateScorePermille: Int32, graspWidthUm: Int32, graspForceMn: Int32, objectClassId: Int32) {
        self.handSideCode = handSideCode
        self.candidateScorePermille = candidateScorePermille
        self.graspWidthUm = graspWidthUm
        self.graspForceMn = graspForceMn
        self.objectClassId = objectClassId
    }
    public static func sample() -> WalkerHandGraspCmd {
        return WalkerHandGraspCmd(handSideCode: 1, candidateScorePermille: 880, graspWidthUm: 48000, graspForceMn: 12000, objectClassId: 12)
    }
    public func validate() -> Bool {
        if handSideCode < 0 || handSideCode > 1 { return false }
        if candidateScorePermille < 0 || candidateScorePermille > 1000 { return false }
        if graspWidthUm < 0 || graspWidthUm > 95000 { return false }
        if graspForceMn < 500 || graspForceMn > 30000 { return false }
        if objectClassId < 0 || objectClassId > 10000 { return false }
        return true
    }
}

@frozen public struct WalkerHumanoidTelemetry {
    public static let magic: Int32 = 1464999684
    public var gaitModeCode: Int32
    public var battSocPct: Int32
    public var jointQMrad: Int32
    public var servoTempMc: Int32
    public var graspContactBit: Int32
    public init(gaitModeCode: Int32, battSocPct: Int32, jointQMrad: Int32, servoTempMc: Int32, graspContactBit: Int32) {
        self.gaitModeCode = gaitModeCode
        self.battSocPct = battSocPct
        self.jointQMrad = jointQMrad
        self.servoTempMc = servoTempMc
        self.graspContactBit = graspContactBit
    }
    public static func sample() -> WalkerHumanoidTelemetry {
        return WalkerHumanoidTelemetry(gaitModeCode: 1, battSocPct: 84, jointQMrad: 479, servoTempMc: 39500, graspContactBit: 1)
    }
    public func validate() -> Bool {
        if gaitModeCode < 0 || gaitModeCode > 5 { return false }
        if battSocPct < 0 || battSocPct > 100 { return false }
        if jointQMrad < -3142 || jointQMrad > 3142 { return false }
        if servoTempMc < 0 || servoTempMc > 90000 { return false }
        if graspContactBit < 0 || graspContactBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_walker_gait_lifecycle_client_switch_walker_gait_mode")
private func raw_wros_plat_walker_gait_lifecycle_client_switch_walker_gait_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WalkerGaitLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func switchWalkerGaitMode(_ cmd: WalkerGaitModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gaitModeCode, cmd.servoPowerBit, cmd.walkStepHzX10, cmd.stepLengthMm, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_walker_gait_lifecycle_client_switch_walker_gait_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func switchWalkerGaitMode(_ cmd: WalkerGaitModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return switchWalkerGaitMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_walker_limb_motion_client_publish_limb_joint_target")
private func raw_wros_plat_walker_limb_motion_client_publish_limb_joint_target(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WalkerLimbMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishLimbJointTarget(_ cmd: WalkerLimbJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.limbGroupCode, cmd.jointIndex, cmd.posQMrad, cmd.velDqMradS, cmd.stiffnessPermille)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_walker_limb_motion_client_publish_limb_joint_target(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishLimbJointTarget(_ cmd: WalkerLimbJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishLimbJointTarget(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_walker_hand_grasp_client_execute_grasp_candidate")
private func raw_wros_plat_walker_hand_grasp_client_execute_grasp_candidate(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WalkerHandGraspClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func executeGraspCandidate(_ cmd: WalkerHandGraspCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.handSideCode, cmd.candidateScorePermille, cmd.graspWidthUm, cmd.graspForceMn, cmd.objectClassId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_walker_hand_grasp_client_execute_grasp_candidate(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func executeGraspCandidate(_ cmd: WalkerHandGraspCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return executeGraspCandidate(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_walker_humanoid_telemetry_client_decode_walker_telemetry")
private func raw_wros_plat_walker_humanoid_telemetry_client_decode_walker_telemetry(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct WalkerHumanoidTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeWalkerTelemetry(_ cmd: WalkerHumanoidTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gaitModeCode, cmd.battSocPct, cmd.jointQMrad, cmd.servoTempMc, cmd.graspContactBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_walker_humanoid_telemetry_client_decode_walker_telemetry(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeWalkerTelemetry(_ cmd: WalkerHumanoidTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeWalkerTelemetry(cmd, dst: dst, written: &wr)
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
