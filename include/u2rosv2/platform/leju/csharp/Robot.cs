using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public uint Voltage;
        public int Current;
        public byte Percentage;
        public short Temperatures;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Voltage = 48750u;
            rec.Current = (int)(-2100);
            rec.Percentage = (byte)(65);
            rec.Temperatures = (short)(-3);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[0])) return null;
            rec.Voltage = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[1])) return null;
            rec.Current = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 5, 0, out bits, out rec.positions[2])) return null;
            rec.Percentage = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 8, 1, out bits, out rec.positions[3])) return null;
            rec.Temperatures = unchecked((short)(ushort)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 1 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Voltage);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 5 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Current);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 17 : positions[2];
            dst[at2] = unchecked((byte)this.Percentage);
            int at3 = wire == null ? 26 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.Temperatures);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 2); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.leju.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 1738202912u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 17;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_KUAVO_ROS2_1_0_0 = 3019308907u;
        public const uint PROFILE_KUAVO_1_0_0 = 1738202912u;
        public const uint WIRE_TYPE_KUAVO_MSGS_BATTERYINFO = 1u;
        public const int CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP = 0;
        public const int CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO = 1;
        public const int CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN = 2;
        public const int CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING = 0;
        public const int CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING = 1;
        public const int CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT = 0;
        public const int CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT = 1;
        public const int CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT = 2;
        public const int CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE = 0;
        public const int CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK = 1;
        public const int CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ = 500;
        public const int CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL = 3;
        public const int CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/leju/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/leju/publish,/leju/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_leju_command_result")]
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
        public const int DomainDof = 28;
        public const int DomainControlHz = 500;
        public const int KUAVO_PHASE_PASSIVE = 0;
        public const int KUAVO_PHASE_STAND = 1;
        public const int KUAVO_PHASE_TROT_WALK = 2;
        public const int KUAVO_PHASE_ARM_TRAJ = 3;
        public const int KUAVO_ARM_MODE_AUTO = 2;
        public const int KUAVO_HAND_SIDE_LEFT = 0;
        public const int KUAVO_HAND_SIDE_RIGHT = 1;
        public const int KUAVO_BMS_NORMAL = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class KuavoPhaseModeCmd {
        public const int Magic = 1464996353;
        public int GaitPhaseCode;
        public int ArmCtrlMode;
        public int ChassisEnableBit;
        public int CalibZeroBit;
        public int WatchdogMs;
        public static KuavoPhaseModeCmd Sample() {
            KuavoPhaseModeCmd r = new KuavoPhaseModeCmd();
            r.GaitPhaseCode = 2;
            r.ArmCtrlMode = 2;
            r.ChassisEnableBit = 1;
            r.CalibZeroBit = 0;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (GaitPhaseCode < 0 || GaitPhaseCode > 6) return false;
            if (ArmCtrlMode < 0 || ArmCtrlMode > 3) return false;
            if (ChassisEnableBit < 0 || ChassisEnableBit > 1) return false;
            if (CalibZeroBit < 0 || CalibZeroBit > 1) return false;
            if (WatchdogMs < 10 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GaitPhaseCode);
            DomainSpec.WriteI32Le(outBuf, 8, ArmCtrlMode);
            DomainSpec.WriteI32Le(outBuf, 12, ChassisEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, CalibZeroBit);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static KuavoPhaseModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KuavoPhaseModeCmd r = new KuavoPhaseModeCmd();
            r.GaitPhaseCode = DomainSpec.ReadI32Le(data, 4);
            r.ArmCtrlMode = DomainSpec.ReadI32Le(data, 8);
            r.ChassisEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.CalibZeroBit = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KuavoWholeBodyJointCmd {
        public const int Magic = 1464996354;
        public int JointSlotIdx;
        public int QDesMrad;
        public int DqDesMradS;
        public int CmdVxMmS;
        public int CmdWzMradS;
        public static KuavoWholeBodyJointCmd Sample() {
            KuavoWholeBodyJointCmd r = new KuavoWholeBodyJointCmd();
            r.JointSlotIdx = 4;
            r.QDesMrad = 320;
            r.DqDesMradS = 600;
            r.CmdVxMmS = 450;
            r.CmdWzMradS = 0;
            return r;
        }
        public bool Validate() {
            if (JointSlotIdx < 0 || JointSlotIdx > 27) return false;
            if (QDesMrad < -3142 || QDesMrad > 3142) return false;
            if (DqDesMradS < -8000 || DqDesMradS > 8000) return false;
            if (CmdVxMmS < -1200 || CmdVxMmS > 1500) return false;
            if (CmdWzMradS < -1200 || CmdWzMradS > 1200) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, JointSlotIdx);
            DomainSpec.WriteI32Le(outBuf, 8, QDesMrad);
            DomainSpec.WriteI32Le(outBuf, 12, DqDesMradS);
            DomainSpec.WriteI32Le(outBuf, 16, CmdVxMmS);
            DomainSpec.WriteI32Le(outBuf, 20, CmdWzMradS);
            return 24;
        }
        public static KuavoWholeBodyJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KuavoWholeBodyJointCmd r = new KuavoWholeBodyJointCmd();
            r.JointSlotIdx = DomainSpec.ReadI32Le(data, 4);
            r.QDesMrad = DomainSpec.ReadI32Le(data, 8);
            r.DqDesMradS = DomainSpec.ReadI32Le(data, 12);
            r.CmdVxMmS = DomainSpec.ReadI32Le(data, 16);
            r.CmdWzMradS = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KuavoDexHandHeadCmd {
        public const int Magic = 1464996355;
        public int HandSideCode;
        public int FingerMask;
        public int GraspPermille;
        public int HeadYawMrad;
        public int HeadPitchMrad;
        public static KuavoDexHandHeadCmd Sample() {
            KuavoDexHandHeadCmd r = new KuavoDexHandHeadCmd();
            r.HandSideCode = 1;
            r.FingerMask = 31;
            r.GraspPermille = 700;
            r.HeadYawMrad = 100;
            r.HeadPitchMrad = -150;
            return r;
        }
        public bool Validate() {
            if (HandSideCode < 0 || HandSideCode > 1) return false;
            if (FingerMask < 0 || FingerMask > 63) return false;
            if (GraspPermille < 0 || GraspPermille > 1000) return false;
            if (HeadYawMrad < -1200 || HeadYawMrad > 1200) return false;
            if (HeadPitchMrad < -600 || HeadPitchMrad > 600) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HandSideCode);
            DomainSpec.WriteI32Le(outBuf, 8, FingerMask);
            DomainSpec.WriteI32Le(outBuf, 12, GraspPermille);
            DomainSpec.WriteI32Le(outBuf, 16, HeadYawMrad);
            DomainSpec.WriteI32Le(outBuf, 20, HeadPitchMrad);
            return 24;
        }
        public static KuavoDexHandHeadCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KuavoDexHandHeadCmd r = new KuavoDexHandHeadCmd();
            r.HandSideCode = DomainSpec.ReadI32Le(data, 4);
            r.FingerMask = DomainSpec.ReadI32Le(data, 8);
            r.GraspPermille = DomainSpec.ReadI32Le(data, 12);
            r.HeadYawMrad = DomainSpec.ReadI32Le(data, 16);
            r.HeadPitchMrad = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KuavoHumanoidTelemetry {
        public const int Magic = 1464996356;
        public int GaitPhaseCode;
        public int PackVoltageMv;
        public int BattSocPct;
        public int JointQMrad;
        public int TempMaxMc;
        public static KuavoHumanoidTelemetry Sample() {
            KuavoHumanoidTelemetry r = new KuavoHumanoidTelemetry();
            r.GaitPhaseCode = 2;
            r.PackVoltageMv = 51200;
            r.BattSocPct = 86;
            r.JointQMrad = 318;
            r.TempMaxMc = 38500;
            return r;
        }
        public bool Validate() {
            if (GaitPhaseCode < 0 || GaitPhaseCode > 6) return false;
            if (PackVoltageMv < 38000 || PackVoltageMv > 58800) return false;
            if (BattSocPct < 0 || BattSocPct > 100) return false;
            if (JointQMrad < -3142 || JointQMrad > 3142) return false;
            if (TempMaxMc < -10000 || TempMaxMc > 90000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GaitPhaseCode);
            DomainSpec.WriteI32Le(outBuf, 8, PackVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 12, BattSocPct);
            DomainSpec.WriteI32Le(outBuf, 16, JointQMrad);
            DomainSpec.WriteI32Le(outBuf, 20, TempMaxMc);
            return 24;
        }
        public static KuavoHumanoidTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KuavoHumanoidTelemetry r = new KuavoHumanoidTelemetry();
            r.GaitPhaseCode = DomainSpec.ReadI32Le(data, 4);
            r.PackVoltageMv = DomainSpec.ReadI32Le(data, 8);
            r.BattSocPct = DomainSpec.ReadI32Le(data, 12);
            r.JointQMrad = DomainSpec.ReadI32Le(data, 16);
            r.TempMaxMc = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KuavoPhaseLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KuavoPhaseLifecycleClient(RobotClient client) { Client = client; }
        public uint ChangeGaitPhaseAndArmMode(KuavoPhaseModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KuavoWholeBodyMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KuavoWholeBodyMotionClient(RobotClient client) { Client = client; }
        public uint PublishWholeBodyCmd(KuavoWholeBodyJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KuavoDexHandHeadClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KuavoDexHandHeadClient(RobotClient client) { Client = client; }
        public uint ControlDexHandAndHead(KuavoDexHandHeadCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KuavoHumanoidTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KuavoHumanoidTelemetryClient(RobotClient client) { Client = client; }
        public uint ReadBatteryAndSensors(KuavoHumanoidTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nv = 13;
        public const int Nu = 3;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",kuavo_msgs,kuavo_sdk,";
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
