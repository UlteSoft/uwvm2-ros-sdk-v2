package u2rosv2.platform.franka

class KotlinRobotClient(val memoryIndex: Int = 0, val capability: Long = 0L) {
    private val inner = Robot.RobotClient(memoryIndex, capability)
    val lastStatus: Int get() = inner.lastStatus
    val lastWritten: Int get() = inner.lastWritten
    val wireTypeCount: Int get() = Robot.WIRE_TYPE_COUNT
    val profileCount: Int get() = Robot.PROFILE_COUNT
    val officialRecordCount: Int get() = Robot.OFFICIAL_RECORD_COUNT
    val officialConstantCount: Int get() = Robot.OFFICIAL_CONSTANT_COUNT
    val routeCount: Int get() = Robot.ROUTE_COUNT
    val feedbackRouteCount: Int get() = Robot.FEEDBACK_ROUTE_COUNT
    val commandRouteCount: Int get() = Robot.COMMAND_ROUTE_COUNT
    val rtOpCount: Int get() = Robot.RT_OP_COUNT
    val nativeMethodCount: Int get() = Robot.NATIVE_METHOD_COUNT
    val mujocoSubmitBytes: Int get() = Robot.MUJOCO_SUBMIT_BYTES
    val mujocoResultBytes: Int get() = Robot.MUJOCO_RESULT_BYTES
    fun hasNativeMethod(name: String): Boolean = Robot.hasNativeMethod(name)
    fun hasNativeGroup(name: String): Boolean = Robot.hasNativeGroup(name)
    fun mujocoAdmitTargetMrad(angleMrad: Int): Boolean = Robot.mujocoAdmitTargetMrad(angleMrad)
    fun mujocoComputePdMilli(targetMrad: Int, qposMrad: Int, qvelMradS: Int): Int = Robot.mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS)
    fun mujocoEncodeDriverSubmit(seq: Long, deadlineNs: Long, angleMrad: Int, out: ByteArray): Int = Robot.mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out)
    fun mujocoDecodeDriverResult(frame: ByteArray): Robot.MujocoDriverResult? = Robot.mujocoDecodeDriverResult(frame)
    fun hasOfficialRecord(name: String): Boolean = Robot.hasOfficialRecord(name)
    fun hasRoute(endpoint: String): Boolean = Robot.hasRoute(endpoint)
    fun routeRole(endpoint: String): String? = Robot.routeRole(endpoint)
    fun agpPageCount(totalLen: Long, pageCap: Int): Long = Robot.agpPageCount(totalLen, pageCap)
    fun rtOpName(typeId: Int): String? = Robot.rtOpName(typeId)
    fun encodeAgpPage(flags: Int, totalLen: Long, pageOffset: Int, payload: ByteArray, out: ByteArray): Int = Robot.AgpPage.encode(flags, totalLen, pageOffset, payload, out)
    fun decodeAgpPage(frame: ByteArray): Robot.AgpPage? = Robot.AgpPage.decode(frame)
    fun version(): Int = inner.version()
    fun profile(): Int = inner.profile()
    fun encodeWire(typeId: Int, bigEndian: Boolean, src: ByteArray, dst: ByteArray): Int = inner.encodeWire(typeId, bigEndian, src, dst)
    fun decodeWire(typeId: Int, rmwBuffer: Boolean, src: ByteArray, dst: ByteArray): Int = inner.decodeWire(typeId, rmwBuffer, src, dst)
    fun rtCompute(selector: Long, src: ByteArray, dst: ByteArray): Int = inner.rtCompute(selector, src, dst)
    fun rtValidate(selector: Long, src: ByteArray, dst: ByteArray): Int = inner.rtValidate(selector, src, dst)
    fun rtComputeAt(selector: Long, request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawRtCompute(selector, memoryIndex, request, size, output, capacity, written)
    fun rtValidateAt(selector: Long, request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawRtValidate(selector, memoryIndex, request, size, output, capacity, written)
    fun encodeWireAt(selector: Long, request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawEncode(selector, memoryIndex, request, size, output, capacity, written)
    fun decodeWireAt(selector: Long, request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawDecode(selector, memoryIndex, request, size, output, capacity, written)
    fun feedbackSubmitAt(request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawFeedbackSubmit(capability, memoryIndex, request, size, output, capacity, written)
    fun feedbackTakeAt(request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawFeedbackTake(capability, memoryIndex, request, size, output, capacity, written)
    fun commandSubmitAt(request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawCommandSubmit(capability, memoryIndex, request, size, output, capacity, written)
    fun commandResultAt(request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =
        Robot.rawCommandResult(capability, memoryIndex, request, size, output, capacity, written)
    fun feedbackSubmitIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.feedbackSubmitIo(req, dst)
    fun feedbackTakeIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.feedbackTakeIo(req, dst)
    fun commandSubmitIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.commandSubmitIo(req, dst)
    fun commandResultIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.commandResultIo(req, dst)
    fun feedbackSubmit(req: ByteArray, dst: ByteArray): Int = inner.feedbackSubmit(req, dst)
    fun feedbackTake(req: ByteArray, dst: ByteArray): Int = inner.feedbackTake(req, dst)
    fun commandSubmit(req: ByteArray, dst: ByteArray): Int = inner.commandSubmit(req, dst)
    fun commandResult(req: ByteArray, dst: ByteArray): Int = inner.commandResult(req, dst)
    fun sampleObservation(): Robot.ObservationRecord = Robot.ObservationRecord.sample()
    fun decodeObservation(data: ByteArray): Robot.ObservationRecord? = Robot.ObservationRecord.decode(data)
    fun encodeObservation(rec: Robot.ObservationRecord, out: ByteArray): Int = rec.encode(out)
    fun submitCommandSeqIo(seq: Long, payload: ByteArray, dst: ByteArray): Robot.IoResult = inner.submitCommandSeqIo(seq, payload, dst)
    fun submitFeedbackSeqIo(seq: Long, payload: ByteArray, dst: ByteArray): Robot.IoResult = inner.submitFeedbackSeqIo(seq, payload, dst)
    fun submitCommandSeq(seq: Long, payload: ByteArray, dst: ByteArray): Int = inner.submitCommandSeq(seq, payload, dst)
    fun submitFeedbackSeq(seq: Long, payload: ByteArray, dst: ByteArray): Int = inner.submitFeedbackSeq(seq, payload, dst)
    fun encodeObservationWire(rec: Robot.ObservationRecord, typeId: Int, bigEndian: Boolean, dst: ByteArray): Int = inner.encodeObservationWire(rec, typeId, bigEndian, dst)
}

object KotlinDomainSpec {
    val dof: Int get() = Robot.DOMAIN_DOF
    val controlHz: Int get() = Robot.DOMAIN_CONTROL_HZ
    val mujocoSubmitBytes: Int get() = Robot.MUJOCO_SUBMIT_BYTES
    fun hasNativeMethod(name: String): Boolean = Robot.hasNativeMethod(name)
    fun hasNativeGroup(name: String): Boolean = Robot.hasNativeGroup(name)
    fun mujocoAdmitTargetMrad(angleMrad: Int): Boolean = Robot.mujocoAdmitTargetMrad(angleMrad)
    fun mujocoComputePdMilli(targetMrad: Int, qposMrad: Int, qvelMradS: Int): Int = Robot.mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS)
    fun mujocoEncodeDriverSubmit(seq: Long, deadlineNs: Long, angleMrad: Int, out: ByteArray): Int = Robot.mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out)
    fun mujocoDecodeDriverResult(frame: ByteArray): Robot.MujocoDriverResult? = Robot.mujocoDecodeDriverResult(frame)
}
class KotlinFrankaModeRecoveryClient(client: Robot.RobotClient) {
    constructor(kclient: KotlinRobotClient) : this(Robot.RobotClient(kclient.memoryIndex, kclient.capability))
    private val inner = Robot.FrankaModeRecoveryClient(client)
    val nextSeq: Long get() = inner.nextSeq
    fun recoverAndSetCollisionIo(cmd: Robot.FrankaModeCmd, dst: ByteArray): Robot.IoResult = inner.recoverAndSetCollisionIo(cmd, dst)
    fun recoverAndSetCollision(cmd: Robot.FrankaModeCmd, dst: ByteArray): Int = inner.recoverAndSetCollision(cmd, dst)
}
class KotlinFrankaArmMotionClient(client: Robot.RobotClient) {
    constructor(kclient: KotlinRobotClient) : this(Robot.RobotClient(kclient.memoryIndex, kclient.capability))
    private val inner = Robot.FrankaArmMotionClient(client)
    val nextSeq: Long get() = inner.nextSeq
    fun sendRtJointCommandIo(cmd: Robot.FrankaJointMotionCmd, dst: ByteArray): Robot.IoResult = inner.sendRtJointCommandIo(cmd, dst)
    fun sendRtJointCommand(cmd: Robot.FrankaJointMotionCmd, dst: ByteArray): Int = inner.sendRtJointCommand(cmd, dst)
}
class KotlinFrankaGripperClient(client: Robot.RobotClient) {
    constructor(kclient: KotlinRobotClient) : this(Robot.RobotClient(kclient.memoryIndex, kclient.capability))
    private val inner = Robot.FrankaGripperClient(client)
    val nextSeq: Long get() = inner.nextSeq
    fun executeGraspActionIo(cmd: Robot.FrankaGripperGraspCmd, dst: ByteArray): Robot.IoResult = inner.executeGraspActionIo(cmd, dst)
    fun executeGraspAction(cmd: Robot.FrankaGripperGraspCmd, dst: ByteArray): Int = inner.executeGraspAction(cmd, dst)
}
class KotlinFrankaModelTelemetryClient(client: Robot.RobotClient) {
    constructor(kclient: KotlinRobotClient) : this(Robot.RobotClient(kclient.memoryIndex, kclient.capability))
    private val inner = Robot.FrankaModelTelemetryClient(client)
    val nextSeq: Long get() = inner.nextSeq
    fun decodeRobotStateAndElbowIo(cmd: Robot.FrankaModelTelemetry, dst: ByteArray): Robot.IoResult = inner.decodeRobotStateAndElbowIo(cmd, dst)
    fun decodeRobotStateAndElbow(cmd: Robot.FrankaModelTelemetry, dst: ByteArray): Int = inner.decodeRobotStateAndElbow(cmd, dst)
}
