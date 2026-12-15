using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[1];
        public int Temps;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Temps = (int)(41);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 1, out bits, out rec.positions[0])) return null;
            rec.Temps = unchecked((int)(uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 32 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Temps);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.trossen.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 2513120984u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 19;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_INTERBOTIX_ROS2_2_0_0 = 3548952230u;
        public const uint PROFILE_INTERBOTIX_1_0_0 = 2513120984u;
        public const uint WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS = 1u;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION = 0;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION = 1;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY = 2;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM = 3;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP = 0;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE = 1;
        public const int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C = 80;
        public const int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM = 250;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT = 4;
        public const int CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS = 5;
        public const int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C = 70;
        public const int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM = 150;
        public const int CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM = 350;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/trossen/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/trossen/publish,/trossen/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_trossen_command_result")]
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
        public const int INTERBOTIX_OP_POSITION = 0;
        public const int INTERBOTIX_OP_EXT_POSITION = 1;
        public const int INTERBOTIX_OP_VELOCITY = 2;
        public const int INTERBOTIX_OP_PWM = 3;
        public const int INTERBOTIX_TORQUE_ON = 1;
        public const int INTERBOTIX_TORQUE_OFF = 0;
        public const int INTERBOTIX_GRIPPER_RELEASE = 0;
        public const int INTERBOTIX_GRIPPER_GRASP = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class InterbotixOperatingModeCmd {
        public const int Magic = 1464999425;
        public int CmdTargetType;
        public int OperatingMode;
        public int TorqueEnableBit;
        public int ProfileVelMs;
        public int ProfileAccMs;
        public static InterbotixOperatingModeCmd Sample() {
            InterbotixOperatingModeCmd r = new InterbotixOperatingModeCmd();
            r.CmdTargetType = 0;
            r.OperatingMode = 0;
            r.TorqueEnableBit = 1;
            r.ProfileVelMs = 1200;
            r.ProfileAccMs = 300;
            return r;
        }
        public bool Validate() {
            if (CmdTargetType < 0 || CmdTargetType > 2) return false;
            if (OperatingMode < 0 || OperatingMode > 5) return false;
            if (TorqueEnableBit < 0 || TorqueEnableBit > 1) return false;
            if (ProfileVelMs < 0 || ProfileVelMs > 10000) return false;
            if (ProfileAccMs < 0 || ProfileAccMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CmdTargetType);
            DomainSpec.WriteI32Le(outBuf, 8, OperatingMode);
            DomainSpec.WriteI32Le(outBuf, 12, TorqueEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, ProfileVelMs);
            DomainSpec.WriteI32Le(outBuf, 20, ProfileAccMs);
            return 24;
        }
        public static InterbotixOperatingModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            InterbotixOperatingModeCmd r = new InterbotixOperatingModeCmd();
            r.CmdTargetType = DomainSpec.ReadI32Le(data, 4);
            r.OperatingMode = DomainSpec.ReadI32Le(data, 8);
            r.TorqueEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.ProfileVelMs = DomainSpec.ReadI32Le(data, 16);
            r.ProfileAccMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class InterbotixJointGroupCmd {
        public const int Magic = 1464999426;
        public int GroupIdx;
        public int JointIdx;
        public int AngleMrad;
        public int MovingTimeMs;
        public int AccelTimeMs;
        public static InterbotixJointGroupCmd Sample() {
            InterbotixJointGroupCmd r = new InterbotixJointGroupCmd();
            r.GroupIdx = 0;
            r.JointIdx = 1;
            r.AngleMrad = 520;
            r.MovingTimeMs = 1500;
            r.AccelTimeMs = 300;
            return r;
        }
        public bool Validate() {
            if (GroupIdx < 0 || GroupIdx > 4) return false;
            if (JointIdx < 0 || JointIdx > 5) return false;
            if (AngleMrad < -3142 || AngleMrad > 3142) return false;
            if (MovingTimeMs < 10 || MovingTimeMs > 30000) return false;
            if (AccelTimeMs < 0 || AccelTimeMs > 10000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GroupIdx);
            DomainSpec.WriteI32Le(outBuf, 8, JointIdx);
            DomainSpec.WriteI32Le(outBuf, 12, AngleMrad);
            DomainSpec.WriteI32Le(outBuf, 16, MovingTimeMs);
            DomainSpec.WriteI32Le(outBuf, 20, AccelTimeMs);
            return 24;
        }
        public static InterbotixJointGroupCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            InterbotixJointGroupCmd r = new InterbotixJointGroupCmd();
            r.GroupIdx = DomainSpec.ReadI32Le(data, 4);
            r.JointIdx = DomainSpec.ReadI32Le(data, 8);
            r.AngleMrad = DomainSpec.ReadI32Le(data, 12);
            r.MovingTimeMs = DomainSpec.ReadI32Le(data, 16);
            r.AccelTimeMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class InterbotixGripperPwmCmd {
        public const int Magic = 1464999427;
        public int GripperModeCode;
        public int PwmCmdTicks;
        public int DelayMs;
        public int PressurePermille;
        public int SleepPoseBit;
        public static InterbotixGripperPwmCmd Sample() {
            InterbotixGripperPwmCmd r = new InterbotixGripperPwmCmd();
            r.GripperModeCode = 1;
            r.PwmCmdTicks = 250;
            r.DelayMs = 400;
            r.PressurePermille = 550;
            r.SleepPoseBit = 0;
            return r;
        }
        public bool Validate() {
            if (GripperModeCode < 0 || GripperModeCode > 2) return false;
            if (PwmCmdTicks < -500 || PwmCmdTicks > 500) return false;
            if (DelayMs < 0 || DelayMs > 5000) return false;
            if (PressurePermille < 100 || PressurePermille > 1000) return false;
            if (SleepPoseBit < 0 || SleepPoseBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, PwmCmdTicks);
            DomainSpec.WriteI32Le(outBuf, 12, DelayMs);
            DomainSpec.WriteI32Le(outBuf, 16, PressurePermille);
            DomainSpec.WriteI32Le(outBuf, 20, SleepPoseBit);
            return 24;
        }
        public static InterbotixGripperPwmCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            InterbotixGripperPwmCmd r = new InterbotixGripperPwmCmd();
            r.GripperModeCode = DomainSpec.ReadI32Le(data, 4);
            r.PwmCmdTicks = DomainSpec.ReadI32Le(data, 8);
            r.DelayMs = DomainSpec.ReadI32Le(data, 12);
            r.PressurePermille = DomainSpec.ReadI32Le(data, 16);
            r.SleepPoseBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class InterbotixArmTelemetry {
        public const int Magic = 1464999428;
        public int JointCount;
        public int WaistTempC;
        public int ShoulderTempC;
        public int MeasQMrad;
        public int TorqueEnabledBit;
        public static InterbotixArmTelemetry Sample() {
            InterbotixArmTelemetry r = new InterbotixArmTelemetry();
            r.JointCount = 6;
            r.WaistTempC = 41;
            r.ShoulderTempC = 43;
            r.MeasQMrad = 518;
            r.TorqueEnabledBit = 1;
            return r;
        }
        public bool Validate() {
            if (JointCount < 1 || JointCount > 8) return false;
            if (WaistTempC < 0 || WaistTempC > 85) return false;
            if (ShoulderTempC < 0 || ShoulderTempC > 85) return false;
            if (MeasQMrad < -3142 || MeasQMrad > 3142) return false;
            if (TorqueEnabledBit < 0 || TorqueEnabledBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, JointCount);
            DomainSpec.WriteI32Le(outBuf, 8, WaistTempC);
            DomainSpec.WriteI32Le(outBuf, 12, ShoulderTempC);
            DomainSpec.WriteI32Le(outBuf, 16, MeasQMrad);
            DomainSpec.WriteI32Le(outBuf, 20, TorqueEnabledBit);
            return 24;
        }
        public static InterbotixArmTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            InterbotixArmTelemetry r = new InterbotixArmTelemetry();
            r.JointCount = DomainSpec.ReadI32Le(data, 4);
            r.WaistTempC = DomainSpec.ReadI32Le(data, 8);
            r.ShoulderTempC = DomainSpec.ReadI32Le(data, 12);
            r.MeasQMrad = DomainSpec.ReadI32Le(data, 16);
            r.TorqueEnabledBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class InterbotixModeConfigClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public InterbotixModeConfigClient(RobotClient client) { Client = client; }
        public uint SetOperatingModeAndTorque(InterbotixOperatingModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class InterbotixJointGroupClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public InterbotixJointGroupClient(RobotClient client) { Client = client; }
        public uint PublishJointGroupCommand(InterbotixJointGroupCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class InterbotixGripperPwmClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public InterbotixGripperPwmClient(RobotClient client) { Client = client; }
        public uint ActuateGripperPwm(InterbotixGripperPwmCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class InterbotixArmTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public InterbotixArmTelemetryClient(RobotClient client) { Client = client; }
        public uint ReadJointTempsAndLoads(InterbotixArmTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",interbotix_xs_msgs,interbotix_xs_modules,";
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
