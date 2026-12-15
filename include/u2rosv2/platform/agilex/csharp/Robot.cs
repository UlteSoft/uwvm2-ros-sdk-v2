using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public double Soc;
        public double BatteryVoltage;
        public double BatteryCurrent;
        public byte AlarmStatus1;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Soc = 73.5;
            rec.BatteryVoltage = 48.25;
            rec.BatteryCurrent = -1.5;
            rec.AlarmStatus1 = (byte)(2);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Soc = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[1])) return null;
            rec.BatteryVoltage = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 3, 0, out bits, out rec.positions[2])) return null;
            rec.BatteryCurrent = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 5, 0, out bits, out rec.positions[3])) return null;
            rec.AlarmStatus1 = unchecked((byte)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Soc);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            int at1 = wire == null ? 16 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.BatteryVoltage);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            int at2 = wire == null ? 24 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.BatteryCurrent);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            int at3 = wire == null ? 40 : positions[3];
            dst[at3] = unchecked((byte)this.AlarmStatus1);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.agilex.v1";
        public const uint DefaultVersion = 771u;
        public const uint DefaultProfileId = 3566125322u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 14;
        public const int WireTypeCount = 20;
        public const int OfficialRecordCount = 20;
        public const int OfficialConstantCount = 14;
        public const int RouteCount = 89;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 66;
        public const int CommandRouteCount = 23;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_BUNKER_ROS2_0_1_0 = 4088204024u;
        public const uint PROFILE_BUNKER_ROS_0_3_3 = 1158266563u;
        public const uint PROFILE_HUNTER_ROS2_0_0_0 = 602953770u;
        public const uint PROFILE_HUNTER_ROS_0_0_0 = 2556491372u;
        public const uint PROFILE_LIMO_ROS2_0_0_1 = 1803409470u;
        public const uint PROFILE_LIMO_ROS_0_0_0 = 2011160489u;
        public const uint PROFILE_RANGER_ROS2_0_0_1 = 3843848140u;
        public const uint PROFILE_RANGER_ROS_0_1_0 = 1994716960u;
        public const uint PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 = 3115481864u;
        public const uint PROFILE_SCOUT_ROS2_0_1_0 = 2966649747u;
        public const uint PROFILE_SCOUT_ROS_0_3_3 = 3566125322u;
        public const uint PROFILE_TITAN_ROS_0_1_0 = 371417601u;
        public const uint PROFILE_TRACER_ROS2_0_1_0 = 3984242740u;
        public const uint PROFILE_TRACER_ROS_0_0_0 = 1704217659u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS = 756478153u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS = 1545351409u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE = 1904982770u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE = 3246500489u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD = 3284720527u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE = 3772078606u;
        public const uint WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS = 4263365726u;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH = 2;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF = 0;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON = 1;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM = 3;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT = 0;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR = 1;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT = 1;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT = 0;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT = 3;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT = 2;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL = 0;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP = 1;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC = 0;
        public const int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN = 1;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agilex_command_result")]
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
        public const int DomainDof = 6;
        public const int DomainControlHz = 200;
        public const int AGILEX_CTRL_IDLE = 0;
        public const int AGILEX_CTRL_CAN = 1;
        public const int AGILEX_CTRL_RC = 2;
        public const int AGILEX_LIGHT_CONST_ON = 1;
        public const int AGILEX_LIGHT_BREATH = 2;
        public const int AGILEX_PARK_OFF = 0;
        public const int AGILEX_PARK_ON = 1;
        public const int AGILEX_GRIPPER_ENABLE = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class AgilexChassisModeCmd {
        public const int Magic = 1464992513;
        public int CtrlModeCode;
        public int ParkBrakeFlag;
        public int CanBusIdx;
        public int BaseStateReq;
        public int WatchdogMs;
        public static AgilexChassisModeCmd Sample() {
            AgilexChassisModeCmd r = new AgilexChassisModeCmd();
            r.CtrlModeCode = 1;
            r.ParkBrakeFlag = 0;
            r.CanBusIdx = 0;
            r.BaseStateReq = 1;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (CtrlModeCode < 0 || CtrlModeCode > 3) return false;
            if (ParkBrakeFlag < 0 || ParkBrakeFlag > 1) return false;
            if (CanBusIdx < 0 || CanBusIdx > 3) return false;
            if (BaseStateReq < 0 || BaseStateReq > 4) return false;
            if (WatchdogMs < 20 || WatchdogMs > 2000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ParkBrakeFlag);
            DomainSpec.WriteI32Le(outBuf, 12, CanBusIdx);
            DomainSpec.WriteI32Le(outBuf, 16, BaseStateReq);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static AgilexChassisModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AgilexChassisModeCmd r = new AgilexChassisModeCmd();
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ParkBrakeFlag = DomainSpec.ReadI32Le(data, 8);
            r.CanBusIdx = DomainSpec.ReadI32Le(data, 12);
            r.BaseStateReq = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AgilexTwistArmCmd {
        public const int Magic = 1464992514;
        public int DriveModeCode;
        public int ArmJointIdx;
        public int LinearXMmS;
        public int AngularZMradS;
        public int JointPosMrad;
        public static AgilexTwistArmCmd Sample() {
            AgilexTwistArmCmd r = new AgilexTwistArmCmd();
            r.DriveModeCode = 1;
            r.ArmJointIdx = 0;
            r.LinearXMmS = 600;
            r.AngularZMradS = 300;
            r.JointPosMrad = 420;
            return r;
        }
        public bool Validate() {
            if (DriveModeCode < 0 || DriveModeCode > 3) return false;
            if (ArmJointIdx < 0 || ArmJointIdx > 5) return false;
            if (LinearXMmS < -3000 || LinearXMmS > 3000) return false;
            if (AngularZMradS < -2500 || AngularZMradS > 2500) return false;
            if (JointPosMrad < -3142 || JointPosMrad > 3142) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, DriveModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ArmJointIdx);
            DomainSpec.WriteI32Le(outBuf, 12, LinearXMmS);
            DomainSpec.WriteI32Le(outBuf, 16, AngularZMradS);
            DomainSpec.WriteI32Le(outBuf, 20, JointPosMrad);
            return 24;
        }
        public static AgilexTwistArmCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AgilexTwistArmCmd r = new AgilexTwistArmCmd();
            r.DriveModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ArmJointIdx = DomainSpec.ReadI32Le(data, 8);
            r.LinearXMmS = DomainSpec.ReadI32Le(data, 12);
            r.AngularZMradS = DomainSpec.ReadI32Le(data, 16);
            r.JointPosMrad = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AgilexPiperGripperCmd {
        public const int Magic = 1464992515;
        public int GripperEnableFlag;
        public int StrokeUm;
        public int EffortMn;
        public int LightModeCode;
        public int LightPct;
        public static AgilexPiperGripperCmd Sample() {
            AgilexPiperGripperCmd r = new AgilexPiperGripperCmd();
            r.GripperEnableFlag = 1;
            r.StrokeUm = 35000;
            r.EffortMn = 15000;
            r.LightModeCode = 1;
            r.LightPct = 80;
            return r;
        }
        public bool Validate() {
            if (GripperEnableFlag < 0 || GripperEnableFlag > 1) return false;
            if (StrokeUm < 0 || StrokeUm > 70000) return false;
            if (EffortMn < 500 || EffortMn > 50000) return false;
            if (LightModeCode < 0 || LightModeCode > 3) return false;
            if (LightPct < 0 || LightPct > 100) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperEnableFlag);
            DomainSpec.WriteI32Le(outBuf, 8, StrokeUm);
            DomainSpec.WriteI32Le(outBuf, 12, EffortMn);
            DomainSpec.WriteI32Le(outBuf, 16, LightModeCode);
            DomainSpec.WriteI32Le(outBuf, 20, LightPct);
            return 24;
        }
        public static AgilexPiperGripperCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AgilexPiperGripperCmd r = new AgilexPiperGripperCmd();
            r.GripperEnableFlag = DomainSpec.ReadI32Le(data, 4);
            r.StrokeUm = DomainSpec.ReadI32Le(data, 8);
            r.EffortMn = DomainSpec.ReadI32Le(data, 12);
            r.LightModeCode = DomainSpec.ReadI32Le(data, 16);
            r.LightPct = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AgilexPlatformTelemetry {
        public const int Magic = 1464992516;
        public int CtrlModeCode;
        public int BmsVoltageMv;
        public int BmsCurrentMa;
        public int MeasVelMmS;
        public int FaultCodeWord;
        public static AgilexPlatformTelemetry Sample() {
            AgilexPlatformTelemetry r = new AgilexPlatformTelemetry();
            r.CtrlModeCode = 1;
            r.BmsVoltageMv = 26400;
            r.BmsCurrentMa = 3200;
            r.MeasVelMmS = 595;
            r.FaultCodeWord = 0;
            return r;
        }
        public bool Validate() {
            if (CtrlModeCode < 0 || CtrlModeCode > 3) return false;
            if (BmsVoltageMv < 20000 || BmsVoltageMv > 30500) return false;
            if (BmsCurrentMa < -50000 || BmsCurrentMa > 50000) return false;
            if (MeasVelMmS < -3000 || MeasVelMmS > 3000) return false;
            if (FaultCodeWord < 0 || FaultCodeWord > 65535) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, BmsVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 12, BmsCurrentMa);
            DomainSpec.WriteI32Le(outBuf, 16, MeasVelMmS);
            DomainSpec.WriteI32Le(outBuf, 20, FaultCodeWord);
            return 24;
        }
        public static AgilexPlatformTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AgilexPlatformTelemetry r = new AgilexPlatformTelemetry();
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 4);
            r.BmsVoltageMv = DomainSpec.ReadI32Le(data, 8);
            r.BmsCurrentMa = DomainSpec.ReadI32Le(data, 12);
            r.MeasVelMmS = DomainSpec.ReadI32Le(data, 16);
            r.FaultCodeWord = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AgilexChassisModeClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AgilexChassisModeClient(RobotClient client) { Client = client; }
        public uint EnableCanControlMode(AgilexChassisModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AgilexMobilityArmClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AgilexMobilityArmClient(RobotClient client) { Client = client; }
        public uint SendMotionTwistOrJoint(AgilexTwistArmCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AgilexPiperGripperClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AgilexPiperGripperClient(RobotClient client) { Client = client; }
        public uint SetGripperAndLights(AgilexPiperGripperCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AgilexPlatformTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AgilexPlatformTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeBmsAndMotion(AgilexPlatformTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 8;
        public const int Nv = 8;
        public const int Nu = 7;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",scout_msgs,piper_msgs,ugv_sdk,";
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
