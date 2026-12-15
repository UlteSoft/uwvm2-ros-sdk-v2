// Complete nvidia-isaac-sim RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
public let wrosDefaultVersion: UInt32 = 262656
public let wrosDefaultProfileId: UInt32 = 3884460128
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 19
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_ISAAC_SIM_4_2_0: UInt32 = 3884460128
public let WROS_WIRE_TYPE_ROSGRAPH_MSGS_CLOCK: UInt32 = 1
public let WROS_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED: Int32 = 0
public let WROS_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING: Int32 = 1
public let WROS_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED: Int32 = 2
public let WROS_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING: Int32 = 3
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE: Int32 = 1
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ: Int32 = 240
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED: Int32 = 1
public let WROS_CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH: Int32 = 4
public let WROS_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING: Int32 = 4
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ: Int32 = 60
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED: Int32 = 1
public let WROS_CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF: Int32 = 21
public let WROS_CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH: Int32 = 4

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
public let wrosDomainControlHz: UInt32 = 240
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 28
public let wrosMujocoNv: Int32 = 27
public let wrosMujocoNu: Int32 = 21
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "SimulationContext::play"
public let ISAAC_SIM_TIMELINE_STOP: Int32 = 0
public let ISAAC_SIM_TIMELINE_PLAY: Int32 = 1
public let ISAAC_SIM_TIMELINE_PAUSE: Int32 = 2
public let ISAAC_SIM_CTRL_POSITION: Int32 = 1
public let ISAAC_SIM_CTRL_VELOCITY: Int32 = 2
public let ISAAC_SIM_SENSOR_RGBD: Int32 = 1
public let ISAAC_SIM_PHYSX_GPU: Int32 = 1
public let ISAAC_SIM_STEP_OK: Int32 = 0

@frozen public struct IsaacSimStepModeCmd {
    public static let magic: Int32 = 1464997633
    public var timelineStateCode: Int32
    public var physxGpuBit: Int32
    public var physicsDtUs: Int32
    public var substepsCnt: Int32
    public var stepFramesCnt: Int32
    public init(timelineStateCode: Int32, physxGpuBit: Int32, physicsDtUs: Int32, substepsCnt: Int32, stepFramesCnt: Int32) {
        self.timelineStateCode = timelineStateCode
        self.physxGpuBit = physxGpuBit
        self.physicsDtUs = physicsDtUs
        self.substepsCnt = substepsCnt
        self.stepFramesCnt = stepFramesCnt
    }
    public static func sample() -> IsaacSimStepModeCmd {
        return IsaacSimStepModeCmd(timelineStateCode: 1, physxGpuBit: 1, physicsDtUs: 4166, substepsCnt: 2, stepFramesCnt: 1)
    }
    public func validate() -> Bool {
        if timelineStateCode < 0 || timelineStateCode > 3 { return false }
        if physxGpuBit < 0 || physxGpuBit > 1 { return false }
        if physicsDtUs < 1000 || physicsDtUs > 50000 { return false }
        if substepsCnt < 1 || substepsCnt > 32 { return false }
        if stepFramesCnt < 0 || stepFramesCnt > 1000 { return false }
        return true
    }
}

@frozen public struct IsaacSimArticulationCmd {
    public static let magic: Int32 = 1464997634
    public var driveModeCode: Int32
    public var jointIndex: Int32
    public var targetPosMrad: Int32
    public var targetVelMradS: Int32
    public var maxEffortMnm: Int32
    public init(driveModeCode: Int32, jointIndex: Int32, targetPosMrad: Int32, targetVelMradS: Int32, maxEffortMnm: Int32) {
        self.driveModeCode = driveModeCode
        self.jointIndex = jointIndex
        self.targetPosMrad = targetPosMrad
        self.targetVelMradS = targetVelMradS
        self.maxEffortMnm = maxEffortMnm
    }
    public static func sample() -> IsaacSimArticulationCmd {
        return IsaacSimArticulationCmd(driveModeCode: 1, jointIndex: 3, targetPosMrad: 785, targetVelMradS: 1200, maxEffortMnm: 25000)
    }
    public func validate() -> Bool {
        if driveModeCode < 1 || driveModeCode > 3 { return false }
        if jointIndex < 0 || jointIndex > 31 { return false }
        if targetPosMrad < -3142 || targetPosMrad > 3142 { return false }
        if targetVelMradS < -8000 || targetVelMradS > 8000 { return false }
        if maxEffortMnm < 0 || maxEffortMnm > 200000 { return false }
        return true
    }
}

@frozen public struct IsaacSimSensorRigCmd {
    public static let magic: Int32 = 1464997635
    public var rtxLidarEnable: Int32
    public var rgbdCameraEnable: Int32
    public var renderWidthPx: Int32
    public var renderHeightPx: Int32
    public var publishFpsHz: Int32
    public init(rtxLidarEnable: Int32, rgbdCameraEnable: Int32, renderWidthPx: Int32, renderHeightPx: Int32, publishFpsHz: Int32) {
        self.rtxLidarEnable = rtxLidarEnable
        self.rgbdCameraEnable = rgbdCameraEnable
        self.renderWidthPx = renderWidthPx
        self.renderHeightPx = renderHeightPx
        self.publishFpsHz = publishFpsHz
    }
    public static func sample() -> IsaacSimSensorRigCmd {
        return IsaacSimSensorRigCmd(rtxLidarEnable: 1, rgbdCameraEnable: 1, renderWidthPx: 640, renderHeightPx: 480, publishFpsHz: 30)
    }
    public func validate() -> Bool {
        if rtxLidarEnable < 0 || rtxLidarEnable > 1 { return false }
        if rgbdCameraEnable < 0 || rgbdCameraEnable > 1 { return false }
        if renderWidthPx < 64 || renderWidthPx > 1920 { return false }
        if renderHeightPx < 64 || renderHeightPx > 1080 { return false }
        if publishFpsHz < 5 || publishFpsHz > 120 { return false }
        return true
    }
}

@frozen public struct IsaacSimPhysicsTelemetry {
    public static let magic: Int32 = 1464997636
    public var timelineStateCode: Int32
    public var simSec: Int32
    public var simSubsecUs: Int32
    public var physxStepUs: Int32
    public var activeContacts: Int32
    public init(timelineStateCode: Int32, simSec: Int32, simSubsecUs: Int32, physxStepUs: Int32, activeContacts: Int32) {
        self.timelineStateCode = timelineStateCode
        self.simSec = simSec
        self.simSubsecUs = simSubsecUs
        self.physxStepUs = physxStepUs
        self.activeContacts = activeContacts
    }
    public static func sample() -> IsaacSimPhysicsTelemetry {
        return IsaacSimPhysicsTelemetry(timelineStateCode: 1, simSec: 42, simSubsecUs: 50000, physxStepUs: 1250, activeContacts: 4)
    }
    public func validate() -> Bool {
        if timelineStateCode < 0 || timelineStateCode > 3 { return false }
        if simSec < 0 || simSec > 8640000 { return false }
        if simSubsecUs < 0 || simSubsecUs > 999999 { return false }
        if physxStepUs < 10 || physxStepUs > 50000 { return false }
        if activeContacts < 0 || activeContacts > 10000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_isaac_sim_timeline_client_set_simulation_timeline")
private func raw_wros_plat_isaac_sim_timeline_client_set_simulation_timeline(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct IsaacSimTimelineClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setSimulationTimeline(_ cmd: IsaacSimStepModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.timelineStateCode, cmd.physxGpuBit, cmd.physicsDtUs, cmd.substepsCnt, cmd.stepFramesCnt)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_isaac_sim_timeline_client_set_simulation_timeline(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setSimulationTimeline(_ cmd: IsaacSimStepModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setSimulationTimeline(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_isaac_sim_articulation_client_command_articulation_joints")
private func raw_wros_plat_isaac_sim_articulation_client_command_articulation_joints(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct IsaacSimArticulationClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func commandArticulationJoints(_ cmd: IsaacSimArticulationCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.driveModeCode, cmd.jointIndex, cmd.targetPosMrad, cmd.targetVelMradS, cmd.maxEffortMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_isaac_sim_articulation_client_command_articulation_joints(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func commandArticulationJoints(_ cmd: IsaacSimArticulationCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return commandArticulationJoints(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig")
private func raw_wros_plat_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct IsaacSimSensorCaptureClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureRtxSensorRig(_ cmd: IsaacSimSensorRigCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rtxLidarEnable, cmd.rgbdCameraEnable, cmd.renderWidthPx, cmd.renderHeightPx, cmd.publishFpsHz)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureRtxSensorRig(_ cmd: IsaacSimSensorRigCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureRtxSensorRig(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry")
private func raw_wros_plat_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct IsaacSimPhysicsTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeSimClockTelemetry(_ cmd: IsaacSimPhysicsTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.timelineStateCode, cmd.simSec, cmd.simSubsecUs, cmd.physxStepUs, cmd.activeContacts)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeSimClockTelemetry(_ cmd: IsaacSimPhysicsTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeSimClockTelemetry(cmd, dst: dst, written: &wr)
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
