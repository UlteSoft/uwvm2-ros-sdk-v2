using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[3];
        public uint LeftTicks;
        public uint RightTicks;
        public ulong EncoderTimestamp;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.LeftTicks = 305419896u;
            rec.RightTicks = 7654321u;
            rec.EncoderTimestamp = 4294967301UL;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 3, 0, out bits, out rec.positions[0])) return null;
            rec.LeftTicks = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 4, 0, out bits, out rec.positions[1])) return null;
            rec.RightTicks = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 5, 0, out bits, out rec.positions[2])) return null;
            rec.EncoderTimestamp = bits;
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 24 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.LeftTicks);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 4);
            int at1 = wire == null ? 28 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.RightTicks);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            int at2 = wire == null ? 36 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.EncoderTimestamp);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 8);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.nvidia.v1";
        public const uint DefaultVersion = 196864u;
        public const uint DefaultProfileId = 4155559655u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 19;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_ISAAC_NOVA_3_1_0 = 4155559655u;
        public const uint WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS = 1u;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED = 1;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY = 2;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT = 0;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT = 1;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL = 0;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN = 1;
        public const int CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS = 2;
        public const int CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS = 1;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT = 2;
        public const int CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER = 3;
        public const int CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS = 0;
        public const int CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP = 1;
        public const int CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF = 2;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",isaac_ros_nova_interfaces/EncoderTicks,isaac_ros_nova_interfaces/msg/EncoderTicks,isaac_ros_nova_interfaces/msg/CorrelatedTimestamp,isaac_ros_nova_interfaces/msg/NovaDiagnostics,sensor_msgs/msg/JointState,sensor_msgs/msg/Imu,sensor_msgs/msg/BatteryState,nav_msgs/msg/Odometry,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,diagnostic_msgs/msg/DiagnosticArray,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,isaac_ros_nova_interfaces/msg/NovaStatus,isaac_ros_segway_rmp/msg/SegwayStatus,isaac_ros_segway_rmp/srv/ResetIntegrator_Request,isaac_ros_segway_rmp/srv/ResetIntegrator_Response,sensor_msgs/msg/LaserScan,nav_msgs/msg/Path,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia/read,/nvidia/call,/nvidia/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia/call,/nvidia/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_command_result")]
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
        public const int DomainDof = 4;
        public const int DomainControlHz = 100;
        public const int NOVA_STATE_UNCONFIGURED = 1;
        public const int NOVA_STATE_ACTIVE = 3;
        public const int NOVA_NAV_TELEOP = 1;
        public const int NOVA_NAV_AUTONOMOUS = 2;
        public const int NOVA_HAWK_SYNC_ON = 1;
        public const int NOVA_LIDAR_XT32 = 2;
        public const int NOVA_CORRELATE_OK = 0;
        public const int NOVA_FAULT_NONE = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class NovaLifecycleModeCmd {
        public const int Magic = 1464996865;
        public int LifecycleReqCode;
        public int NavModeCode;
        public int RmpDriveEnable;
        public int SensorRigMask;
        public int WatchdogMs;
        public static NovaLifecycleModeCmd Sample() {
            NovaLifecycleModeCmd r = new NovaLifecycleModeCmd();
            r.LifecycleReqCode = 3;
            r.NavModeCode = 2;
            r.RmpDriveEnable = 1;
            r.SensorRigMask = 15;
            r.WatchdogMs = 200;
            return r;
        }
        public bool Validate() {
            if (LifecycleReqCode < 1 || LifecycleReqCode > 4) return false;
            if (NavModeCode < 0 || NavModeCode > 3) return false;
            if (RmpDriveEnable < 0 || RmpDriveEnable > 1) return false;
            if (SensorRigMask < 0 || SensorRigMask > 63) return false;
            if (WatchdogMs < 20 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LifecycleReqCode);
            DomainSpec.WriteI32Le(outBuf, 8, NavModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, RmpDriveEnable);
            DomainSpec.WriteI32Le(outBuf, 16, SensorRigMask);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static NovaLifecycleModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NovaLifecycleModeCmd r = new NovaLifecycleModeCmd();
            r.LifecycleReqCode = DomainSpec.ReadI32Le(data, 4);
            r.NavModeCode = DomainSpec.ReadI32Le(data, 8);
            r.RmpDriveEnable = DomainSpec.ReadI32Le(data, 12);
            r.SensorRigMask = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NovaChassisNavCmd {
        public const int Magic = 1464996866;
        public int CmdPriorityCode;
        public int VxMmS;
        public int VyMmS;
        public int WzMradS;
        public int WheelLimitRpm;
        public static NovaChassisNavCmd Sample() {
            NovaChassisNavCmd r = new NovaChassisNavCmd();
            r.CmdPriorityCode = 2;
            r.VxMmS = 1100;
            r.VyMmS = 0;
            r.WzMradS = 350;
            r.WheelLimitRpm = 180;
            return r;
        }
        public bool Validate() {
            if (CmdPriorityCode < 0 || CmdPriorityCode > 4) return false;
            if (VxMmS < -2000 || VxMmS > 2000) return false;
            if (VyMmS < -500 || VyMmS > 500) return false;
            if (WzMradS < -2500 || WzMradS > 2500) return false;
            if (WheelLimitRpm < 10 || WheelLimitRpm > 400) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CmdPriorityCode);
            DomainSpec.WriteI32Le(outBuf, 8, VxMmS);
            DomainSpec.WriteI32Le(outBuf, 12, VyMmS);
            DomainSpec.WriteI32Le(outBuf, 16, WzMradS);
            DomainSpec.WriteI32Le(outBuf, 20, WheelLimitRpm);
            return 24;
        }
        public static NovaChassisNavCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NovaChassisNavCmd r = new NovaChassisNavCmd();
            r.CmdPriorityCode = DomainSpec.ReadI32Le(data, 4);
            r.VxMmS = DomainSpec.ReadI32Le(data, 8);
            r.VyMmS = DomainSpec.ReadI32Le(data, 12);
            r.WzMradS = DomainSpec.ReadI32Le(data, 16);
            r.WheelLimitRpm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NovaSensorSyncCmd {
        public const int Magic = 1464996867;
        public int SyncEnableBit;
        public int HawkFpsHz;
        public int LidarHz;
        public int PtpOffsetUs;
        public int ExposureUs;
        public static NovaSensorSyncCmd Sample() {
            NovaSensorSyncCmd r = new NovaSensorSyncCmd();
            r.SyncEnableBit = 1;
            r.HawkFpsHz = 30;
            r.LidarHz = 10;
            r.PtpOffsetUs = 12;
            r.ExposureUs = 8500;
            return r;
        }
        public bool Validate() {
            if (SyncEnableBit < 0 || SyncEnableBit > 1) return false;
            if (HawkFpsHz < 10 || HawkFpsHz > 60) return false;
            if (LidarHz < 5 || LidarHz > 20) return false;
            if (PtpOffsetUs < -1000 || PtpOffsetUs > 1000) return false;
            if (ExposureUs < 100 || ExposureUs > 30000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SyncEnableBit);
            DomainSpec.WriteI32Le(outBuf, 8, HawkFpsHz);
            DomainSpec.WriteI32Le(outBuf, 12, LidarHz);
            DomainSpec.WriteI32Le(outBuf, 16, PtpOffsetUs);
            DomainSpec.WriteI32Le(outBuf, 20, ExposureUs);
            return 24;
        }
        public static NovaSensorSyncCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NovaSensorSyncCmd r = new NovaSensorSyncCmd();
            r.SyncEnableBit = DomainSpec.ReadI32Le(data, 4);
            r.HawkFpsHz = DomainSpec.ReadI32Le(data, 8);
            r.LidarHz = DomainSpec.ReadI32Le(data, 12);
            r.PtpOffsetUs = DomainSpec.ReadI32Le(data, 16);
            r.ExposureUs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NovaHealthTelemetry {
        public const int Magic = 1464996868;
        public int PlatformStateCode;
        public int LeftTicksDelta;
        public int RightTicksDelta;
        public int CorrelateErrUs;
        public int OrinTempMc;
        public static NovaHealthTelemetry Sample() {
            NovaHealthTelemetry r = new NovaHealthTelemetry();
            r.PlatformStateCode = 3;
            r.LeftTicksDelta = 2048;
            r.RightTicksDelta = 2052;
            r.CorrelateErrUs = 45;
            r.OrinTempMc = 54200;
            return r;
        }
        public bool Validate() {
            if (PlatformStateCode < 1 || PlatformStateCode > 4) return false;
            if (LeftTicksDelta < -100000 || LeftTicksDelta > 100000) return false;
            if (RightTicksDelta < -100000 || RightTicksDelta > 100000) return false;
            if (CorrelateErrUs < 0 || CorrelateErrUs > 5000) return false;
            if (OrinTempMc < 0 || OrinTempMc > 95000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PlatformStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, LeftTicksDelta);
            DomainSpec.WriteI32Le(outBuf, 12, RightTicksDelta);
            DomainSpec.WriteI32Le(outBuf, 16, CorrelateErrUs);
            DomainSpec.WriteI32Le(outBuf, 20, OrinTempMc);
            return 24;
        }
        public static NovaHealthTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NovaHealthTelemetry r = new NovaHealthTelemetry();
            r.PlatformStateCode = DomainSpec.ReadI32Le(data, 4);
            r.LeftTicksDelta = DomainSpec.ReadI32Le(data, 8);
            r.RightTicksDelta = DomainSpec.ReadI32Le(data, 12);
            r.CorrelateErrUs = DomainSpec.ReadI32Le(data, 16);
            r.OrinTempMc = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NovaSystemLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NovaSystemLifecycleClient(RobotClient client) { Client = client; }
        public uint ActivateNovaManager(NovaLifecycleModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class NovaOdometryNavClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NovaOdometryNavClient(RobotClient client) { Client = client; }
        public uint SendCarterTwistCommand(NovaChassisNavCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class NovaHawkSensorSyncClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NovaHawkSensorSyncClient(RobotClient client) { Client = client; }
        public uint ConfigureHawkPtpSync(NovaSensorSyncCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class NovaHealthTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NovaHealthTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeEncoderTicks(NovaHealthTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 15;
        public const int Nv = 14;
        public const int Nu = 8;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,";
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
