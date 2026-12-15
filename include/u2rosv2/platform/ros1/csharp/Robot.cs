using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public uint DataSec;
        public uint DataNsec;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.DataSec = 301u;
            rec.DataNsec = 750000000u;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.DataSec = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.DataNsec = unchecked((uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.DataSec);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 4 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.DataNsec);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            return baseFrame.Length;
        }
    }

    public static class DriverEnvelope {
        public static int EncodeCommand(ulong seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if (dst == null || dst.Length < 8 + plen) return -1;
            for (int i = 0; i < 8; ++i) dst[i] = (byte)((seq >> (i * 8)) & 0xffUL);
            if (plen > 0) Array.Copy(payload, 0, dst, 8, plen);
            return 8 + plen;
        }

        public static bool DecodeFeedback(byte[] frame, out ulong seq, out byte[] payload) {
            seq = 0UL; payload = null;
            if (frame == null || frame.Length < 8) return false;
            for (int i = 0; i < 8; ++i) seq |= ((ulong)frame[i]) << (i * 8);
            payload = new byte[frame.Length - 8];
            if (payload.Length > 0) Array.Copy(frame, 8, payload, 0, payload.Length);
            return true;
        }
    }

    public sealed class RobotClient {
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.ros1.v1";
        public const uint DefaultVersion = 69376u;
        public const uint DefaultProfileId = 2787983830u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 20;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_NOETIC_1_15_0 = 2787983830u;
        public const uint WIRE_TYPE_STD_MSGS_TIME = 1u;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING = 0;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE = 1;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED = 2;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED = 3;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED = 4;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED = 5;
        public const int CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY = 1;
        public const int CONST_STD_MSGS_TIME_TIME_WIRE_BYTES = 8;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING = 7;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED = 8;
        public const int CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST = 9;
        public const int CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE = 2;
        public const int CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES = 8;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",std_msgs/Time,std_msgs/Duration,std_msgs/Header,std_msgs/String,std_msgs/Bool,std_msgs/Float64MultiArray,std_srvs/EmptyRequest,std_srvs/EmptyResponse,std_srvs/SetBoolRequest,std_srvs/SetBoolResponse,std_srvs/TriggerRequest,std_srvs/TriggerResponse,actionlib_msgs/GoalID,actionlib_msgs/GoalStatus,actionlib_msgs/GoalStatusArray,std_srvs/SetBool,std_srvs/Trigger,actionlib_msgs/GoalIDArray,rosgraph_msgs/Log,geometry_msgs/Twist,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros1/read,/ros1/call,/ros1/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros1/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros1/call,/ros1/publish,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasRoute(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return false;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (RouteChunk(i).Contains(needle)) return true;
            return false;
        }
        public static string RouteRole(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return null;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (FeedbackRouteChunk(i).Contains(needle)) return "feedback";
            for (int i = 0; i < 1; ++i) if (CommandRouteChunk(i).Contains(needle)) return "command";
            return null;
        }
        public static ulong AgpPageCount(ulong totalLen, uint pageCap) {
            if (totalLen == 0UL || pageCap == 0u) return 0UL;
            ulong c = pageCap;
            return (totalLen - 1UL) / c + 1UL;
        }
        public static string RtOpName(uint typeId) {
            return null;
        }

        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros1_command_result")]
        public static extern uint RawCommandResult(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);

        public readonly uint MemoryIndex;
        public readonly ulong Capability;

        public RobotClient(uint memoryIndex = 0u, ulong capability = 0UL) {
            this.MemoryIndex = memoryIndex;
            this.Capability = capability;
        }

        public uint Version() => RawVersion();
        public uint Profile() => RawProfile();

        private delegate uint NativeCall(ulong arg0, uint mem, ulong s, ulong sl, ulong d, ulong dl, ulong w);

        private uint InvokeIo(ulong arg0, byte[] src, byte[] dst, out int writtenOut, NativeCall fn) {
            writtenOut = 0;
            if (this.MemoryIndex != 0) return 22u;
            int sLen = src == null ? 0 : src.Length;
            int dLen = dst == null ? 0 : dst.Length;
            IntPtr sPtr = Marshal.AllocHGlobal(Math.Max(1, sLen));
            IntPtr dPtr = Marshal.AllocHGlobal(Math.Max(1, dLen));
            IntPtr wPtr = Marshal.AllocHGlobal(8);
            try {
                if (sLen > 0) Marshal.Copy(src, 0, sPtr, sLen);
                Marshal.WriteInt64(wPtr, 0L);
                ulong sAddr = unchecked((ulong)sPtr.ToInt64());
                ulong dAddr = unchecked((ulong)dPtr.ToInt64());
                ulong wAddr = unchecked((ulong)wPtr.ToInt64());
                uint st = fn(arg0, this.MemoryIndex, sAddr, (ulong)sLen, dAddr, (ulong)dLen, wAddr);
                int got = (int)Marshal.ReadInt64(wPtr);
                writtenOut = got;
                if (got > 0 && dst != null) Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen));
                return st;
            } finally {
                Marshal.FreeHGlobal(wPtr);
                Marshal.FreeHGlobal(dPtr);
                Marshal.FreeHGlobal(sPtr);
            }
        }

        public uint EncodeWire(uint typeId, bool bigEndian, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (bigEndian ? BigEndianCdrFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawEncode);
        }

        public uint DecodeWire(uint typeId, bool rmwBuffer, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (rmwBuffer ? RmwBufferFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawDecode);
        }
        public uint FeedbackSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackSubmit);
        public uint FeedbackTake(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackTake);
        public uint CommandSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandSubmit);
        public uint CommandResult(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandResult);
        public uint SubmitCommandSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return CommandSubmit(env, dst, out written);
        }
        public uint SubmitFeedbackSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return FeedbackSubmit(env, dst, out written);
        }
        public uint EncodeObservationWire(ObservationRecord rec, uint typeId, bool bigEndian, byte[] dst, out int written) {
            written = 0;
            if (rec == null) return 22u;
            byte[] raw = new byte[rec.EncodedSize];
            int n = rec.Encode(raw);
            if (n <= 0) return 22u;
            return EncodeWire(typeId, bigEndian, raw, dst, out written);
        }
    }

    public sealed class AgpPage {
        public uint Flags; public ulong TotalLen; public uint PageOffset; public uint PageLen; public byte[] Payload;
        public static int Encode(uint flags, ulong totalLen, uint pageOffset, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if ((ulong)pageOffset + (ulong)plen > totalLen || dst == null || dst.Length < 24 + plen) return -1;
            dst[0] = 0x41; dst[1] = 0x47; dst[2] = 0x50; dst[3] = 0x01;
            for (int i = 0; i < 4; ++i) dst[4 + i] = (byte)((flags >> (i * 8)) & 0xffu);
            for (int i = 0; i < 8; ++i) dst[8 + i] = (byte)((totalLen >> (i * 8)) & 0xffUL);
            for (int i = 0; i < 4; ++i) dst[16 + i] = (byte)((pageOffset >> (i * 8)) & 0xffu);
            uint plU = unchecked((uint)plen);
            for (int i = 0; i < 4; ++i) dst[20 + i] = (byte)((plU >> (i * 8)) & 0xffu);
            if (plen > 0) Array.Copy(payload, 0, dst, 24, plen);
            return 24 + plen;
        }
        public static AgpPage Decode(byte[] frame) {
            if (frame == null || frame.Length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
            uint fl = 0u, off = 0u, pl = 0u; ulong tl = 0UL;
            for (int i = 0; i < 4; ++i) fl |= ((uint)frame[4 + i]) << (i * 8);
            for (int i = 0; i < 8; ++i) tl |= ((ulong)frame[8 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) off |= ((uint)frame[16 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) pl |= ((uint)frame[20 + i]) << (i * 8);
            if (24UL + (ulong)pl != (ulong)frame.Length || (ulong)off + (ulong)pl > tl) return null;
            byte[] pay = new byte[frame.Length - 24];
            if (pay.Length > 0) Array.Copy(frame, 24, pay, 0, pay.Length);
            return new AgpPage { Flags = fl, TotalLen = tl, PageOffset = off, PageLen = pl, Payload = pay };
        }
    }
    public static class DomainSpec {
        public const int DomainDof = 8;
        public const int DomainControlHz = 200;
        public const int ROS1_NODE_STOPPED = 0;
        public const int ROS1_NODE_SPINNING = 1;
        public const int ROS1_TCP_NODELAY = 1;
        public const int ROS1_LATCH_TRUE = 1;
        public const int ROS1_GOAL_PENDING = 0;
        public const int ROS1_GOAL_ACTIVE = 1;
        public const int ROS1_GOAL_SUCCEEDED = 3;
        public const int ROS1_PARAM_FOUND = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class Ros1NodeLifecycleCmd {
        public const int Magic = 1464998913;
        public int SpinModeCode;
        public int SpinRateHz;
        public int TcpNodelayBit;
        public int ParamCacheKb;
        public int MasterPollMs;
        public static Ros1NodeLifecycleCmd Sample() {
            Ros1NodeLifecycleCmd r = new Ros1NodeLifecycleCmd();
            r.SpinModeCode = 1;
            r.SpinRateHz = 100;
            r.TcpNodelayBit = 1;
            r.ParamCacheKb = 64;
            r.MasterPollMs = 500;
            return r;
        }
        public bool Validate() {
            if (SpinModeCode < 0 || SpinModeCode > 2) return false;
            if (SpinRateHz < 1 || SpinRateHz > 1000) return false;
            if (TcpNodelayBit < 0 || TcpNodelayBit > 1) return false;
            if (ParamCacheKb < 1 || ParamCacheKb > 4096) return false;
            if (MasterPollMs < 10 || MasterPollMs > 10000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SpinModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, SpinRateHz);
            DomainSpec.WriteI32Le(outBuf, 12, TcpNodelayBit);
            DomainSpec.WriteI32Le(outBuf, 16, ParamCacheKb);
            DomainSpec.WriteI32Le(outBuf, 20, MasterPollMs);
            return 24;
        }
        public static Ros1NodeLifecycleCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            Ros1NodeLifecycleCmd r = new Ros1NodeLifecycleCmd();
            r.SpinModeCode = DomainSpec.ReadI32Le(data, 4);
            r.SpinRateHz = DomainSpec.ReadI32Le(data, 8);
            r.TcpNodelayBit = DomainSpec.ReadI32Le(data, 12);
            r.ParamCacheKb = DomainSpec.ReadI32Le(data, 16);
            r.MasterPollMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class Ros1TopicPublishCmd {
        public const int Magic = 1464998914;
        public int QueueSizeMsgs;
        public int LatchFlagBit;
        public int HeaderSeqNum;
        public int StampSec;
        public int StampSubsecUs;
        public static Ros1TopicPublishCmd Sample() {
            Ros1TopicPublishCmd r = new Ros1TopicPublishCmd();
            r.QueueSizeMsgs = 10;
            r.LatchFlagBit = 0;
            r.HeaderSeqNum = 42;
            r.StampSec = 1700000;
            r.StampSubsecUs = 25000;
            return r;
        }
        public bool Validate() {
            if (QueueSizeMsgs < 1 || QueueSizeMsgs > 1024) return false;
            if (LatchFlagBit < 0 || LatchFlagBit > 1) return false;
            if (HeaderSeqNum < 0 || HeaderSeqNum > 10000000) return false;
            if (StampSec < 0 || StampSec > 10000000) return false;
            if (StampSubsecUs < 0 || StampSubsecUs > 999999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, QueueSizeMsgs);
            DomainSpec.WriteI32Le(outBuf, 8, LatchFlagBit);
            DomainSpec.WriteI32Le(outBuf, 12, HeaderSeqNum);
            DomainSpec.WriteI32Le(outBuf, 16, StampSec);
            DomainSpec.WriteI32Le(outBuf, 20, StampSubsecUs);
            return 24;
        }
        public static Ros1TopicPublishCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            Ros1TopicPublishCmd r = new Ros1TopicPublishCmd();
            r.QueueSizeMsgs = DomainSpec.ReadI32Le(data, 4);
            r.LatchFlagBit = DomainSpec.ReadI32Le(data, 8);
            r.HeaderSeqNum = DomainSpec.ReadI32Le(data, 12);
            r.StampSec = DomainSpec.ReadI32Le(data, 16);
            r.StampSubsecUs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class Ros1ServiceGoalCmd {
        public const int Magic = 1464998915;
        public int RpcKindCode;
        public int GoalIdNum;
        public int WaitTimeoutMs;
        public int PersistentBit;
        public int PreemptReqBit;
        public static Ros1ServiceGoalCmd Sample() {
            Ros1ServiceGoalCmd r = new Ros1ServiceGoalCmd();
            r.RpcKindCode = 1;
            r.GoalIdNum = 77;
            r.WaitTimeoutMs = 2000;
            r.PersistentBit = 1;
            r.PreemptReqBit = 0;
            return r;
        }
        public bool Validate() {
            if (RpcKindCode < 1 || RpcKindCode > 2) return false;
            if (GoalIdNum < 1 || GoalIdNum > 999999) return false;
            if (WaitTimeoutMs < 10 || WaitTimeoutMs > 60000) return false;
            if (PersistentBit < 0 || PersistentBit > 1) return false;
            if (PreemptReqBit < 0 || PreemptReqBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RpcKindCode);
            DomainSpec.WriteI32Le(outBuf, 8, GoalIdNum);
            DomainSpec.WriteI32Le(outBuf, 12, WaitTimeoutMs);
            DomainSpec.WriteI32Le(outBuf, 16, PersistentBit);
            DomainSpec.WriteI32Le(outBuf, 20, PreemptReqBit);
            return 24;
        }
        public static Ros1ServiceGoalCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            Ros1ServiceGoalCmd r = new Ros1ServiceGoalCmd();
            r.RpcKindCode = DomainSpec.ReadI32Le(data, 4);
            r.GoalIdNum = DomainSpec.ReadI32Le(data, 8);
            r.WaitTimeoutMs = DomainSpec.ReadI32Le(data, 12);
            r.PersistentBit = DomainSpec.ReadI32Le(data, 16);
            r.PreemptReqBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class Ros1MasterGraphTelemetry {
        public const int Magic = 1464998916;
        public int NodeStateCode;
        public int TimeSec;
        public int TimeSubsecUs;
        public int SubCount;
        public int DroppedMsgs;
        public static Ros1MasterGraphTelemetry Sample() {
            Ros1MasterGraphTelemetry r = new Ros1MasterGraphTelemetry();
            r.NodeStateCode = 1;
            r.TimeSec = 1700000;
            r.TimeSubsecUs = 50000;
            r.SubCount = 4;
            r.DroppedMsgs = 0;
            return r;
        }
        public bool Validate() {
            if (NodeStateCode < 0 || NodeStateCode > 2) return false;
            if (TimeSec < 0 || TimeSec > 10000000) return false;
            if (TimeSubsecUs < 0 || TimeSubsecUs > 999999) return false;
            if (SubCount < 0 || SubCount > 512) return false;
            if (DroppedMsgs < 0 || DroppedMsgs > 100000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, NodeStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, TimeSec);
            DomainSpec.WriteI32Le(outBuf, 12, TimeSubsecUs);
            DomainSpec.WriteI32Le(outBuf, 16, SubCount);
            DomainSpec.WriteI32Le(outBuf, 20, DroppedMsgs);
            return 24;
        }
        public static Ros1MasterGraphTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            Ros1MasterGraphTelemetry r = new Ros1MasterGraphTelemetry();
            r.NodeStateCode = DomainSpec.ReadI32Le(data, 4);
            r.TimeSec = DomainSpec.ReadI32Le(data, 8);
            r.TimeSubsecUs = DomainSpec.ReadI32Le(data, 12);
            r.SubCount = DomainSpec.ReadI32Le(data, 16);
            r.DroppedMsgs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class Ros1NodeHandleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public Ros1NodeHandleClient(RobotClient client) { Client = client; }
        public uint InitNodeHandleAndRate(Ros1NodeLifecycleCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class Ros1TopicPublisherClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public Ros1TopicPublisherClient(RobotClient client) { Client = client; }
        public uint PublishRos1Message(Ros1TopicPublishCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class Ros1ServiceActionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public Ros1ServiceActionClient(RobotClient client) { Client = client; }
        public uint CallServiceOrActionGoal(Ros1ServiceGoalCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class Ros1GraphTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public Ros1GraphTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeRos1TimeAndStats(Ros1MasterGraphTelemetry cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitFeedbackSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MujocoDriverResult {
        public ulong RemoteStatus;
        public ulong BodyLen;
        public ulong EchoedSeq;
    }
    public static class MujocoProtocol {
        public const int SubmitBytes = 288;
        public const int ResultBytes = 40;
        public const ulong StatusOutOfRange = 13UL;
        public const int Nq = 6;
        public const int Nv = 6;
        public const int Nu = 6;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",roscpp,std_msgs,std_srvs,actionlib_msgs,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasNativeGroup(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeGroupChunk(i).Contains(needle)) return true;
            return false;
        }
        private static readonly byte[] SubmitTemplate288 = new byte[]{
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
            0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
            0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
            0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
            0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
            0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
            0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
            0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
        };
        private static void WriteU64Le(byte[] b, int off, ulong v) {
            for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >> (i * 8)) & 0xffUL);
        }
        private static ulong ReadU64Le(byte[] b, int off) {
            ulong r = 0UL;
            for (int i = 0; i < 8; ++i) r |= ((ulong)b[off + i]) << (i * 8);
            return r;
        }
        public static bool AdmitTargetMrad(int angleMrad) {
            return angleMrad >= -1000 && angleMrad <= 1000;
        }
        public static int ComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
            long diff = (long)targetMrad - (long)qposMrad;
            long num = 2000L * diff - 100L * (long)qvelMradS;
            long q = num / 1000L;
            if (q > 1000L) return 1000;
            if (q < -1000L) return -1000;
            return (int)q;
        }
        public static int EncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 288 || !AdmitTargetMrad(angleMrad)) return -1;
            Array.Copy(SubmitTemplate288, 0, outBuf, 0, 288);
            WriteU64Le(outBuf, 0, seq);
            WriteU64Le(outBuf, 8, deadlineNs);
            WriteU64Le(outBuf, 32, seq);
            byte[] fb = BitConverter.GetBytes(((double)angleMrad) / 1000.0);
            if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
            Array.Copy(fb, 0, outBuf, 256, 8);
            WriteU64Le(outBuf, 280, deadlineNs);
            return 288;
        }
        public static MujocoDriverResult DecodeDriverResult(byte[] frame) {
            if (frame == null || frame.Length < 24) return null;
            return new MujocoDriverResult {
                RemoteStatus = ReadU64Le(frame, 0),
                BodyLen = ReadU64Le(frame, 8),
                EchoedSeq = ReadU64Le(frame, 16),
            };
        }
    }
}
