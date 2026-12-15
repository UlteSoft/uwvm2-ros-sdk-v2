// Complete ros1 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.ros1.v1"
public let wrosDefaultVersion: UInt32 = 69376
public let wrosDefaultProfileId: UInt32 = 2787983830
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 20
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_NOETIC_1_15_0: UInt32 = 2787983830
public let WROS_WIRE_TYPE_STD_MSGS_TIME: UInt32 = 1
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING: Int32 = 0
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE: Int32 = 1
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED: Int32 = 2
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED: Int32 = 3
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED: Int32 = 4
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED: Int32 = 5
public let WROS_CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY: Int32 = 1
public let WROS_CONST_STD_MSGS_TIME_TIME_WIRE_BYTES: Int32 = 8
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING: Int32 = 7
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED: Int32 = 8
public let WROS_CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST: Int32 = 9
public let WROS_CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE: Int32 = 2
public let WROS_CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES: Int32 = 8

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
public let wrosDomainControlHz: UInt32 = 200
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 6
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "ros::init"
public let ROS1_NODE_STOPPED: Int32 = 0
public let ROS1_NODE_SPINNING: Int32 = 1
public let ROS1_TCP_NODELAY: Int32 = 1
public let ROS1_LATCH_TRUE: Int32 = 1
public let ROS1_GOAL_PENDING: Int32 = 0
public let ROS1_GOAL_ACTIVE: Int32 = 1
public let ROS1_GOAL_SUCCEEDED: Int32 = 3
public let ROS1_PARAM_FOUND: Int32 = 1

@frozen public struct Ros1NodeLifecycleCmd {
    public static let magic: Int32 = 1464998913
    public var spinModeCode: Int32
    public var spinRateHz: Int32
    public var tcpNodelayBit: Int32
    public var paramCacheKb: Int32
    public var masterPollMs: Int32
    public init(spinModeCode: Int32, spinRateHz: Int32, tcpNodelayBit: Int32, paramCacheKb: Int32, masterPollMs: Int32) {
        self.spinModeCode = spinModeCode
        self.spinRateHz = spinRateHz
        self.tcpNodelayBit = tcpNodelayBit
        self.paramCacheKb = paramCacheKb
        self.masterPollMs = masterPollMs
    }
    public static func sample() -> Ros1NodeLifecycleCmd {
        return Ros1NodeLifecycleCmd(spinModeCode: 1, spinRateHz: 100, tcpNodelayBit: 1, paramCacheKb: 64, masterPollMs: 500)
    }
    public func validate() -> Bool {
        if spinModeCode < 0 || spinModeCode > 2 { return false }
        if spinRateHz < 1 || spinRateHz > 1000 { return false }
        if tcpNodelayBit < 0 || tcpNodelayBit > 1 { return false }
        if paramCacheKb < 1 || paramCacheKb > 4096 { return false }
        if masterPollMs < 10 || masterPollMs > 10000 { return false }
        return true
    }
}

@frozen public struct Ros1TopicPublishCmd {
    public static let magic: Int32 = 1464998914
    public var queueSizeMsgs: Int32
    public var latchFlagBit: Int32
    public var headerSeqNum: Int32
    public var stampSec: Int32
    public var stampSubsecUs: Int32
    public init(queueSizeMsgs: Int32, latchFlagBit: Int32, headerSeqNum: Int32, stampSec: Int32, stampSubsecUs: Int32) {
        self.queueSizeMsgs = queueSizeMsgs
        self.latchFlagBit = latchFlagBit
        self.headerSeqNum = headerSeqNum
        self.stampSec = stampSec
        self.stampSubsecUs = stampSubsecUs
    }
    public static func sample() -> Ros1TopicPublishCmd {
        return Ros1TopicPublishCmd(queueSizeMsgs: 10, latchFlagBit: 0, headerSeqNum: 42, stampSec: 1700000, stampSubsecUs: 25000)
    }
    public func validate() -> Bool {
        if queueSizeMsgs < 1 || queueSizeMsgs > 1024 { return false }
        if latchFlagBit < 0 || latchFlagBit > 1 { return false }
        if headerSeqNum < 0 || headerSeqNum > 10000000 { return false }
        if stampSec < 0 || stampSec > 10000000 { return false }
        if stampSubsecUs < 0 || stampSubsecUs > 999999 { return false }
        return true
    }
}

@frozen public struct Ros1ServiceGoalCmd {
    public static let magic: Int32 = 1464998915
    public var rpcKindCode: Int32
    public var goalIdNum: Int32
    public var waitTimeoutMs: Int32
    public var persistentBit: Int32
    public var preemptReqBit: Int32
    public init(rpcKindCode: Int32, goalIdNum: Int32, waitTimeoutMs: Int32, persistentBit: Int32, preemptReqBit: Int32) {
        self.rpcKindCode = rpcKindCode
        self.goalIdNum = goalIdNum
        self.waitTimeoutMs = waitTimeoutMs
        self.persistentBit = persistentBit
        self.preemptReqBit = preemptReqBit
    }
    public static func sample() -> Ros1ServiceGoalCmd {
        return Ros1ServiceGoalCmd(rpcKindCode: 1, goalIdNum: 77, waitTimeoutMs: 2000, persistentBit: 1, preemptReqBit: 0)
    }
    public func validate() -> Bool {
        if rpcKindCode < 1 || rpcKindCode > 2 { return false }
        if goalIdNum < 1 || goalIdNum > 999999 { return false }
        if waitTimeoutMs < 10 || waitTimeoutMs > 60000 { return false }
        if persistentBit < 0 || persistentBit > 1 { return false }
        if preemptReqBit < 0 || preemptReqBit > 1 { return false }
        return true
    }
}

@frozen public struct Ros1MasterGraphTelemetry {
    public static let magic: Int32 = 1464998916
    public var nodeStateCode: Int32
    public var timeSec: Int32
    public var timeSubsecUs: Int32
    public var subCount: Int32
    public var droppedMsgs: Int32
    public init(nodeStateCode: Int32, timeSec: Int32, timeSubsecUs: Int32, subCount: Int32, droppedMsgs: Int32) {
        self.nodeStateCode = nodeStateCode
        self.timeSec = timeSec
        self.timeSubsecUs = timeSubsecUs
        self.subCount = subCount
        self.droppedMsgs = droppedMsgs
    }
    public static func sample() -> Ros1MasterGraphTelemetry {
        return Ros1MasterGraphTelemetry(nodeStateCode: 1, timeSec: 1700000, timeSubsecUs: 50000, subCount: 4, droppedMsgs: 0)
    }
    public func validate() -> Bool {
        if nodeStateCode < 0 || nodeStateCode > 2 { return false }
        if timeSec < 0 || timeSec > 10000000 { return false }
        if timeSubsecUs < 0 || timeSubsecUs > 999999 { return false }
        if subCount < 0 || subCount > 512 { return false }
        if droppedMsgs < 0 || droppedMsgs > 100000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_ros1_node_handle_client_init_node_handle_and_rate")
private func raw_wros_plat_ros1_node_handle_client_init_node_handle_and_rate(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros1NodeHandleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func initNodeHandleAndRate(_ cmd: Ros1NodeLifecycleCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.spinModeCode, cmd.spinRateHz, cmd.tcpNodelayBit, cmd.paramCacheKb, cmd.masterPollMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros1_node_handle_client_init_node_handle_and_rate(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func initNodeHandleAndRate(_ cmd: Ros1NodeLifecycleCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return initNodeHandleAndRate(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros1_topic_publisher_client_publish_ros1_message")
private func raw_wros_plat_ros1_topic_publisher_client_publish_ros1_message(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros1TopicPublisherClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishRos1Message(_ cmd: Ros1TopicPublishCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.queueSizeMsgs, cmd.latchFlagBit, cmd.headerSeqNum, cmd.stampSec, cmd.stampSubsecUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros1_topic_publisher_client_publish_ros1_message(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishRos1Message(_ cmd: Ros1TopicPublishCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishRos1Message(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros1_service_action_client_call_service_or_action_goal")
private func raw_wros_plat_ros1_service_action_client_call_service_or_action_goal(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros1ServiceActionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func callServiceOrActionGoal(_ cmd: Ros1ServiceGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rpcKindCode, cmd.goalIdNum, cmd.waitTimeoutMs, cmd.persistentBit, cmd.preemptReqBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros1_service_action_client_call_service_or_action_goal(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func callServiceOrActionGoal(_ cmd: Ros1ServiceGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return callServiceOrActionGoal(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros1_graph_telemetry_client_decode_ros1_time_and_stats")
private func raw_wros_plat_ros1_graph_telemetry_client_decode_ros1_time_and_stats(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct Ros1GraphTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeRos1TimeAndStats(_ cmd: Ros1MasterGraphTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.nodeStateCode, cmd.timeSec, cmd.timeSubsecUs, cmd.subCount, cmd.droppedMsgs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros1_graph_telemetry_client_decode_ros1_time_and_stats(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeRos1TimeAndStats(_ cmd: Ros1MasterGraphTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeRos1TimeAndStats(cmd, dst: dst, written: &wr)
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
