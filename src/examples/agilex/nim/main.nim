# Complete agilex Nim guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs
import wros_platform_robot

proc bytesEq(a, b: openArray[byte]): bool =
  if a.len != b.len: return false
  for i in 0 ..< a.len:
    if a[i] != b[i]: return false
  true

proc checkObs(frame: openArray[byte]) =
  let expected = sampleObservation()
  var actual: ObservationRecord
  if not decodeObservation(frame, actual): quit(1)
  if decodeObservation(frame.toOpenArray(0, frame.len - 2), actual): quit(2)
  if actual.soc != expected.soc: quit(3)
  if actual.battery_voltage != expected.battery_voltage: quit(3)
  if actual.battery_current != expected.battery_current: quit(3)
  if actual.alarm_status_1 != expected.alarm_status_1: quit(3)

checkObs(sampleFrame)
let smp = sampleObservation()
var reenc: array[44, byte]
if encodeObservation(smp, reenc) != sampleFrame.len or not bytesEq(reenc, sampleFrame): quit(4)

const payload = [0x11'u8, 0x22'u8, 0x33'u8, 0x44'u8]
var env: array[12, byte]
if driverEncodeCommand(42'u64, payload, env) != 12: quit(5)
var seqOut = 0'u64
var backOut: seq[byte] = @[]
if not driverDecodeFeedback(env, seqOut, backOut) or seqOut != 42'u64 or not bytesEq(backOut, payload): quit(6)
if driverDecodeFeedback(env.toOpenArray(0, 6), seqOut, backOut): quit(7)

let client = initRobotClient(0'u32, 0'u64)
if version(client) != DefaultVersion: quit(8)
if profile(client) != DefaultProfileId: quit(9)
const wsGuest = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
const wsWire = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
const wsBad = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
var gbuf: array[88, byte]
var wbuf: array[88, byte]
var gw = 0'u64
var ww = 0'u64
if decodeWire(client, 330273489'u32, false, wsWire, gbuf, gw) != 0'u32 or gw != uint64(wsGuest.len) or not bytesEq(gbuf.toOpenArray(0, int(gw) - 1), wsGuest): quit(10)
if encodeWire(client, 330273489'u32, false, gbuf.toOpenArray(0, int(gw) - 1), wbuf, ww) != 0'u32 or ww != uint64(wsWire.len) or not bytesEq(wbuf.toOpenArray(0, int(ww) - 1), wsWire): quit(11)
if decodeWire(client, 330273489'u32, false, wsBad, gbuf, gw) == 0'u32: quit(12)
if DomainDof != 6 or DomainControlHz != 200 or AGILEX_CTRL_IDLE != int32(0): quit(13)
if WireTypeCount != 20 or OfficialRecordCount != 20 or RouteCount != 89: quit(14)
if hasOfficialRecord("__wros_nonexistent__") or hasRoute("/__wros_nonexistent__"): quit(15)
if not hasOfficialRecord("builtin_interfaces/msg/Time"): quit(16)
if not hasRoute("/bunker_rc_state"): quit(17)
if not hasNativeMethod("ScoutBase::Connect") or hasNativeMethod("__wros_nonexistent__"): quit(18)
if not hasNativeGroup("scout_msgs"): quit(19)
block:
  var sub = initAgilexChassisModeClient(client)
  let cmd = sampleAgilexChassisModeCmd()
  var bad = cmd; bad.ctrlModeCode = int32(42)
  var drec: AgilexChassisModeCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(20)
  if enableCanControlMode(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(21)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(22)
  if not decodeAgilexChassisModeCmd(w24, drec) or drec.ctrlModeCode != cmd.ctrlModeCode: quit(23)
  if decodeAgilexChassisModeCmd(w24.toOpenArray(0, 22), drec): quit(24)
  w24[0] = w24[0] xor 0xff'u8
  if decodeAgilexChassisModeCmd(w24, drec): quit(25)
  if enableCanControlMode(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(26)
block:
  var sub = initAgilexMobilityArmClient(client)
  let cmd = sampleAgilexTwistArmCmd()
  var bad = cmd; bad.driveModeCode = int32(15)
  var drec: AgilexTwistArmCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(27)
  if sendMotionTwistOrJoint(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(28)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(29)
  if not decodeAgilexTwistArmCmd(w24, drec) or drec.driveModeCode != cmd.driveModeCode: quit(30)
  if decodeAgilexTwistArmCmd(w24.toOpenArray(0, 22), drec): quit(31)
  w24[0] = w24[0] xor 0xff'u8
  if decodeAgilexTwistArmCmd(w24, drec): quit(32)
  if sendMotionTwistOrJoint(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(33)
block:
  var sub = initAgilexPiperGripperClient(client)
  let cmd = sampleAgilexPiperGripperCmd()
  var bad = cmd; bad.gripperEnableFlag = int32(5)
  var drec: AgilexPiperGripperCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(34)
  if setGripperAndLights(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(35)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(36)
  if not decodeAgilexPiperGripperCmd(w24, drec) or drec.gripperEnableFlag != cmd.gripperEnableFlag: quit(37)
  if decodeAgilexPiperGripperCmd(w24.toOpenArray(0, 22), drec): quit(38)
  w24[0] = w24[0] xor 0xff'u8
  if decodeAgilexPiperGripperCmd(w24, drec): quit(39)
  if setGripperAndLights(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(40)
block:
  var sub = initAgilexPlatformTelemetryClient(client)
  let cmd = sampleAgilexPlatformTelemetry()
  var bad = cmd; bad.ctrlModeCode = int32(22)
  var drec: AgilexPlatformTelemetry
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(41)
  if decodeBmsAndMotion(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(42)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(43)
  if not decodeAgilexPlatformTelemetry(w24, drec) or drec.ctrlModeCode != cmd.ctrlModeCode: quit(44)
  if decodeAgilexPlatformTelemetry(w24.toOpenArray(0, 22), drec): quit(45)
  w24[0] = w24[0] xor 0xff'u8
  if decodeAgilexPlatformTelemetry(w24, drec): quit(46)
  if decodeBmsAndMotion(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(47)
var batch48: array[48, byte]; var ap0: array[48, byte]; var ap1: array[48, byte]; var reasm: array[48, byte]
let b1 = sampleAgilexTwistArmCmd(); let b3 = sampleAgilexPlatformTelemetry()
if encode(b1, batch48.toOpenArray(0, 23)) != 24 or encode(b3, batch48.toOpenArray(24, 47)) != 24: quit(48)
if agpPageCount(48'u64, 24'u32) != 2'u64: quit(49)
if agpEncodePage(1'u32, 48'u64, 0'u32, batch48.toOpenArray(0, 23), ap0) != 48: quit(50)
if agpEncodePage(1'u32, 48'u64, 24'u32, batch48.toOpenArray(24, 47), ap1) != 48: quit(51)
if agpEncodePage(1'u32, 48'u64, 25'u32, batch48.toOpenArray(0, 23), ap0) != 0: quit(52)
var dp0, dp1: AgpPage
if not agpDecodePage(ap0, dp0) or not agpDecodePage(ap1, dp1) or dp0.flags != 1'u32 or dp0.totalLen != 48'u64 or dp0.payload.len != 24 or dp1.pageOffset != 24'u32: quit(53)
for k in 0 ..< 24: reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]
var d1: AgilexTwistArmCmd; var d3: AgilexPlatformTelemetry
if not decodeAgilexTwistArmCmd(reasm.toOpenArray(0, 23), d1) or not decodeAgilexPlatformTelemetry(reasm.toOpenArray(24, 47), d3): quit(54)
if d1.driveModeCode != b1.driveModeCode or d3.ctrlModeCode != b3.ctrlModeCode: quit(55)
if agpDecodePage(ap0.toOpenArray(0, 22), dp0): quit(56)
ap0[0] = 0x42'u8
if agpDecodePage(ap0, dp0): quit(57)
if MujocoSubmitBytes != 288 or MujocoResultBytes != 40 or not mujocoAdmitTargetMrad(500'i32) or mujocoAdmitTargetMrad(2000'i32): quit(58)
if mujocoComputePdMilli(500'i32, 100'i32, 200'i32) != 780'i32 or mujocoComputePdMilli(-500'i32, 100'i32, 200'i32) != -1000'i32: quit(59)
var mjBuf: array[288, byte]
if mujocoEncodeDriverSubmit(7'u64, 1000000'u64, 2000'i32, mjBuf) != 0: quit(60)
if mujocoEncodeDriverSubmit(7'u64, 1000000'u64, 500'i32, mjBuf) != 288 or mjBuf[262] != 0xe0'u8 or mjBuf[263] != 0x3f'u8: quit(61)
var mjR40: array[40, byte]
mjR40[8] = 16'u8; mjR40[16] = 7'u8
var mjRes: MujocoDriverResult
if not mujocoDecodeDriverResult(mjR40, mjRes) or mjRes.remoteStatus != 0'u64 or mjRes.bodyLen != 16'u64 or mjRes.echoedSeq != 7'u64: quit(62)
if mujocoDecodeDriverResult(mjR40.toOpenArray(0, 22), mjRes): quit(63)
