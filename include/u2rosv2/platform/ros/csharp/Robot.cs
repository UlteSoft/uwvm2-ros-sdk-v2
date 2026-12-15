using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public double X;
        public double Y;
        public double Z;
        public double W;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.X = 0.5;
            rec.Y = -0.5;
            rec.Z = 0.5;
            rec.W = 0.5;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 3, 0, 0, out bits, out rec.positions[0])) return null;
            rec.X = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 3, 1, 0, out bits, out rec.positions[1])) return null;
            rec.Y = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 3, 2, 0, out bits, out rec.positions[2])) return null;
            rec.Z = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 3, 3, 0, out bits, out rec.positions[3])) return null;
            rec.W = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.X);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            if (baseFrame.Length != 32 && baseFrame[1] == 0) Array.Reverse(dst, at0, 8);
            int at1 = wire == null ? 12 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Y);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            if (baseFrame.Length != 32 && baseFrame[1] == 0) Array.Reverse(dst, at1, 8);
            int at2 = wire == null ? 20 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Z);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            if (baseFrame.Length != 32 && baseFrame[1] == 0) Array.Reverse(dst, at2, 8);
            int at3 = wire == null ? 28 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.W);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 8); }
            if (baseFrame.Length != 32 && baseFrame[1] == 0) Array.Reverse(dst, at3, 8);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.ros.v1";
        public const uint DefaultVersion = 131072u;
        public const uint DefaultProfileId = 2483816442u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 16;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_COMMON_2_0_0 = 2483816442u;
        public const uint PROFILE_ROS1_1_15_0 = 3097326217u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_QUATERNION = 1u;
        public const int CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 = 1;
        public const int CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 = 2;
        public const int CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL = 3;
        public const int CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES = 32;
        public const int CONST_TF2_ROS_TF_STATIC_TRUE = 1;
        public const int CONST_TF2_ROS_TF_STATIC_FALSE = 0;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
        public const int CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE = 1;
        public const int CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES = 56;
        public const int CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES = 56;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
        public const int CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ros/publish,/ros/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ros_command_result")]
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
        public const int ROS_BRIDGE_INACTIVE = 0;
        public const int ROS_BRIDGE_ROS1_TO_ROS2 = 1;
        public const int ROS_BRIDGE_ROS2_TO_ROS1 = 2;
        public const int ROS_BRIDGE_BIDIRECTIONAL = 3;
        public const int ROS_QOS_RELIABLE = 1;
        public const int ROS_QOS_BEST_EFFORT = 2;
        public const int ROS_TF_STATIC = 1;
        public const int ROS_TF_DYNAMIC = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class RosBridgeRouteModeCmd {
        public const int Magic = 1464998657;
        public int BridgeDirCode;
        public int QosReliability;
        public int LatchDurability;
        public int QueueDepth;
        public int BridgeChannelId;
        public static RosBridgeRouteModeCmd Sample() {
            RosBridgeRouteModeCmd r = new RosBridgeRouteModeCmd();
            r.BridgeDirCode = 3;
            r.QosReliability = 1;
            r.LatchDurability = 1;
            r.QueueDepth = 16;
            r.BridgeChannelId = 1;
            return r;
        }
        public bool Validate() {
            if (BridgeDirCode < 0 || BridgeDirCode > 3) return false;
            if (QosReliability < 1 || QosReliability > 2) return false;
            if (LatchDurability < 0 || LatchDurability > 2) return false;
            if (QueueDepth < 1 || QueueDepth > 1024) return false;
            if (BridgeChannelId < 1 || BridgeChannelId > 4096) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, BridgeDirCode);
            DomainSpec.WriteI32Le(outBuf, 8, QosReliability);
            DomainSpec.WriteI32Le(outBuf, 12, LatchDurability);
            DomainSpec.WriteI32Le(outBuf, 16, QueueDepth);
            DomainSpec.WriteI32Le(outBuf, 20, BridgeChannelId);
            return 24;
        }
        public static RosBridgeRouteModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            RosBridgeRouteModeCmd r = new RosBridgeRouteModeCmd();
            r.BridgeDirCode = DomainSpec.ReadI32Le(data, 4);
            r.QosReliability = DomainSpec.ReadI32Le(data, 8);
            r.LatchDurability = DomainSpec.ReadI32Le(data, 12);
            r.QueueDepth = DomainSpec.ReadI32Le(data, 16);
            r.BridgeChannelId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class RosTf2TransformFrameCmd {
        public const int Magic = 1464998658;
        public int TfStaticBit;
        public int QuatXMilli;
        public int QuatYMilli;
        public int QuatZMilli;
        public int QuatWMilli;
        public static RosTf2TransformFrameCmd Sample() {
            RosTf2TransformFrameCmd r = new RosTf2TransformFrameCmd();
            r.TfStaticBit = 0;
            r.QuatXMilli = 0;
            r.QuatYMilli = 0;
            r.QuatZMilli = 707;
            r.QuatWMilli = 707;
            return r;
        }
        public bool Validate() {
            if (TfStaticBit < 0 || TfStaticBit > 1) return false;
            if (QuatXMilli < -1000 || QuatXMilli > 1000) return false;
            if (QuatYMilli < -1000 || QuatYMilli > 1000) return false;
            if (QuatZMilli < -1000 || QuatZMilli > 1000) return false;
            if (QuatWMilli < -1000 || QuatWMilli > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, TfStaticBit);
            DomainSpec.WriteI32Le(outBuf, 8, QuatXMilli);
            DomainSpec.WriteI32Le(outBuf, 12, QuatYMilli);
            DomainSpec.WriteI32Le(outBuf, 16, QuatZMilli);
            DomainSpec.WriteI32Le(outBuf, 20, QuatWMilli);
            return 24;
        }
        public static RosTf2TransformFrameCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            RosTf2TransformFrameCmd r = new RosTf2TransformFrameCmd();
            r.TfStaticBit = DomainSpec.ReadI32Le(data, 4);
            r.QuatXMilli = DomainSpec.ReadI32Le(data, 8);
            r.QuatYMilli = DomainSpec.ReadI32Le(data, 12);
            r.QuatZMilli = DomainSpec.ReadI32Le(data, 16);
            r.QuatWMilli = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class RosRelayTopicCmd {
        public const int Magic = 1464998659;
        public int TopicHashMod;
        public int PayloadCapBytes;
        public int BigEndianBit;
        public int RmwWrapBit;
        public int ThrottleHz;
        public static RosRelayTopicCmd Sample() {
            RosRelayTopicCmd r = new RosRelayTopicCmd();
            r.TopicHashMod = 1042;
            r.PayloadCapBytes = 512;
            r.BigEndianBit = 0;
            r.RmwWrapBit = 1;
            r.ThrottleHz = 50;
            return r;
        }
        public bool Validate() {
            if (TopicHashMod < 1 || TopicHashMod > 999999) return false;
            if (PayloadCapBytes < 8 || PayloadCapBytes > 65536) return false;
            if (BigEndianBit < 0 || BigEndianBit > 1) return false;
            if (RmwWrapBit < 0 || RmwWrapBit > 1) return false;
            if (ThrottleHz < 1 || ThrottleHz > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, TopicHashMod);
            DomainSpec.WriteI32Le(outBuf, 8, PayloadCapBytes);
            DomainSpec.WriteI32Le(outBuf, 12, BigEndianBit);
            DomainSpec.WriteI32Le(outBuf, 16, RmwWrapBit);
            DomainSpec.WriteI32Le(outBuf, 20, ThrottleHz);
            return 24;
        }
        public static RosRelayTopicCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            RosRelayTopicCmd r = new RosRelayTopicCmd();
            r.TopicHashMod = DomainSpec.ReadI32Le(data, 4);
            r.PayloadCapBytes = DomainSpec.ReadI32Le(data, 8);
            r.BigEndianBit = DomainSpec.ReadI32Le(data, 12);
            r.RmwWrapBit = DomainSpec.ReadI32Le(data, 16);
            r.ThrottleHz = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class RosBridgeTelemetry {
        public const int Magic = 1464998660;
        public int BridgeDirCode;
        public int TxMsgCount;
        public int DropCount;
        public int TranscodeLatUs;
        public int ClockSkewUs;
        public static RosBridgeTelemetry Sample() {
            RosBridgeTelemetry r = new RosBridgeTelemetry();
            r.BridgeDirCode = 3;
            r.TxMsgCount = 1024;
            r.DropCount = 0;
            r.TranscodeLatUs = 18;
            r.ClockSkewUs = 4;
            return r;
        }
        public bool Validate() {
            if (BridgeDirCode < 0 || BridgeDirCode > 3) return false;
            if (TxMsgCount < 0 || TxMsgCount > 10000000) return false;
            if (DropCount < 0 || DropCount > 100000) return false;
            if (TranscodeLatUs < 1 || TranscodeLatUs > 50000) return false;
            if (ClockSkewUs < -100000 || ClockSkewUs > 100000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, BridgeDirCode);
            DomainSpec.WriteI32Le(outBuf, 8, TxMsgCount);
            DomainSpec.WriteI32Le(outBuf, 12, DropCount);
            DomainSpec.WriteI32Le(outBuf, 16, TranscodeLatUs);
            DomainSpec.WriteI32Le(outBuf, 20, ClockSkewUs);
            return 24;
        }
        public static RosBridgeTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            RosBridgeTelemetry r = new RosBridgeTelemetry();
            r.BridgeDirCode = DomainSpec.ReadI32Le(data, 4);
            r.TxMsgCount = DomainSpec.ReadI32Le(data, 8);
            r.DropCount = DomainSpec.ReadI32Le(data, 12);
            r.TranscodeLatUs = DomainSpec.ReadI32Le(data, 16);
            r.ClockSkewUs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class RosBridgeLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public RosBridgeLifecycleClient(RobotClient client) { Client = client; }
        public uint ConfigureBridgeDirection(RosBridgeRouteModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class RosTf2TransformClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public RosTf2TransformClient(RobotClient client) { Client = client; }
        public uint BroadcastTransformQuaternion(RosTf2TransformFrameCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class RosRelayChannelClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public RosRelayChannelClient(RobotClient client) { Client = client; }
        public uint TranscodeAndRelayTopic(RosRelayTopicCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class RosBridgeTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public RosBridgeTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeBridgeHealth(RosBridgeTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 7;
        public const int Nv = 7;
        public const int Nu = 7;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,";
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
