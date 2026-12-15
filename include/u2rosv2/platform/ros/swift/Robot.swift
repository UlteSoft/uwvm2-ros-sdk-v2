// Complete ros RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.ros.v1"
public let wrosDefaultVersion: UInt32 = 131072
public let wrosDefaultProfileId: UInt32 = 2483816442
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 16
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_COMMON_2_0_0: UInt32 = 2483816442
public let WROS_PROFILE_ROS1_1_15_0: UInt32 = 3097326217
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_QUATERNION: UInt32 = 1
public let WROS_CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2: Int32 = 1
public let WROS_CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1: Int32 = 2
public let WROS_CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL: Int32 = 3
public let WROS_CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES: Int32 = 32
public let WROS_CONST_TF2_ROS_TF_STATIC_TRUE: Int32 = 1
public let WROS_CONST_TF2_ROS_TF_STATIC_FALSE: Int32 = 0
public let WROS_CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: Int32 = 1
public let WROS_CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE: Int32 = 1
public let WROS_CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES: Int32 = 56
public let WROS_CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES: Int32 = 56
public let WROS_CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: Int32 = 2
public let WROS_CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: Int32 = 4
public let WROS_CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE: Int32 = 0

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
public let wrosMujocoNq: Int32 = 7
public let wrosMujocoNv: Int32 = 7
public let wrosMujocoNu: Int32 = 7
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "BridgeFactory::create_bridge"
public let ROS_BRIDGE_INACTIVE: Int32 = 0
public let ROS_BRIDGE_ROS1_TO_ROS2: Int32 = 1
public let ROS_BRIDGE_ROS2_TO_ROS1: Int32 = 2
public let ROS_BRIDGE_BIDIRECTIONAL: Int32 = 3
public let ROS_QOS_RELIABLE: Int32 = 1
public let ROS_QOS_BEST_EFFORT: Int32 = 2
public let ROS_TF_STATIC: Int32 = 1
public let ROS_TF_DYNAMIC: Int32 = 0

@frozen public struct RosBridgeRouteModeCmd {
    public static let magic: Int32 = 1464998657
    public var bridgeDirCode: Int32
    public var qosReliability: Int32
    public var latchDurability: Int32
    public var queueDepth: Int32
    public var bridgeChannelId: Int32
    public init(bridgeDirCode: Int32, qosReliability: Int32, latchDurability: Int32, queueDepth: Int32, bridgeChannelId: Int32) {
        self.bridgeDirCode = bridgeDirCode
        self.qosReliability = qosReliability
        self.latchDurability = latchDurability
        self.queueDepth = queueDepth
        self.bridgeChannelId = bridgeChannelId
    }
    public static func sample() -> RosBridgeRouteModeCmd {
        return RosBridgeRouteModeCmd(bridgeDirCode: 3, qosReliability: 1, latchDurability: 1, queueDepth: 16, bridgeChannelId: 1)
    }
    public func validate() -> Bool {
        if bridgeDirCode < 0 || bridgeDirCode > 3 { return false }
        if qosReliability < 1 || qosReliability > 2 { return false }
        if latchDurability < 0 || latchDurability > 2 { return false }
        if queueDepth < 1 || queueDepth > 1024 { return false }
        if bridgeChannelId < 1 || bridgeChannelId > 4096 { return false }
        return true
    }
}

@frozen public struct RosTf2TransformFrameCmd {
    public static let magic: Int32 = 1464998658
    public var tfStaticBit: Int32
    public var quatXMilli: Int32
    public var quatYMilli: Int32
    public var quatZMilli: Int32
    public var quatWMilli: Int32
    public init(tfStaticBit: Int32, quatXMilli: Int32, quatYMilli: Int32, quatZMilli: Int32, quatWMilli: Int32) {
        self.tfStaticBit = tfStaticBit
        self.quatXMilli = quatXMilli
        self.quatYMilli = quatYMilli
        self.quatZMilli = quatZMilli
        self.quatWMilli = quatWMilli
    }
    public static func sample() -> RosTf2TransformFrameCmd {
        return RosTf2TransformFrameCmd(tfStaticBit: 0, quatXMilli: 0, quatYMilli: 0, quatZMilli: 707, quatWMilli: 707)
    }
    public func validate() -> Bool {
        if tfStaticBit < 0 || tfStaticBit > 1 { return false }
        if quatXMilli < -1000 || quatXMilli > 1000 { return false }
        if quatYMilli < -1000 || quatYMilli > 1000 { return false }
        if quatZMilli < -1000 || quatZMilli > 1000 { return false }
        if quatWMilli < -1000 || quatWMilli > 1000 { return false }
        return true
    }
}

@frozen public struct RosRelayTopicCmd {
    public static let magic: Int32 = 1464998659
    public var topicHashMod: Int32
    public var payloadCapBytes: Int32
    public var bigEndianBit: Int32
    public var rmwWrapBit: Int32
    public var throttleHz: Int32
    public init(topicHashMod: Int32, payloadCapBytes: Int32, bigEndianBit: Int32, rmwWrapBit: Int32, throttleHz: Int32) {
        self.topicHashMod = topicHashMod
        self.payloadCapBytes = payloadCapBytes
        self.bigEndianBit = bigEndianBit
        self.rmwWrapBit = rmwWrapBit
        self.throttleHz = throttleHz
    }
    public static func sample() -> RosRelayTopicCmd {
        return RosRelayTopicCmd(topicHashMod: 1042, payloadCapBytes: 512, bigEndianBit: 0, rmwWrapBit: 1, throttleHz: 50)
    }
    public func validate() -> Bool {
        if topicHashMod < 1 || topicHashMod > 999999 { return false }
        if payloadCapBytes < 8 || payloadCapBytes > 65536 { return false }
        if bigEndianBit < 0 || bigEndianBit > 1 { return false }
        if rmwWrapBit < 0 || rmwWrapBit > 1 { return false }
        if throttleHz < 1 || throttleHz > 1000 { return false }
        return true
    }
}

@frozen public struct RosBridgeTelemetry {
    public static let magic: Int32 = 1464998660
    public var bridgeDirCode: Int32
    public var txMsgCount: Int32
    public var dropCount: Int32
    public var transcodeLatUs: Int32
    public var clockSkewUs: Int32
    public init(bridgeDirCode: Int32, txMsgCount: Int32, dropCount: Int32, transcodeLatUs: Int32, clockSkewUs: Int32) {
        self.bridgeDirCode = bridgeDirCode
        self.txMsgCount = txMsgCount
        self.dropCount = dropCount
        self.transcodeLatUs = transcodeLatUs
        self.clockSkewUs = clockSkewUs
    }
    public static func sample() -> RosBridgeTelemetry {
        return RosBridgeTelemetry(bridgeDirCode: 3, txMsgCount: 1024, dropCount: 0, transcodeLatUs: 18, clockSkewUs: 4)
    }
    public func validate() -> Bool {
        if bridgeDirCode < 0 || bridgeDirCode > 3 { return false }
        if txMsgCount < 0 || txMsgCount > 10000000 { return false }
        if dropCount < 0 || dropCount > 100000 { return false }
        if transcodeLatUs < 1 || transcodeLatUs > 50000 { return false }
        if clockSkewUs < -100000 || clockSkewUs > 100000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_ros_bridge_lifecycle_client_configure_bridge_direction")
private func raw_wros_plat_ros_bridge_lifecycle_client_configure_bridge_direction(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RosBridgeLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureBridgeDirection(_ cmd: RosBridgeRouteModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.bridgeDirCode, cmd.qosReliability, cmd.latchDurability, cmd.queueDepth, cmd.bridgeChannelId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros_bridge_lifecycle_client_configure_bridge_direction(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureBridgeDirection(_ cmd: RosBridgeRouteModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureBridgeDirection(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros_tf2_transform_client_broadcast_transform_quaternion")
private func raw_wros_plat_ros_tf2_transform_client_broadcast_transform_quaternion(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RosTf2TransformClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func broadcastTransformQuaternion(_ cmd: RosTf2TransformFrameCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.tfStaticBit, cmd.quatXMilli, cmd.quatYMilli, cmd.quatZMilli, cmd.quatWMilli)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros_tf2_transform_client_broadcast_transform_quaternion(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func broadcastTransformQuaternion(_ cmd: RosTf2TransformFrameCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return broadcastTransformQuaternion(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros_relay_channel_client_transcode_and_relay_topic")
private func raw_wros_plat_ros_relay_channel_client_transcode_and_relay_topic(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RosRelayChannelClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func transcodeAndRelayTopic(_ cmd: RosRelayTopicCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.topicHashMod, cmd.payloadCapBytes, cmd.bigEndianBit, cmd.rmwWrapBit, cmd.throttleHz)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros_relay_channel_client_transcode_and_relay_topic(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func transcodeAndRelayTopic(_ cmd: RosRelayTopicCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return transcodeAndRelayTopic(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ros_bridge_telemetry_client_decode_bridge_health")
private func raw_wros_plat_ros_bridge_telemetry_client_decode_bridge_health(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RosBridgeTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeBridgeHealth(_ cmd: RosBridgeTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.bridgeDirCode, cmd.txMsgCount, cmd.dropCount, cmd.transcodeLatUs, cmd.clockSkewUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ros_bridge_telemetry_client_decode_bridge_health(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeBridgeHealth(_ cmd: RosBridgeTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeBridgeHealth(cmd, dst: dst, written: &wr)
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
