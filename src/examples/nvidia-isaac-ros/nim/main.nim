# Complete nvidia-isaac-ros Nim guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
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
  if actual.rank != expected.rank: quit(3)
  if actual.dims != expected.dims: quit(3)

checkObs(sampleFrame)
const sampleBe = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x80'u8]
checkObs(sampleBe)
let smp = sampleObservation()
var reenc: array[20, byte]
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
const wsGuest = [0x02'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xe0'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x80'u8, 0x02'u8, 0x00'u8, 0x00'u8]
const wsWire = [0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xe0'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x80'u8, 0x02'u8, 0x00'u8, 0x00'u8]
const wsBad = [0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xe0'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x80'u8, 0x02'u8, 0x00'u8]
var gbuf: array[77, byte]
var wbuf: array[84, byte]
var gw = 0'u64
var ww = 0'u64
if decodeWire(client, 1'u32, false, wsWire, gbuf, gw) != 0'u32 or gw != uint64(wsGuest.len) or not bytesEq(gbuf.toOpenArray(0, int(gw) - 1), wsGuest): quit(10)
if encodeWire(client, 1'u32, false, gbuf.toOpenArray(0, int(gw) - 1), wbuf, ww) != 0'u32 or ww != uint64(wsWire.len) or not bytesEq(wbuf.toOpenArray(0, int(ww) - 1), wsWire): quit(11)
if decodeWire(client, 1'u32, false, wsBad, gbuf, gw) == 0'u32: quit(12)
if DomainDof != 8 or DomainControlHz != 120 or NITROS_GRAPH_UNCONFIGURED != int32(1): quit(13)
if WireTypeCount != 1 or OfficialRecordCount != 18 or RouteCount != 3: quit(14)
if hasOfficialRecord("__wros_nonexistent__") or hasRoute("/__wros_nonexistent__"): quit(15)
if not hasOfficialRecord("isaac_ros_tensor_list_interfaces/TensorShape"): quit(16)
if not hasRoute("/nvidia_isaac_ros/read"): quit(17)
if not hasNativeMethod("NitrosNode::onConfigure") or hasNativeMethod("__wros_nonexistent__"): quit(18)
if not hasNativeGroup("isaac_ros_nitros"): quit(19)
block:
  var sub = initNitrosGraphLifecycleClient(client)
  let cmd = sampleNitrosGraphConfigCmd()
  var bad = cmd; bad.graphStateReq = int32(99)
  var drec: NitrosGraphConfigCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(20)
  if activateNitrosPipeline(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(21)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(22)
  if not decodeNitrosGraphConfigCmd(w24, drec) or drec.graphStateReq != cmd.graphStateReq: quit(23)
  if decodeNitrosGraphConfigCmd(w24.toOpenArray(0, 22), drec): quit(24)
  w24[0] = w24[0] xor 0xff'u8
  if decodeNitrosGraphConfigCmd(w24, drec): quit(25)
  if activateNitrosPipeline(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(26)
block:
  var sub = initVisualSlamTrackingClient(client)
  let cmd = sampleVisualSlamPoseQueryCmd()
  var bad = cmd; bad.trackingOpCode = int32(44)
  var drec: VisualSlamPoseQueryCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(27)
  if runVisualSlamReset(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(28)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(29)
  if not decodeVisualSlamPoseQueryCmd(w24, drec) or drec.trackingOpCode != cmd.trackingOpCode: quit(30)
  if decodeVisualSlamPoseQueryCmd(w24.toOpenArray(0, 22), drec): quit(31)
  w24[0] = w24[0] xor 0xff'u8
  if decodeVisualSlamPoseQueryCmd(w24, drec): quit(32)
  if runVisualSlamReset(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(33)
block:
  var sub = initNvbloxReconstructionClient(client)
  let cmd = sampleNvbloxMeshSliceCmd()
  var bad = cmd; bad.esdfSliceEnable = int32(6)
  var drec: NvbloxMeshSliceCmd
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(34)
  if updateNvbloxEsdfSlice(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(35)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(36)
  if not decodeNvbloxMeshSliceCmd(w24, drec) or drec.esdfSliceEnable != cmd.esdfSliceEnable: quit(37)
  if decodeNvbloxMeshSliceCmd(w24.toOpenArray(0, 22), drec): quit(38)
  w24[0] = w24[0] xor 0xff'u8
  if decodeNvbloxMeshSliceCmd(w24, drec): quit(39)
  if updateNvbloxEsdfSlice(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(40)
block:
  var sub = initNitrosPerfTelemetryClient(client)
  let cmd = sampleNitrosPerfTelemetry()
  var bad = cmd; bad.vslamStateCode = int32(77)
  var drec: NitrosPerfTelemetry
  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64
  if validate(bad) or encode(bad, w24) != 0: quit(41)
  if decodeTensorAndSlamMetrics(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit(42)
  if not validate(cmd) or encode(cmd, w24) != 24: quit(43)
  if not decodeNitrosPerfTelemetry(w24, drec) or drec.vslamStateCode != cmd.vslamStateCode: quit(44)
  if decodeNitrosPerfTelemetry(w24.toOpenArray(0, 22), drec): quit(45)
  w24[0] = w24[0] xor 0xff'u8
  if decodeNitrosPerfTelemetry(w24, drec): quit(46)
  if decodeTensorAndSlamMetrics(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit(47)
var batch48: array[48, byte]; var ap0: array[48, byte]; var ap1: array[48, byte]; var reasm: array[48, byte]
let b1 = sampleVisualSlamPoseQueryCmd(); let b3 = sampleNitrosPerfTelemetry()
if encode(b1, batch48.toOpenArray(0, 23)) != 24 or encode(b3, batch48.toOpenArray(24, 47)) != 24: quit(48)
if agpPageCount(48'u64, 24'u32) != 2'u64: quit(49)
if agpEncodePage(1'u32, 48'u64, 0'u32, batch48.toOpenArray(0, 23), ap0) != 48: quit(50)
if agpEncodePage(1'u32, 48'u64, 24'u32, batch48.toOpenArray(24, 47), ap1) != 48: quit(51)
if agpEncodePage(1'u32, 48'u64, 25'u32, batch48.toOpenArray(0, 23), ap0) != 0: quit(52)
var dp0, dp1: AgpPage
if not agpDecodePage(ap0, dp0) or not agpDecodePage(ap1, dp1) or dp0.flags != 1'u32 or dp0.totalLen != 48'u64 or dp0.payload.len != 24 or dp1.pageOffset != 24'u32: quit(53)
for k in 0 ..< 24: reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]
var d1: VisualSlamPoseQueryCmd; var d3: NitrosPerfTelemetry
if not decodeVisualSlamPoseQueryCmd(reasm.toOpenArray(0, 23), d1) or not decodeNitrosPerfTelemetry(reasm.toOpenArray(24, 47), d3): quit(54)
if d1.trackingOpCode != b1.trackingOpCode or d3.vslamStateCode != b3.vslamStateCode: quit(55)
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
