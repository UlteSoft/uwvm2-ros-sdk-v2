using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public float Confidence;
        public double PosePosePositionZ;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Confidence = 0.75f;
            rec.PosePosePositionZ = 0.125;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 14, 0, out bits, out rec.positions[0])) return null;
            rec.Confidence = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 8, 0, out bits, out rec.positions[1])) return null;
            rec.PosePosePositionZ = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 112 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Confidence);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 4);
            int at1 = wire == null ? 60 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.PosePosePositionZ);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 8);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.ubtech.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 4288009472u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 18;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_TK_SDK_1_0_0 = 4288009472u;
        public const uint WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE = 1u;
        public const int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND = 0;
        public const int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK = 1;
        public const int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH = 2;
        public const int CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT = 0;
        public const int CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT = 1;
        public const int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION = 1;
        public const int CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON = 1;
        public const int CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED = 1;
        public const int CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP = 3;
        public const int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY = 2;
        public const int CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE = 3;
        public const int CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF = 0;
        public const int CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ubtech/read,/ubtech/call,/ubtech/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ubtech/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ubtech/call,/ubtech/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ubtech_command_result")]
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
        public const int DomainDof = 32;
        public const int DomainControlHz = 500;
        public const int WALKER_GAIT_STAND = 0;
        public const int WALKER_GAIT_WALK = 1;
        public const int WALKER_GAIT_CROUCH = 2;
        public const int WALKER_LIMB_UPPER = 1;
        public const int WALKER_LIMB_LOWER = 2;
        public const int WALKER_HAND_LEFT = 0;
        public const int WALKER_HAND_RIGHT = 1;
        public const int WALKER_SERVO_ENABLED = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class WalkerGaitModeCmd {
        public const int Magic = 1464999681;
        public int GaitModeCode;
        public int ServoPowerBit;
        public int WalkStepHzX10;
        public int StepLengthMm;
        public int WatchdogMs;
        public static WalkerGaitModeCmd Sample() {
            WalkerGaitModeCmd r = new WalkerGaitModeCmd();
            r.GaitModeCode = 1;
            r.ServoPowerBit = 1;
            r.WalkStepHzX10 = 15;
            r.StepLengthMm = 220;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (GaitModeCode < 0 || GaitModeCode > 5) return false;
            if (ServoPowerBit < 0 || ServoPowerBit > 1) return false;
            if (WalkStepHzX10 < 5 || WalkStepHzX10 > 30) return false;
            if (StepLengthMm < 0 || StepLengthMm > 450) return false;
            if (WatchdogMs < 10 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GaitModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ServoPowerBit);
            DomainSpec.WriteI32Le(outBuf, 12, WalkStepHzX10);
            DomainSpec.WriteI32Le(outBuf, 16, StepLengthMm);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static WalkerGaitModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WalkerGaitModeCmd r = new WalkerGaitModeCmd();
            r.GaitModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ServoPowerBit = DomainSpec.ReadI32Le(data, 8);
            r.WalkStepHzX10 = DomainSpec.ReadI32Le(data, 12);
            r.StepLengthMm = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WalkerLimbJointCmd {
        public const int Magic = 1464999682;
        public int LimbGroupCode;
        public int JointIndex;
        public int PosQMrad;
        public int VelDqMradS;
        public int StiffnessPermille;
        public static WalkerLimbJointCmd Sample() {
            WalkerLimbJointCmd r = new WalkerLimbJointCmd();
            r.LimbGroupCode = 1;
            r.JointIndex = 6;
            r.PosQMrad = 480;
            r.VelDqMradS = 950;
            r.StiffnessPermille = 750;
            return r;
        }
        public bool Validate() {
            if (LimbGroupCode < 1 || LimbGroupCode > 2) return false;
            if (JointIndex < 0 || JointIndex > 31) return false;
            if (PosQMrad < -3142 || PosQMrad > 3142) return false;
            if (VelDqMradS < -6000 || VelDqMradS > 6000) return false;
            if (StiffnessPermille < 0 || StiffnessPermille > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LimbGroupCode);
            DomainSpec.WriteI32Le(outBuf, 8, JointIndex);
            DomainSpec.WriteI32Le(outBuf, 12, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, VelDqMradS);
            DomainSpec.WriteI32Le(outBuf, 20, StiffnessPermille);
            return 24;
        }
        public static WalkerLimbJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WalkerLimbJointCmd r = new WalkerLimbJointCmd();
            r.LimbGroupCode = DomainSpec.ReadI32Le(data, 4);
            r.JointIndex = DomainSpec.ReadI32Le(data, 8);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 12);
            r.VelDqMradS = DomainSpec.ReadI32Le(data, 16);
            r.StiffnessPermille = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WalkerHandGraspCmd {
        public const int Magic = 1464999683;
        public int HandSideCode;
        public int CandidateScorePermille;
        public int GraspWidthUm;
        public int GraspForceMn;
        public int ObjectClassId;
        public static WalkerHandGraspCmd Sample() {
            WalkerHandGraspCmd r = new WalkerHandGraspCmd();
            r.HandSideCode = 1;
            r.CandidateScorePermille = 880;
            r.GraspWidthUm = 48000;
            r.GraspForceMn = 12000;
            r.ObjectClassId = 12;
            return r;
        }
        public bool Validate() {
            if (HandSideCode < 0 || HandSideCode > 1) return false;
            if (CandidateScorePermille < 0 || CandidateScorePermille > 1000) return false;
            if (GraspWidthUm < 0 || GraspWidthUm > 95000) return false;
            if (GraspForceMn < 500 || GraspForceMn > 30000) return false;
            if (ObjectClassId < 0 || ObjectClassId > 10000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HandSideCode);
            DomainSpec.WriteI32Le(outBuf, 8, CandidateScorePermille);
            DomainSpec.WriteI32Le(outBuf, 12, GraspWidthUm);
            DomainSpec.WriteI32Le(outBuf, 16, GraspForceMn);
            DomainSpec.WriteI32Le(outBuf, 20, ObjectClassId);
            return 24;
        }
        public static WalkerHandGraspCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WalkerHandGraspCmd r = new WalkerHandGraspCmd();
            r.HandSideCode = DomainSpec.ReadI32Le(data, 4);
            r.CandidateScorePermille = DomainSpec.ReadI32Le(data, 8);
            r.GraspWidthUm = DomainSpec.ReadI32Le(data, 12);
            r.GraspForceMn = DomainSpec.ReadI32Le(data, 16);
            r.ObjectClassId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WalkerHumanoidTelemetry {
        public const int Magic = 1464999684;
        public int GaitModeCode;
        public int BattSocPct;
        public int JointQMrad;
        public int ServoTempMc;
        public int GraspContactBit;
        public static WalkerHumanoidTelemetry Sample() {
            WalkerHumanoidTelemetry r = new WalkerHumanoidTelemetry();
            r.GaitModeCode = 1;
            r.BattSocPct = 84;
            r.JointQMrad = 479;
            r.ServoTempMc = 39500;
            r.GraspContactBit = 1;
            return r;
        }
        public bool Validate() {
            if (GaitModeCode < 0 || GaitModeCode > 5) return false;
            if (BattSocPct < 0 || BattSocPct > 100) return false;
            if (JointQMrad < -3142 || JointQMrad > 3142) return false;
            if (ServoTempMc < 0 || ServoTempMc > 90000) return false;
            if (GraspContactBit < 0 || GraspContactBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GaitModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, BattSocPct);
            DomainSpec.WriteI32Le(outBuf, 12, JointQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, ServoTempMc);
            DomainSpec.WriteI32Le(outBuf, 20, GraspContactBit);
            return 24;
        }
        public static WalkerHumanoidTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WalkerHumanoidTelemetry r = new WalkerHumanoidTelemetry();
            r.GaitModeCode = DomainSpec.ReadI32Le(data, 4);
            r.BattSocPct = DomainSpec.ReadI32Le(data, 8);
            r.JointQMrad = DomainSpec.ReadI32Le(data, 12);
            r.ServoTempMc = DomainSpec.ReadI32Le(data, 16);
            r.GraspContactBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WalkerGaitLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WalkerGaitLifecycleClient(RobotClient client) { Client = client; }
        public uint SwitchWalkerGaitMode(WalkerGaitModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WalkerLimbMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WalkerLimbMotionClient(RobotClient client) { Client = client; }
        public uint PublishLimbJointTarget(WalkerLimbJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WalkerHandGraspClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WalkerHandGraspClient(RobotClient client) { Client = client; }
        public uint ExecuteGraspCandidate(WalkerHandGraspCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WalkerHumanoidTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WalkerHumanoidTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeWalkerTelemetry(WalkerHumanoidTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 27;
        public const int Nv = 26;
        public const int Nu = 20;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",grab_demo_msgs,walker_msgs,tk_sdk,";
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
