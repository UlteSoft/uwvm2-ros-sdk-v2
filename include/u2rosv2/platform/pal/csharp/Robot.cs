using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public sbyte ChargeState;
        public float BatteryPercentage;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.ChargeState = (sbyte)(3);
            rec.BatteryPercentage = 67.5f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.ChargeState = unchecked((sbyte)(byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.BatteryPercentage = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            dst[at0] = unchecked((byte)this.ChargeState);
            int at1 = wire == null ? 1 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.BatteryPercentage);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.pal.v1";
        public const uint DefaultVersion = 3840u;
        public const uint DefaultProfileId = 3372065317u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 18;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_PAL_MSGS_0_15_0 = 3372065317u;
        public const uint PROFILE_PAL_MSGS_ROS2_2_0_0 = 3179888030u;
        public const uint WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE = 1u;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL = 5;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH = 4;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM = 3;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW = 2;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW = 1;
        public const int CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED = 1;
        public const int CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND = -1;
        public const int CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE = 100;
        public const int CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN = 0;
        public const int CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT = -2;
        public const int CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION = -3;
        public const int CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE = 10;
        public const int CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF = 7;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",pal_device_msgs/BatteryState,pal_device_msgs/msg/BatteryState,pal_device_msgs/msg/LedBlinkParams,pal_device_msgs/msg/LedDataArrayParams,pal_device_msgs/srv/TimedColourEffect_Request,pal_device_msgs/srv/TimedColourEffect_Response,play_motion_msgs/action/PlayMotion_Goal,play_motion_msgs/action/PlayMotion_Result,play_motion_msgs/action/PlayMotion_Feedback,pal_interaction_msgs/msg/TtsMark,pal_interaction_msgs/action/Tts_Goal,pal_interaction_msgs/action/Tts_Result,pal_control_msgs/msg/ActuatorCurrentLimit,pal_device_msgs/msg/BumperState,pal_device_msgs/msg/ShutdownAndWakeUpParams,pal_control_msgs/msg/MotionCurrentLimit,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/pal/read,/pal/read,/pal/call,/pal/publish,/pal/call,/pal/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/pal/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/pal/call,/pal/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_pal_command_result")]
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
        public const int DomainDof = 14;
        public const int DomainControlHz = 200;
        public const int PAL_CHARGE_FULL = 5;
        public const int PAL_CHARGE_HIGH = 4;
        public const int PAL_CHARGE_MEDIUM = 3;
        public const int PAL_CHARGE_LOW = 2;
        public const int PAL_MOTION_STOPPED = 0;
        public const int PAL_MOTION_ACTIVE = 2;
        public const int PAL_GRIPPER_OPEN = 1;
        public const int PAL_TTS_EN = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class PalPlayMotionModeCmd {
        public const int Magic = 1464997889;
        public int MotionPresetCode;
        public int SkipPlanningBit;
        public int ControllerSlotIdx;
        public int ActivateCtrlBit;
        public int WatchdogMs;
        public static PalPlayMotionModeCmd Sample() {
            PalPlayMotionModeCmd r = new PalPlayMotionModeCmd();
            r.MotionPresetCode = 2;
            r.SkipPlanningBit = 0;
            r.ControllerSlotIdx = 1;
            r.ActivateCtrlBit = 1;
            r.WatchdogMs = 250;
            return r;
        }
        public bool Validate() {
            if (MotionPresetCode < 0 || MotionPresetCode > 12) return false;
            if (SkipPlanningBit < 0 || SkipPlanningBit > 1) return false;
            if (ControllerSlotIdx < 0 || ControllerSlotIdx > 7) return false;
            if (ActivateCtrlBit < 0 || ActivateCtrlBit > 1) return false;
            if (WatchdogMs < 20 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotionPresetCode);
            DomainSpec.WriteI32Le(outBuf, 8, SkipPlanningBit);
            DomainSpec.WriteI32Le(outBuf, 12, ControllerSlotIdx);
            DomainSpec.WriteI32Le(outBuf, 16, ActivateCtrlBit);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static PalPlayMotionModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            PalPlayMotionModeCmd r = new PalPlayMotionModeCmd();
            r.MotionPresetCode = DomainSpec.ReadI32Le(data, 4);
            r.SkipPlanningBit = DomainSpec.ReadI32Le(data, 8);
            r.ControllerSlotIdx = DomainSpec.ReadI32Le(data, 12);
            r.ActivateCtrlBit = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class PalWholeBodyJointCmd {
        public const int Magic = 1464997890;
        public int GroupIdx;
        public int JointIdx;
        public int TorsoLiftMm;
        public int ArmQMrad;
        public int BaseVxMmS;
        public static PalWholeBodyJointCmd Sample() {
            PalWholeBodyJointCmd r = new PalWholeBodyJointCmd();
            r.GroupIdx = 1;
            r.JointIdx = 3;
            r.TorsoLiftMm = 200;
            r.ArmQMrad = 650;
            r.BaseVxMmS = 300;
            return r;
        }
        public bool Validate() {
            if (GroupIdx < 0 || GroupIdx > 3) return false;
            if (JointIdx < 0 || JointIdx > 13) return false;
            if (TorsoLiftMm < 0 || TorsoLiftMm > 350) return false;
            if (ArmQMrad < -2749 || ArmQMrad > 2749) return false;
            if (BaseVxMmS < -1000 || BaseVxMmS > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GroupIdx);
            DomainSpec.WriteI32Le(outBuf, 8, JointIdx);
            DomainSpec.WriteI32Le(outBuf, 12, TorsoLiftMm);
            DomainSpec.WriteI32Le(outBuf, 16, ArmQMrad);
            DomainSpec.WriteI32Le(outBuf, 20, BaseVxMmS);
            return 24;
        }
        public static PalWholeBodyJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            PalWholeBodyJointCmd r = new PalWholeBodyJointCmd();
            r.GroupIdx = DomainSpec.ReadI32Le(data, 4);
            r.JointIdx = DomainSpec.ReadI32Le(data, 8);
            r.TorsoLiftMm = DomainSpec.ReadI32Le(data, 12);
            r.ArmQMrad = DomainSpec.ReadI32Le(data, 16);
            r.BaseVxMmS = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class PalGripperSpeechCmd {
        public const int Magic = 1464997891;
        public int GripperOpCode;
        public int FingerGapUm;
        public int EffortMn;
        public int TtsPhraseId;
        public int HeadTiltMrad;
        public static PalGripperSpeechCmd Sample() {
            PalGripperSpeechCmd r = new PalGripperSpeechCmd();
            r.GripperOpCode = 1;
            r.FingerGapUm = 45000;
            r.EffortMn = 18000;
            r.TtsPhraseId = 12;
            r.HeadTiltMrad = -200;
            return r;
        }
        public bool Validate() {
            if (GripperOpCode < 0 || GripperOpCode > 2) return false;
            if (FingerGapUm < 0 || FingerGapUm > 90000) return false;
            if (EffortMn < 500 || EffortMn > 45000) return false;
            if (TtsPhraseId < 0 || TtsPhraseId > 1024) return false;
            if (HeadTiltMrad < -980 || HeadTiltMrad > 790) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, FingerGapUm);
            DomainSpec.WriteI32Le(outBuf, 12, EffortMn);
            DomainSpec.WriteI32Le(outBuf, 16, TtsPhraseId);
            DomainSpec.WriteI32Le(outBuf, 20, HeadTiltMrad);
            return 24;
        }
        public static PalGripperSpeechCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            PalGripperSpeechCmd r = new PalGripperSpeechCmd();
            r.GripperOpCode = DomainSpec.ReadI32Le(data, 4);
            r.FingerGapUm = DomainSpec.ReadI32Le(data, 8);
            r.EffortMn = DomainSpec.ReadI32Le(data, 12);
            r.TtsPhraseId = DomainSpec.ReadI32Le(data, 16);
            r.HeadTiltMrad = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class PalControllerTelemetry {
        public const int Magic = 1464997892;
        public int ChargeLevelCode;
        public int BattVoltageMv;
        public int TorsoMeasMm;
        public int ArmMeasMrad;
        public int EstopActiveBit;
        public static PalControllerTelemetry Sample() {
            PalControllerTelemetry r = new PalControllerTelemetry();
            r.ChargeLevelCode = 4;
            r.BattVoltageMv = 25200;
            r.TorsoMeasMm = 199;
            r.ArmMeasMrad = 648;
            r.EstopActiveBit = 0;
            return r;
        }
        public bool Validate() {
            if (ChargeLevelCode < 0 || ChargeLevelCode > 5) return false;
            if (BattVoltageMv < 21000 || BattVoltageMv > 29400) return false;
            if (TorsoMeasMm < 0 || TorsoMeasMm > 350) return false;
            if (ArmMeasMrad < -2749 || ArmMeasMrad > 2749) return false;
            if (EstopActiveBit < 0 || EstopActiveBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ChargeLevelCode);
            DomainSpec.WriteI32Le(outBuf, 8, BattVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 12, TorsoMeasMm);
            DomainSpec.WriteI32Le(outBuf, 16, ArmMeasMrad);
            DomainSpec.WriteI32Le(outBuf, 20, EstopActiveBit);
            return 24;
        }
        public static PalControllerTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            PalControllerTelemetry r = new PalControllerTelemetry();
            r.ChargeLevelCode = DomainSpec.ReadI32Le(data, 4);
            r.BattVoltageMv = DomainSpec.ReadI32Le(data, 8);
            r.TorsoMeasMm = DomainSpec.ReadI32Le(data, 12);
            r.ArmMeasMrad = DomainSpec.ReadI32Le(data, 16);
            r.EstopActiveBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class PalMotionManagerClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public PalMotionManagerClient(RobotClient client) { Client = client; }
        public uint ExecutePlayMotionPreset(PalPlayMotionModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class PalWholeBodyTrajClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public PalWholeBodyTrajClient(RobotClient client) { Client = client; }
        public uint SendTorsoAndArmGoal(PalWholeBodyJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class PalGripperTtsClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public PalGripperTtsClient(RobotClient client) { Client = client; }
        public uint CommandGripperAndTts(PalGripperSpeechCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class PalDiagnosticsClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public PalDiagnosticsClient(RobotClient client) { Client = client; }
        public uint ReadBatteryAndDiagnostics(PalControllerTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 29;
        public const int Nv = 28;
        public const int Nu = 14;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,";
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
