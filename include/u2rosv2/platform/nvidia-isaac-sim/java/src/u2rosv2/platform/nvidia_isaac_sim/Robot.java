package u2rosv2.platform.nvidia_isaac_sim;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-sim. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1";
    public static final int DEFAULT_VERSION = (int)(262656L);
    public static final int DEFAULT_PROFILE_ID = (int)(3884460128L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 1;
    public static final int WIRE_TYPE_COUNT = 1;
    public static final int OFFICIAL_RECORD_COUNT = 19;
    public static final int OFFICIAL_CONSTANT_COUNT = 13;
    public static final int ROUTE_COUNT = 3;
    public static final int ROUTE_SAMPLE_COUNT = 3;
    public static final int FEEDBACK_ROUTE_COUNT = 1;
    public static final int COMMAND_ROUTE_COUNT = 2;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_ISAAC_SIM_4_2_0 = (int)(3884460128L);
    public static final int WIRE_TYPE_ROSGRAPH_MSGS_CLOCK = (int)(1L);
    public static final int CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED = 0;
    public static final int CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING = 1;
    public static final int CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED = 2;
    public static final int CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING = 3;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE = 1;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ = 240;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED = 1;
    public static final int CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH = 4;
    public static final int CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING = 4;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ = 60;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED = 1;
    public static final int CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF = 21;
    public static final int CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH = 4;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/nvidia_isaac_sim/read,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 1; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_nvidia_isaac_sim_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_nvidia_isaac_sim_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_nvidia_isaac_sim_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_nvidia_isaac_sim_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_nvidia_isaac_sim_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_nvidia_isaac_sim_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_nvidia_isaac_sim_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_nvidia_isaac_sim_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x05, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xa0, (byte)0xac, (byte)0xb9, (byte)0x03};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int clock_sec;
        public long clock_nanosec;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.clock_sec = 5;
            rec.clock_nanosec = 62500000L;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 1, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[2];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.clock_sec = (int)(bits[0] & 0xffffffffL);
            rec.clock_nanosec = (bits[1] & 0xffffffffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            { long bw = ((long)this.clock_sec);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at0, b = at0 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at1 = wire == null ? 8 : positions[1];
            { long bw = ((long)this.clock_nanosec);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at1, b = at1 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 8;
    public static final int DOMAIN_CONTROL_HZ = 240;
    public static final int ISAAC_SIM_TIMELINE_STOP = 0;
    public static final int ISAAC_SIM_TIMELINE_PLAY = 1;
    public static final int ISAAC_SIM_TIMELINE_PAUSE = 2;
    public static final int ISAAC_SIM_CTRL_POSITION = 1;
    public static final int ISAAC_SIM_CTRL_VELOCITY = 2;
    public static final int ISAAC_SIM_SENSOR_RGBD = 1;
    public static final int ISAAC_SIM_PHYSX_GPU = 1;
    public static final int ISAAC_SIM_STEP_OK = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class IsaacSimStepModeCmd {
        public static final int MAGIC = 1464997633;
        public int timelineStateCode;
        public int physxGpuBit;
        public int physicsDtUs;
        public int substepsCnt;
        public int stepFramesCnt;
        public IsaacSimStepModeCmd() {
            this.timelineStateCode = 1;
            this.physxGpuBit = 1;
            this.physicsDtUs = 4166;
            this.substepsCnt = 2;
            this.stepFramesCnt = 1;
        }
        public static IsaacSimStepModeCmd sample() { return new IsaacSimStepModeCmd(); }
        public boolean validate() {
            if (this.timelineStateCode < 0 || this.timelineStateCode > 3) return false;
            if (this.physxGpuBit < 0 || this.physxGpuBit > 1) return false;
            if (this.physicsDtUs < 1000 || this.physicsDtUs > 50000) return false;
            if (this.substepsCnt < 1 || this.substepsCnt > 32) return false;
            if (this.stepFramesCnt < 0 || this.stepFramesCnt > 1000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.timelineStateCode);
            writeI32Le(out, 8, this.physxGpuBit);
            writeI32Le(out, 12, this.physicsDtUs);
            writeI32Le(out, 16, this.substepsCnt);
            writeI32Le(out, 20, this.stepFramesCnt);
            return 24;
        }
        public static IsaacSimStepModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            IsaacSimStepModeCmd r = new IsaacSimStepModeCmd();
            r.timelineStateCode = readI32Le(data, 4);
            r.physxGpuBit = readI32Le(data, 8);
            r.physicsDtUs = readI32Le(data, 12);
            r.substepsCnt = readI32Le(data, 16);
            r.stepFramesCnt = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class IsaacSimArticulationCmd {
        public static final int MAGIC = 1464997634;
        public int driveModeCode;
        public int jointIndex;
        public int targetPosMrad;
        public int targetVelMradS;
        public int maxEffortMnm;
        public IsaacSimArticulationCmd() {
            this.driveModeCode = 1;
            this.jointIndex = 3;
            this.targetPosMrad = 785;
            this.targetVelMradS = 1200;
            this.maxEffortMnm = 25000;
        }
        public static IsaacSimArticulationCmd sample() { return new IsaacSimArticulationCmd(); }
        public boolean validate() {
            if (this.driveModeCode < 1 || this.driveModeCode > 3) return false;
            if (this.jointIndex < 0 || this.jointIndex > 31) return false;
            if (this.targetPosMrad < -3142 || this.targetPosMrad > 3142) return false;
            if (this.targetVelMradS < -8000 || this.targetVelMradS > 8000) return false;
            if (this.maxEffortMnm < 0 || this.maxEffortMnm > 200000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.driveModeCode);
            writeI32Le(out, 8, this.jointIndex);
            writeI32Le(out, 12, this.targetPosMrad);
            writeI32Le(out, 16, this.targetVelMradS);
            writeI32Le(out, 20, this.maxEffortMnm);
            return 24;
        }
        public static IsaacSimArticulationCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            IsaacSimArticulationCmd r = new IsaacSimArticulationCmd();
            r.driveModeCode = readI32Le(data, 4);
            r.jointIndex = readI32Le(data, 8);
            r.targetPosMrad = readI32Le(data, 12);
            r.targetVelMradS = readI32Le(data, 16);
            r.maxEffortMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class IsaacSimSensorRigCmd {
        public static final int MAGIC = 1464997635;
        public int rtxLidarEnable;
        public int rgbdCameraEnable;
        public int renderWidthPx;
        public int renderHeightPx;
        public int publishFpsHz;
        public IsaacSimSensorRigCmd() {
            this.rtxLidarEnable = 1;
            this.rgbdCameraEnable = 1;
            this.renderWidthPx = 640;
            this.renderHeightPx = 480;
            this.publishFpsHz = 30;
        }
        public static IsaacSimSensorRigCmd sample() { return new IsaacSimSensorRigCmd(); }
        public boolean validate() {
            if (this.rtxLidarEnable < 0 || this.rtxLidarEnable > 1) return false;
            if (this.rgbdCameraEnable < 0 || this.rgbdCameraEnable > 1) return false;
            if (this.renderWidthPx < 64 || this.renderWidthPx > 1920) return false;
            if (this.renderHeightPx < 64 || this.renderHeightPx > 1080) return false;
            if (this.publishFpsHz < 5 || this.publishFpsHz > 120) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.rtxLidarEnable);
            writeI32Le(out, 8, this.rgbdCameraEnable);
            writeI32Le(out, 12, this.renderWidthPx);
            writeI32Le(out, 16, this.renderHeightPx);
            writeI32Le(out, 20, this.publishFpsHz);
            return 24;
        }
        public static IsaacSimSensorRigCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            IsaacSimSensorRigCmd r = new IsaacSimSensorRigCmd();
            r.rtxLidarEnable = readI32Le(data, 4);
            r.rgbdCameraEnable = readI32Le(data, 8);
            r.renderWidthPx = readI32Le(data, 12);
            r.renderHeightPx = readI32Le(data, 16);
            r.publishFpsHz = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class IsaacSimPhysicsTelemetry {
        public static final int MAGIC = 1464997636;
        public int timelineStateCode;
        public int simSec;
        public int simSubsecUs;
        public int physxStepUs;
        public int activeContacts;
        public IsaacSimPhysicsTelemetry() {
            this.timelineStateCode = 1;
            this.simSec = 42;
            this.simSubsecUs = 50000;
            this.physxStepUs = 1250;
            this.activeContacts = 4;
        }
        public static IsaacSimPhysicsTelemetry sample() { return new IsaacSimPhysicsTelemetry(); }
        public boolean validate() {
            if (this.timelineStateCode < 0 || this.timelineStateCode > 3) return false;
            if (this.simSec < 0 || this.simSec > 8640000) return false;
            if (this.simSubsecUs < 0 || this.simSubsecUs > 999999) return false;
            if (this.physxStepUs < 10 || this.physxStepUs > 50000) return false;
            if (this.activeContacts < 0 || this.activeContacts > 10000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.timelineStateCode);
            writeI32Le(out, 8, this.simSec);
            writeI32Le(out, 12, this.simSubsecUs);
            writeI32Le(out, 16, this.physxStepUs);
            writeI32Le(out, 20, this.activeContacts);
            return 24;
        }
        public static IsaacSimPhysicsTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            IsaacSimPhysicsTelemetry r = new IsaacSimPhysicsTelemetry();
            r.timelineStateCode = readI32Le(data, 4);
            r.simSec = readI32Le(data, 8);
            r.simSubsecUs = readI32Le(data, 12);
            r.physxStepUs = readI32Le(data, 16);
            r.activeContacts = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class IsaacSimTimelineClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public IsaacSimTimelineClient(RobotClient client) { this.client = client; }
        public IoResult setSimulationTimelineIo(IsaacSimStepModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setSimulationTimeline(IsaacSimStepModeCmd cmd, byte[] dst) {
            IoResult r = setSimulationTimelineIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class IsaacSimArticulationClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public IsaacSimArticulationClient(RobotClient client) { this.client = client; }
        public IoResult commandArticulationJointsIo(IsaacSimArticulationCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int commandArticulationJoints(IsaacSimArticulationCmd cmd, byte[] dst) {
            IoResult r = commandArticulationJointsIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class IsaacSimSensorCaptureClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public IsaacSimSensorCaptureClient(RobotClient client) { this.client = client; }
        public IoResult configureRtxSensorRigIo(IsaacSimSensorRigCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int configureRtxSensorRig(IsaacSimSensorRigCmd cmd, byte[] dst) {
            IoResult r = configureRtxSensorRigIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class IsaacSimPhysicsTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public IsaacSimPhysicsTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeSimClockTelemetryIo(IsaacSimPhysicsTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeSimClockTelemetry(IsaacSimPhysicsTelemetry cmd, byte[] dst) {
            IoResult r = decodeSimClockTelemetryIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 28;
    public static final int MUJOCO_NV = 27;
    public static final int MUJOCO_NU = 21;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
