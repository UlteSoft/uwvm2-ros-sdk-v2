// Complete ros2 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.ros2.v1"
public let wrosDefaultVersion: UInt32 = 131072
public let wrosDefaultProfileId: UInt32 = 1436092777
public let wrosProfileCount: UInt32 = 4
public let wrosWireTypeCount: UInt32 = 6
public let wrosOfficialRecordCount: UInt32 = 21
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 17
public let wrosFeedbackRouteCount: UInt32 = 13
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_HUMBLE_2_0_0: UInt32 = 3154917560
public let WROS_PROFILE_JAZZY_2_0_0: UInt32 = 1436092777
public let WROS_PROFILE_KHI_ROS2_1_0_0: UInt32 = 2383469745
public let WROS_PROFILE_MELFA_ROS2_1_0_0: UInt32 = 1090713434
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_DURATION: UInt32 = 1
public let WROS_WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT: UInt32 = 391925530
public let WROS_WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO: UInt32 = 1673698667
public let WROS_WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE: UInt32 = 3875915072
public let WROS_WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE: UInt32 = 3450438218
public let WROS_WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE: UInt32 = 1865653082
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: Int32 = 1
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: Int32 = 2
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: Int32 = 3
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: Int32 = 4
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: Int32 = 1
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: Int32 = 3
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: Int32 = 2
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: Int32 = 4
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: Int32 = 4
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: Int32 = 2
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: Int32 = 5
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: Int32 = 0
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: Int32 = 6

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
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 13
public let wrosMujocoNv: Int32 = 13
public let wrosMujocoNu: Int32 = 8
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "rclcpp::Node::create_publisher"
public let ROS2_LC_UNCONFIGURED: Int32 = 1
public let ROS2_LC_INACTIVE: Int32 = 2
public let ROS2_LC_ACTIVE: Int32 = 3
public let ROS2_LC_FINALIZED: Int32 = 4
public let ROS2_QOS_SYSTEM_DEFAULT: Int32 = 0
public let ROS2_QOS_SENSOR_DATA: Int32 = 1
public let ROS2_QOS_RELIABLE: Int32 = 1
public let ROS2_ACTION_EXECUTING: Int32 = 2

@frozen public struct Ros2LifecycleTransitionCmd {
    public static let magic: Int32 = 1464999169
    public var transitionId: Int32
    public var targetStateId: Int32
    public var intraProcessBit: Int32
    public var executorThreads: Int32
    public var livelinessMs: Int32
    public init(transitionId: Int32, targetStateId: Int32, intraProcessBit: Int32, executorThreads: Int32, livelinessMs: Int32) {
        self.transitionId = transitionId
        self.targetStateId = targetStateId
        self.intraProcessBit = intraProcessBit
        self.executorThreads = executorThreads
        self.livelinessMs = livelinessMs
    }
    public static func sample() -> Ros2LifecycleTransitionCmd {
        return Ros2LifecycleTransitionCmd(transitionId: 3, targetStateId: 3, intraProcessBit: 1, executorThreads: 1, livelinessMs: 500)
    }
    public func validate() -> Bool {
        if transitionId < 1 || transitionId > 7 { return false }
        if targetStateId < 1 || targetStateId > 4 { return false }
        if intraProcessBit < 0 || intraProcessBit > 1 { return false }
        if executorThreads < 1 || executorThreads > 16 { return false }
        if livelinessMs < 10 || livelinessMs > 10000 { return false }
        return true
    }
}

@frozen public struct Ros2QosPublishCmd {
    public static let magic: Int32 = 1464999170
    public var reliabilityCode: Int32
    public var durabilityCode: Int32
    public var historyDepth: Int32
    public var deadlineMs: Int32
    public var durationSec: Int32
    public init(reliabilityCode: Int32, durabilityCode: Int32, historyDepth: Int32, deadlineMs: Int32, durationSec: Int32) {
        self.reliabilityCode = reliabilityCode
        self.durabilityCode = durabilityCode
        self.historyDepth = historyDepth
        self.deadlineMs = deadlineMs
        self.durationSec = durationSec
    }
    public static func sample() -> Ros2QosPublishCmd {
        return Ros2QosPublishCmd(reliabilityCode: 1, durabilityCode: 1, historyDepth: 10, deadlineMs: 20, durationSec: 2)
    }
    public func validate() -> Bool {
        if reliabilityCode < 0 || reliabilityCode > 2 { return false }
        if durabilityCode < 0 || durabilityCode > 2 { return false }
        if historyDepth < 1 || historyDepth > 1024 { return false }
        if deadlineMs < 1 || deadlineMs > 10000 { return false }
        if durationSec < 0 || durationSec > 86400 { return false }
        return true
    }
}

@frozen public struct Ros2ActionGoalCmd {
    public static let magic: Int32 = 1464999171
    public var goalOpCode: Int32
    public var uuidTagHi: Int32
    public var feedbackRateHz: Int32
    public var timeoutMs: Int32
    public var cancelAllBit: Int32
    public init(goalOpCode: Int32, uuidTagHi: Int32, feedbackRateHz: Int32, timeoutMs: Int32, cancelAllBit: Int32) {
        self.goalOpCode = goalOpCode
        self.uuidTagHi = uuidTagHi
        self.feedbackRateHz = feedbackRateHz
        self.timeoutMs = timeoutMs
        self.cancelAllBit = cancelAllBit
    }
    public static func sample() -> Ros2ActionGoalCmd {
        return Ros2ActionGoalCmd(goalOpCode: 1, uuidTagHi: 2048, feedbackRateHz: 50, timeoutMs: 5000, cancelAllBit: 0)
    }
    public func validate() -> Bool {
        if goalOpCode < 1 || goalOpCode > 4 { return false }
        if uuidTagHi < 1 || uuidTagHi > 999999 { return false }
        if feedbackRateHz < 1 || feedbackRateHz > 500 { return false }
        if timeoutMs < 10 || timeoutMs > 60000 { return false }
        if cancelAllBit < 0 || cancelAllBit > 1 { return false }
        return true
    }
}

@frozen public struct Ros2ExecutorTelemetry {
    public static let magic: Int32 = 1464999172
    public var lifecycleStateId: Int32
    public var durSec: Int32
    public var durSubsecUs: Int32
    public var qosDeadlineMissed: Int32
    public var executorJitterUs: Int32
    public init(lifecycleStateId: Int32, durSec: Int32, durSubsecUs: Int32, qosDeadlineMissed: Int32, executorJitterUs: Int32) {
        self.lifecycleStateId = lifecycleStateId
        self.durSec = durSec
        self.durSubsecUs = durSubsecUs
        self.qosDeadlineMissed = qosDeadlineMissed
        self.executorJitterUs = executorJitterUs
    }
    public static func sample() -> Ros2ExecutorTelemetry {
        return Ros2ExecutorTelemetry(lifecycleStateId: 3, durSec: 4, durSubsecUs: 50000, qosDeadlineMissed: 0, executorJitterUs: 42)
    }
    public func validate() -> Bool {
        if lifecycleStateId < 1 || lifecycleStateId > 4 { return false }
        if durSec < -1000000 || durSec > 1000000 { return false }
        if durSubsecUs < 0 || durSubsecUs > 999999 { return false }
        if qosDeadlineMissed < 0 || qosDeadlineMissed > 10000 { return false }
        if executorJitterUs < 0 || executorJitterUs > 50000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_ros2_lifecycle_node_client_trigger_lifecycle_transition")
private func raw_wros_plat_ros2_lifecycle_node_client_trigger_lifecycle_transition(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros2LifecycleNodeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func triggerLifecycleTransition(_ cmd: Ros2LifecycleTransitionCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.transitionId, cmd.targetStateId, cmd.intraProcessBit, cmd.executorThreads, cmd.livelinessMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros2_lifecycle_node_client_trigger_lifecycle_transition(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func triggerLifecycleTransition(_ cmd: Ros2LifecycleTransitionCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return triggerLifecycleTransition(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros2_qos_publisher_client_publish_with_qos_profile")
private func raw_wros_plat_ros2_qos_publisher_client_publish_with_qos_profile(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros2QosPublisherClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishWithQosProfile(_ cmd: Ros2QosPublishCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.reliabilityCode, cmd.durabilityCode, cmd.historyDepth, cmd.deadlineMs, cmd.durationSec)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros2_qos_publisher_client_publish_with_qos_profile(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishWithQosProfile(_ cmd: Ros2QosPublishCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishWithQosProfile(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros2_action_service_client_send_goal_or_cancel_action")
private func raw_wros_plat_ros2_action_service_client_send_goal_or_cancel_action(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros2ActionServiceClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendGoalOrCancelAction(_ cmd: Ros2ActionGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.goalOpCode, cmd.uuidTagHi, cmd.feedbackRateHz, cmd.timeoutMs, cmd.cancelAllBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros2_action_service_client_send_goal_or_cancel_action(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendGoalOrCancelAction(_ cmd: Ros2ActionGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendGoalOrCancelAction(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros2_executor_telemetry_client_read_duration_and_qos_metrics")
private func raw_wros_plat_ros2_executor_telemetry_client_read_duration_and_qos_metrics(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros2ExecutorTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readDurationAndQosMetrics(_ cmd: Ros2ExecutorTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.lifecycleStateId, cmd.durSec, cmd.durSubsecUs, cmd.qosDeadlineMissed, cmd.executorJitterUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros2_executor_telemetry_client_read_duration_and_qos_metrics(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readDurationAndQosMetrics(_ cmd: Ros2ExecutorTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readDurationAndQosMetrics(cmd, dst: dst, written: &wr)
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
