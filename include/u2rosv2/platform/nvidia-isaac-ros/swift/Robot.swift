// Complete nvidia-isaac-ros RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
public let wrosDefaultVersion: UInt32 = 196864
public let wrosDefaultProfileId: UInt32 = 3259767355
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_ISAAC_ROS_3_1_0: UInt32 = 3259767355
public let WROS_WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE: UInt32 = 1
public let WROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN: Int32 = 0
public let WROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS: Int32 = 1
public let WROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED: Int32 = 2
public let WROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32: Int32 = 9
public let WROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8: Int32 = 2
public let WROS_CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST: Int32 = 1000
public let WROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT: Int32 = 2
public let WROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED: Int32 = 1
public let WROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST: Int32 = 3
public let WROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64: Int32 = 10
public let WROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32: Int32 = 5
public let WROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED: Int32 = 0
public let WROS_CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST: Int32 = 0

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
public let wrosDomainControlHz: UInt32 = 120
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 7
public let wrosMujocoNv: Int32 = 7
public let wrosMujocoNu: Int32 = 7
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "NitrosNode::onConfigure"
public let NITROS_GRAPH_UNCONFIGURED: Int32 = 1
public let NITROS_GRAPH_ACTIVE: Int32 = 3
public let NITROS_GPU_ZERO_COPY: Int32 = 1
public let VSLAM_TRACKING_OK: Int32 = 1
public let VSLAM_TRACKING_LOST: Int32 = 2
public let NVBLOX_ESDF_READY: Int32 = 1
public let APRILTAG_DETECTOR_ON: Int32 = 1
public let ISAAC_ROS_SUCCESS: Int32 = 0

@frozen public struct NitrosGraphConfigCmd {
    public static let magic: Int32 = 1464997377
    public var graphStateReq: Int32
    public var zeroCopyGpuBit: Int32
    public var poolSlotsCnt: Int32
    public var cudaDeviceIdx: Int32
    public var fpsTargetHz: Int32
    public init(graphStateReq: Int32, zeroCopyGpuBit: Int32, poolSlotsCnt: Int32, cudaDeviceIdx: Int32, fpsTargetHz: Int32) {
        self.graphStateReq = graphStateReq
        self.zeroCopyGpuBit = zeroCopyGpuBit
        self.poolSlotsCnt = poolSlotsCnt
        self.cudaDeviceIdx = cudaDeviceIdx
        self.fpsTargetHz = fpsTargetHz
    }
    public static func sample() -> NitrosGraphConfigCmd {
        return NitrosGraphConfigCmd(graphStateReq: 3, zeroCopyGpuBit: 1, poolSlotsCnt: 32, cudaDeviceIdx: 0, fpsTargetHz: 60)
    }
    public func validate() -> Bool {
        if graphStateReq < 1 || graphStateReq > 4 { return false }
        if zeroCopyGpuBit < 0 || zeroCopyGpuBit > 1 { return false }
        if poolSlotsCnt < 4 || poolSlotsCnt > 128 { return false }
        if cudaDeviceIdx < 0 || cudaDeviceIdx > 7 { return false }
        if fpsTargetHz < 10 || fpsTargetHz > 240 { return false }
        return true
    }
}

@frozen public struct VisualSlamPoseQueryCmd {
    public static let magic: Int32 = 1464997378
    public var trackingOpCode: Int32
    public var imuFusionBit: Int32
    public var initXMm: Int32
    public var initYMm: Int32
    public var initYawMrad: Int32
    public init(trackingOpCode: Int32, imuFusionBit: Int32, initXMm: Int32, initYMm: Int32, initYawMrad: Int32) {
        self.trackingOpCode = trackingOpCode
        self.imuFusionBit = imuFusionBit
        self.initXMm = initXMm
        self.initYMm = initYMm
        self.initYawMrad = initYawMrad
    }
    public static func sample() -> VisualSlamPoseQueryCmd {
        return VisualSlamPoseQueryCmd(trackingOpCode: 1, imuFusionBit: 1, initXMm: 0, initYMm: 0, initYawMrad: 0)
    }
    public func validate() -> Bool {
        if trackingOpCode < 0 || trackingOpCode > 4 { return false }
        if imuFusionBit < 0 || imuFusionBit > 1 { return false }
        if initXMm < -100000 || initXMm > 100000 { return false }
        if initYMm < -100000 || initYMm > 100000 { return false }
        if initYawMrad < -3142 || initYawMrad > 3142 { return false }
        return true
    }
}

@frozen public struct NvbloxMeshSliceCmd {
    public static let magic: Int32 = 1464997379
    public var esdfSliceEnable: Int32
    public var voxelSizeMm: Int32
    public var sliceHeightMm: Int32
    public var clearRadiusMm: Int32
    public var meshRateHz: Int32
    public init(esdfSliceEnable: Int32, voxelSizeMm: Int32, sliceHeightMm: Int32, clearRadiusMm: Int32, meshRateHz: Int32) {
        self.esdfSliceEnable = esdfSliceEnable
        self.voxelSizeMm = voxelSizeMm
        self.sliceHeightMm = sliceHeightMm
        self.clearRadiusMm = clearRadiusMm
        self.meshRateHz = meshRateHz
    }
    public static func sample() -> NvbloxMeshSliceCmd {
        return NvbloxMeshSliceCmd(esdfSliceEnable: 1, voxelSizeMm: 50, sliceHeightMm: 450, clearRadiusMm: 8000, meshRateHz: 10)
    }
    public func validate() -> Bool {
        if esdfSliceEnable < 0 || esdfSliceEnable > 1 { return false }
        if voxelSizeMm < 10 || voxelSizeMm > 500 { return false }
        if sliceHeightMm < -500 || sliceHeightMm > 3000 { return false }
        if clearRadiusMm < 500 || clearRadiusMm > 50000 { return false }
        if meshRateHz < 1 || meshRateHz > 60 { return false }
        return true
    }
}

@frozen public struct NitrosPerfTelemetry {
    public static let magic: Int32 = 1464997380
    public var vslamStateCode: Int32
    public var trackedFeatures: Int32
    public var tensorHeightPx: Int32
    public var tensorWidthPx: Int32
    public var pipelineLatUs: Int32
    public init(vslamStateCode: Int32, trackedFeatures: Int32, tensorHeightPx: Int32, tensorWidthPx: Int32, pipelineLatUs: Int32) {
        self.vslamStateCode = vslamStateCode
        self.trackedFeatures = trackedFeatures
        self.tensorHeightPx = tensorHeightPx
        self.tensorWidthPx = tensorWidthPx
        self.pipelineLatUs = pipelineLatUs
    }
    public static func sample() -> NitrosPerfTelemetry {
        return NitrosPerfTelemetry(vslamStateCode: 1, trackedFeatures: 420, tensorHeightPx: 480, tensorWidthPx: 640, pipelineLatUs: 4800)
    }
    public func validate() -> Bool {
        if vslamStateCode < 0 || vslamStateCode > 4 { return false }
        if trackedFeatures < 0 || trackedFeatures > 8192 { return false }
        if tensorHeightPx < 64 || tensorHeightPx > 4096 { return false }
        if tensorWidthPx < 64 || tensorWidthPx > 4096 { return false }
        if pipelineLatUs < 100 || pipelineLatUs > 100000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_nitros_graph_lifecycle_client_activate_nitros_pipeline")
private func raw_wros_plat_nitros_graph_lifecycle_client_activate_nitros_pipeline(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NitrosGraphLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func activateNitrosPipeline(_ cmd: NitrosGraphConfigCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.graphStateReq, cmd.zeroCopyGpuBit, cmd.poolSlotsCnt, cmd.cudaDeviceIdx, cmd.fpsTargetHz)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nitros_graph_lifecycle_client_activate_nitros_pipeline(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func activateNitrosPipeline(_ cmd: NitrosGraphConfigCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return activateNitrosPipeline(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_visual_slam_tracking_client_run_visual_slam_reset")
private func raw_wros_plat_visual_slam_tracking_client_run_visual_slam_reset(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct VisualSlamTrackingClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func runVisualSlamReset(_ cmd: VisualSlamPoseQueryCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.trackingOpCode, cmd.imuFusionBit, cmd.initXMm, cmd.initYMm, cmd.initYawMrad)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_visual_slam_tracking_client_run_visual_slam_reset(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func runVisualSlamReset(_ cmd: VisualSlamPoseQueryCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return runVisualSlamReset(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_nvblox_reconstruction_client_update_nvblox_esdf_slice")
private func raw_wros_plat_nvblox_reconstruction_client_update_nvblox_esdf_slice(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NvbloxReconstructionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func updateNvbloxEsdfSlice(_ cmd: NvbloxMeshSliceCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.esdfSliceEnable, cmd.voxelSizeMm, cmd.sliceHeightMm, cmd.clearRadiusMm, cmd.meshRateHz)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nvblox_reconstruction_client_update_nvblox_esdf_slice(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func updateNvbloxEsdfSlice(_ cmd: NvbloxMeshSliceCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return updateNvbloxEsdfSlice(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics")
private func raw_wros_plat_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct NitrosPerfTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeTensorAndSlamMetrics(_ cmd: NitrosPerfTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.vslamStateCode, cmd.trackedFeatures, cmd.tensorHeightPx, cmd.tensorWidthPx, cmd.pipelineLatUs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeTensorAndSlamMetrics(_ cmd: NitrosPerfTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeTensorAndSlamMetrics(cmd, dst: dst, written: &wr)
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
