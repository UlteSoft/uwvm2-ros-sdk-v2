// Complete elephant Embedded Swift example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
@_cdecl("wros_swift_platform_main")
public func platformMain() -> Int32 {
    if wrosVerifyPlatformSample(0) != 1 { return 1 }
    if wrosVerifyPlatformSample(1) != 1 { return 2 }
    if wrosPlatformVersion() != wrosDefaultVersion { return 3 }
    if wrosPlatformProfile() != wrosDefaultProfileId { return 4 }
    if wrosVerifyRobotClient() != 1 { return 5 }
    if wrosVerifyAgp() != 1 { return 6 }
    if wrosVerifyParity() != 1 { return 7 }
    if wrosDomainDofQuery() != wrosDomainDof || wrosDomainControlHzQuery() != wrosDomainControlHz { return 8 }
    var rb: (UInt64, UInt64, UInt64, UInt64) = (0, 0, 0, 0)
    do {
        let cmd = MyCobotPowerModeCmd.sample()
        var bad = cmd; bad.powerOnBit = 8
        if !cmd.validate() || bad.validate() { return 9 }
        var sub = MyCobotPowerServoClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.powerOnAndEnableFreshMode(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 10 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.powerOnAndEnableFreshMode(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 11 }
    }
    do {
        let cmd = MyCobotAnglesSpeedCmd.sample()
        var bad = cmd; bad.servoId = 32
        if !cmd.validate() || bad.validate() { return 12 }
        var sub = MyCobotJointAnglesClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.sendJointAngles(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 13 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.sendJointAngles(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 14 }
    }
    do {
        let cmd = MyCobotGripperIoCmd.sample()
        var bad = cmd; bad.gripperStateCode = 7
        if !cmd.validate() || bad.validate() { return 15 }
        var sub = MyCobotGripperPumpClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.controlGripperAndPump(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 16 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.controlGripperAndPump(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 17 }
    }
    do {
        let cmd = MyCobotStatusTelemetry.sample()
        var bad = cmd; bad.powerStatusBit = 9
        if !cmd.validate() || bad.validate() { return 18 }
        var sub = MyCobotStatusTelemetryClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.decodePumpAndServoState(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 19 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.decodePumpAndServoState(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 20 }
    }
    if wrosVerifyDomainWorkflow() != 1 { return 21 }
    if wrosHasFirstNativeMethod() != 1 || !wrosHasNativeMethod(wrosFirstNativeMethod) || wrosHasNativeMethod("__wros_nonexistent__") { return 22 }
    if wrosVerifyMujocoProtocol() != 1 || wrosMujocoSubmitBytes != 288 || wrosMujocoAdmitTargetMrad(500) != 1 || wrosMujocoAdmitTargetMrad(2000) != 0 || wrosMujocoComputePdMilli(500, 100, 200) != 780 { return 23 }
    var mjBuf: ((UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64)) = ((0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0))
    let mjN = withUnsafeMutableBytes(of: &mjBuf) { raw in wrosMujocoEncodeDriverSubmit(7, 1_000_000, 500, raw.baseAddress!.assumingMemoryBound(to: UInt8.self), 288) }
    if mjN != 288 { return 24 }
    let f64Ok = withUnsafeBytes(of: &mjBuf) { raw in let p = raw.baseAddress!.assumingMemoryBound(to: UInt8.self); return p[262] == 0xe0 && p[263] == 0x3f }
    if !f64Ok { return 25 }
    var mjR40: (UInt64, UInt64, UInt64, UInt64, UInt64) = (0, 16, 7, 0, 0)
    var mjSt: UInt64 = 1; var mjBl: UInt64 = 0; var mjSq: UInt64 = 0
    let mjDok = withUnsafeBytes(of: &mjR40) { raw in wrosMujocoDecodeDriverResult(raw.baseAddress!.assumingMemoryBound(to: UInt8.self), 40, &mjSt, &mjBl, &mjSq) }
    if mjDok != 1 || mjSt != 0 || mjBl != 16 || mjSq != 7 { return 26 }
    return 0
}
