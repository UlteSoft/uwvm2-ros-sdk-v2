// Complete nvidia-groot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 3366076661
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_GROOT_1_0_0: UInt32 = 3366076661
public let WROS_WIRE_TYPE_DROID_OBSERVATION_STATE: UInt32 = 1
public let WROS_CONST_GR00T_EMBODIMENTTAG_GR1: Int32 = 1
public let WROS_CONST_GR00T_EMBODIMENTTAG_OXE_DROID: Int32 = 2
public let WROS_CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT: Int32 = 31
public let WROS_CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON: Int32 = 16
public let WROS_CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST: Int32 = 4
public let WROS_CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES: Int32 = 68
public let WROS_CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE: Int32 = 1
public let WROS_CONST_GR00T_ACTIONCHUNK_MAX_DOF: Int32 = 32
public let WROS_CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID: Int32 = 24
public let WROS_CONST_GR00T_EMBODIMENTTAG_UNITREE_G1: Int32 = 28
public let WROS_CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS: Int32 = 16
public let WROS_CONST_GR00T_POLICYMETADATA_INFERENCE_HZ: Int32 = 50
public let WROS_CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE: Int32 = 0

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
public let wrosDomainDof: UInt32 = 16
public let wrosDomainControlHz: UInt32 = 100
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 36
public let wrosMujocoNv: Int32 = 35
public let wrosMujocoNu: Int32 = 29
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "Gr00tPolicy::load_from_pretrained"
public let GROOT_POLICY_IDLE: Int32 = 0
public let GROOT_POLICY_WARMUP: Int32 = 1
public let GROOT_POLICY_INFER: Int32 = 2
public let GROOT_EMBODIMENT_GR1: Int32 = 1
public let GROOT_EMBODIMENT_FRANKA: Int32 = 2
public let GROOT_DIFFUSION_STEPS_4: Int32 = 4
public let GROOT_CHUNK_READY: Int32 = 1
public let GROOT_SAFETY_CLAMP_ON: Int32 = 1

@frozen public struct GrootPolicyConfigCmd {
    public static let magic: Int32 = 1464997121
    public var policyModeCode: Int32
    public var embodimentId: Int32
    public var denoisingSteps: Int32
    public var actionHorizon: Int32
    public var safetyClampBit: Int32
    public init(policyModeCode: Int32, embodimentId: Int32, denoisingSteps: Int32, actionHorizon: Int32, safetyClampBit: Int32) {
        self.policyModeCode = policyModeCode
        self.embodimentId = embodimentId
        self.denoisingSteps = denoisingSteps
        self.actionHorizon = actionHorizon
        self.safetyClampBit = safetyClampBit
    }
    public static func sample() -> GrootPolicyConfigCmd {
        return GrootPolicyConfigCmd(policyModeCode: 2, embodimentId: 1, denoisingSteps: 4, actionHorizon: 16, safetyClampBit: 1)
    }
    public func validate() -> Bool {
        if policyModeCode < 0 || policyModeCode > 3 { return false }
        if embodimentId < 1 || embodimentId > 16 { return false }
        if denoisingSteps < 1 || denoisingSteps > 16 { return false }
        if actionHorizon < 1 || actionHorizon > 32 { return false }
        if safetyClampBit < 0 || safetyClampBit > 1 { return false }
        return true
    }
}

@frozen public struct GrootActionChunkCmd {
    public static let magic: Int32 = 1464997122
    public var horizonStepIdx: Int32
    public var dofChannelIdx: Int32
    public var deltaQMrad: Int32
    public var eefVelMmS: Int32
    public var confidencePermille: Int32
    public init(horizonStepIdx: Int32, dofChannelIdx: Int32, deltaQMrad: Int32, eefVelMmS: Int32, confidencePermille: Int32) {
        self.horizonStepIdx = horizonStepIdx
        self.dofChannelIdx = dofChannelIdx
        self.deltaQMrad = deltaQMrad
        self.eefVelMmS = eefVelMmS
        self.confidencePermille = confidencePermille
    }
    public static func sample() -> GrootActionChunkCmd {
        return GrootActionChunkCmd(horizonStepIdx: 0, dofChannelIdx: 2, deltaQMrad: 85, eefVelMmS: 220, confidencePermille: 940)
    }
    public func validate() -> Bool {
        if horizonStepIdx < 0 || horizonStepIdx > 15 { return false }
        if dofChannelIdx < 0 || dofChannelIdx > 15 { return false }
        if deltaQMrad < -500 || deltaQMrad > 500 { return false }
        if eefVelMmS < -800 || eefVelMmS > 800 { return false }
        if confidencePermille < 100 || confidencePermille > 1000 { return false }
        return true
    }
}

@frozen public struct GrootObservationTokenCmd {
    public static let magic: Int32 = 1464997123
    public var cameraRigMask: Int32
    public var imgWidthPx: Int32
    public var imgHeightPx: Int32
    public var proprioDim: Int32
    public var promptHashId: Int32
    public init(cameraRigMask: Int32, imgWidthPx: Int32, imgHeightPx: Int32, proprioDim: Int32, promptHashId: Int32) {
        self.cameraRigMask = cameraRigMask
        self.imgWidthPx = imgWidthPx
        self.imgHeightPx = imgHeightPx
        self.proprioDim = proprioDim
        self.promptHashId = promptHashId
    }
    public static func sample() -> GrootObservationTokenCmd {
        return GrootObservationTokenCmd(cameraRigMask: 3, imgWidthPx: 224, imgHeightPx: 224, proprioDim: 17, promptHashId: 4201)
    }
    public func validate() -> Bool {
        if cameraRigMask < 1 || cameraRigMask > 15 { return false }
        if imgWidthPx < 64 || imgWidthPx > 1280 { return false }
        if imgHeightPx < 64 || imgHeightPx > 720 { return false }
        if proprioDim < 7 || proprioDim > 64 { return false }
        if promptHashId < 1 || promptHashId > 999999 { return false }
        return true
    }
}

@frozen public struct GrootInferenceTelemetry {
    public static let magic: Int32 = 1464997124
    public var policyStateCode: Int32
    public var inferLatencyUs: Int32
    public var activeHorizonLen: Int32
    public var proprioQMrad: Int32
    public var clampTriggeredBit: Int32
    public init(policyStateCode: Int32, inferLatencyUs: Int32, activeHorizonLen: Int32, proprioQMrad: Int32, clampTriggeredBit: Int32) {
        self.policyStateCode = policyStateCode
        self.inferLatencyUs = inferLatencyUs
        self.activeHorizonLen = activeHorizonLen
        self.proprioQMrad = proprioQMrad
        self.clampTriggeredBit = clampTriggeredBit
    }
    public static func sample() -> GrootInferenceTelemetry {
        return GrootInferenceTelemetry(policyStateCode: 2, inferLatencyUs: 14500, activeHorizonLen: 16, proprioQMrad: 410, clampTriggeredBit: 0)
    }
    public func validate() -> Bool {
        if policyStateCode < 0 || policyStateCode > 3 { return false }
        if inferLatencyUs < 100 || inferLatencyUs > 100000 { return false }
        if activeHorizonLen < 1 || activeHorizonLen > 32 { return false }
        if proprioQMrad < -3142 || proprioQMrad > 3142 { return false }
        if clampTriggeredBit < 0 || clampTriggeredBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy")
private func raw_wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct GrootPolicyLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func loadAndWarmupPolicy(_ cmd: GrootPolicyConfigCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.policyModeCode, cmd.embodimentId, cmd.denoisingSteps, cmd.actionHorizon, cmd.safetyClampBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func loadAndWarmupPolicy(_ cmd: GrootPolicyConfigCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return loadAndWarmupPolicy(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk")
private func raw_wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct GrootActionChunkClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func validateAndDispatchActionChunk(_ cmd: GrootActionChunkCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.horizonStepIdx, cmd.dofChannelIdx, cmd.deltaQMrad, cmd.eefVelMmS, cmd.confidencePermille)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func validateAndDispatchActionChunk(_ cmd: GrootActionChunkCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return validateAndDispatchActionChunk(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_groot_observation_token_client_encode_multi_modal_observation")
private func raw_wros_plat_groot_observation_token_client_encode_multi_modal_observation(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct GrootObservationTokenClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func encodeMultiModalObservation(_ cmd: GrootObservationTokenCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.cameraRigMask, cmd.imgWidthPx, cmd.imgHeightPx, cmd.proprioDim, cmd.promptHashId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_groot_observation_token_client_encode_multi_modal_observation(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func encodeMultiModalObservation(_ cmd: GrootObservationTokenCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return encodeMultiModalObservation(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_groot_inference_telemetry_client_monitor_policy_latency")
private func raw_wros_plat_groot_inference_telemetry_client_monitor_policy_latency(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct GrootInferenceTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func monitorPolicyLatency(_ cmd: GrootInferenceTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.policyStateCode, cmd.inferLatencyUs, cmd.activeHorizonLen, cmd.proprioQMrad, cmd.clampTriggeredBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_groot_inference_telemetry_client_monitor_policy_latency(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func monitorPolicyLatency(_ cmd: GrootInferenceTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return monitorPolicyLatency(cmd, dst: dst, written: &wr)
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
