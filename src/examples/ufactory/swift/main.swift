// Complete ufactory Embedded Swift example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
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
        let cmd = XArmAxisStateModeCmd.sample()
        var bad = cmd; bad.motionEnableBit = 9
        if !cmd.validate() || bad.validate() { return 9 }
        var sub = XArmMotionStateClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.enableAndConfigureMode(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 10 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.enableAndConfigureMode(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 11 }
    }
    do {
        let cmd = XArmServoJointCmd.sample()
        var bad = cmd; bad.servoStreamBit = 8
        if !cmd.validate() || bad.validate() { return 12 }
        var sub = XArmServoMotionClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.sendServoJointSetpoint(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 13 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.sendServoJointSetpoint(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 14 }
    }
    do {
        let cmd = XArmGripperIoCmd.sample()
        var bad = cmd; bad.gripperEnableBit = 6
        if !cmd.validate() || bad.validate() { return 15 }
        var sub = XArmGripperCioClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.controlGripperAndGpio(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 16 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.controlGripperAndGpio(cmd, dst: raw.bindMemory(to: UInt8.self)) }
        if ost == 0 || sub.nextSeq != 2 { return 17 }
    }
    do {
        let cmd = XArmRealtimeTelemetry.sample()
        var bad = cmd; bad.errCode = 4096
        if !cmd.validate() || bad.validate() { return 18 }
        var sub = XArmRealtimeTelemetryClient(capability: 0)
        let bst = withUnsafeMutableBytes(of: &rb) { raw in sub.decodeIoAndErrorState(bad, dst: raw.bindMemory(to: UInt8.self)) }
        if bst != 22 || sub.nextSeq != 1 { return 19 }
        let ost = withUnsafeMutableBytes(of: &rb) { raw in sub.decodeIoAndErrorState(cmd, dst: raw.bindMemory(to: UInt8.self)) }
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
