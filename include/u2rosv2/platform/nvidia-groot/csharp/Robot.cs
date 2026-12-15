using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[3];
        public float Eef9d;
        public float GripperPosition;
        public float JointPosition;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Eef9d = 0.125f;
            rec.GripperPosition = 0.75f;
            rec.JointPosition = -0.25f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 1, out bits, out rec.positions[0])) return null;
            rec.Eef9d = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.GripperPosition = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 1, out bits, out rec.positions[2])) return null;
            rec.JointPosition = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Eef9d);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 36 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.GripperPosition);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 44 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.JointPosition);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 3366076661u;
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
        public const uint PROFILE_GROOT_1_0_0 = 3366076661u;
        public const uint WIRE_TYPE_DROID_OBSERVATION_STATE = 1u;
        public const int CONST_GR00T_EMBODIMENTTAG_GR1 = 1;
        public const int CONST_GR00T_EMBODIMENTTAG_OXE_DROID = 2;
        public const int CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT = 31;
        public const int CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON = 16;
        public const int CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST = 4;
        public const int CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES = 68;
        public const int CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE = 1;
        public const int CONST_GR00T_ACTIONCHUNK_MAX_DOF = 32;
        public const int CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID = 24;
        public const int CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 = 28;
        public const int CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS = 16;
        public const int CONST_GR00T_POLICYMETADATA_INFERENCE_HZ = 50;
        public const int CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_groot/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_groot/publish,/nvidia_groot/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_command_result")]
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
        public const int DomainDof = 16;
        public const int DomainControlHz = 100;
        public const int GROOT_POLICY_IDLE = 0;
        public const int GROOT_POLICY_WARMUP = 1;
        public const int GROOT_POLICY_INFER = 2;
        public const int GROOT_EMBODIMENT_GR1 = 1;
        public const int GROOT_EMBODIMENT_FRANKA = 2;
        public const int GROOT_DIFFUSION_STEPS_4 = 4;
        public const int GROOT_CHUNK_READY = 1;
        public const int GROOT_SAFETY_CLAMP_ON = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class GrootPolicyConfigCmd {
        public const int Magic = 1464997121;
        public int PolicyModeCode;
        public int EmbodimentId;
        public int DenoisingSteps;
        public int ActionHorizon;
        public int SafetyClampBit;
        public static GrootPolicyConfigCmd Sample() {
            GrootPolicyConfigCmd r = new GrootPolicyConfigCmd();
            r.PolicyModeCode = 2;
            r.EmbodimentId = 1;
            r.DenoisingSteps = 4;
            r.ActionHorizon = 16;
            r.SafetyClampBit = 1;
            return r;
        }
        public bool Validate() {
            if (PolicyModeCode < 0 || PolicyModeCode > 3) return false;
            if (EmbodimentId < 1 || EmbodimentId > 16) return false;
            if (DenoisingSteps < 1 || DenoisingSteps > 16) return false;
            if (ActionHorizon < 1 || ActionHorizon > 32) return false;
            if (SafetyClampBit < 0 || SafetyClampBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PolicyModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, EmbodimentId);
            DomainSpec.WriteI32Le(outBuf, 12, DenoisingSteps);
            DomainSpec.WriteI32Le(outBuf, 16, ActionHorizon);
            DomainSpec.WriteI32Le(outBuf, 20, SafetyClampBit);
            return 24;
        }
        public static GrootPolicyConfigCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            GrootPolicyConfigCmd r = new GrootPolicyConfigCmd();
            r.PolicyModeCode = DomainSpec.ReadI32Le(data, 4);
            r.EmbodimentId = DomainSpec.ReadI32Le(data, 8);
            r.DenoisingSteps = DomainSpec.ReadI32Le(data, 12);
            r.ActionHorizon = DomainSpec.ReadI32Le(data, 16);
            r.SafetyClampBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class GrootActionChunkCmd {
        public const int Magic = 1464997122;
        public int HorizonStepIdx;
        public int DofChannelIdx;
        public int DeltaQMrad;
        public int EefVelMmS;
        public int ConfidencePermille;
        public static GrootActionChunkCmd Sample() {
            GrootActionChunkCmd r = new GrootActionChunkCmd();
            r.HorizonStepIdx = 0;
            r.DofChannelIdx = 2;
            r.DeltaQMrad = 85;
            r.EefVelMmS = 220;
            r.ConfidencePermille = 940;
            return r;
        }
        public bool Validate() {
            if (HorizonStepIdx < 0 || HorizonStepIdx > 15) return false;
            if (DofChannelIdx < 0 || DofChannelIdx > 15) return false;
            if (DeltaQMrad < -500 || DeltaQMrad > 500) return false;
            if (EefVelMmS < -800 || EefVelMmS > 800) return false;
            if (ConfidencePermille < 100 || ConfidencePermille > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HorizonStepIdx);
            DomainSpec.WriteI32Le(outBuf, 8, DofChannelIdx);
            DomainSpec.WriteI32Le(outBuf, 12, DeltaQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, EefVelMmS);
            DomainSpec.WriteI32Le(outBuf, 20, ConfidencePermille);
            return 24;
        }
        public static GrootActionChunkCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            GrootActionChunkCmd r = new GrootActionChunkCmd();
            r.HorizonStepIdx = DomainSpec.ReadI32Le(data, 4);
            r.DofChannelIdx = DomainSpec.ReadI32Le(data, 8);
            r.DeltaQMrad = DomainSpec.ReadI32Le(data, 12);
            r.EefVelMmS = DomainSpec.ReadI32Le(data, 16);
            r.ConfidencePermille = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class GrootObservationTokenCmd {
        public const int Magic = 1464997123;
        public int CameraRigMask;
        public int ImgWidthPx;
        public int ImgHeightPx;
        public int ProprioDim;
        public int PromptHashId;
        public static GrootObservationTokenCmd Sample() {
            GrootObservationTokenCmd r = new GrootObservationTokenCmd();
            r.CameraRigMask = 3;
            r.ImgWidthPx = 224;
            r.ImgHeightPx = 224;
            r.ProprioDim = 17;
            r.PromptHashId = 4201;
            return r;
        }
        public bool Validate() {
            if (CameraRigMask < 1 || CameraRigMask > 15) return false;
            if (ImgWidthPx < 64 || ImgWidthPx > 1280) return false;
            if (ImgHeightPx < 64 || ImgHeightPx > 720) return false;
            if (ProprioDim < 7 || ProprioDim > 64) return false;
            if (PromptHashId < 1 || PromptHashId > 999999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CameraRigMask);
            DomainSpec.WriteI32Le(outBuf, 8, ImgWidthPx);
            DomainSpec.WriteI32Le(outBuf, 12, ImgHeightPx);
            DomainSpec.WriteI32Le(outBuf, 16, ProprioDim);
            DomainSpec.WriteI32Le(outBuf, 20, PromptHashId);
            return 24;
        }
        public static GrootObservationTokenCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            GrootObservationTokenCmd r = new GrootObservationTokenCmd();
            r.CameraRigMask = DomainSpec.ReadI32Le(data, 4);
            r.ImgWidthPx = DomainSpec.ReadI32Le(data, 8);
            r.ImgHeightPx = DomainSpec.ReadI32Le(data, 12);
            r.ProprioDim = DomainSpec.ReadI32Le(data, 16);
            r.PromptHashId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class GrootInferenceTelemetry {
        public const int Magic = 1464997124;
        public int PolicyStateCode;
        public int InferLatencyUs;
        public int ActiveHorizonLen;
        public int ProprioQMrad;
        public int ClampTriggeredBit;
        public static GrootInferenceTelemetry Sample() {
            GrootInferenceTelemetry r = new GrootInferenceTelemetry();
            r.PolicyStateCode = 2;
            r.InferLatencyUs = 14500;
            r.ActiveHorizonLen = 16;
            r.ProprioQMrad = 410;
            r.ClampTriggeredBit = 0;
            return r;
        }
        public bool Validate() {
            if (PolicyStateCode < 0 || PolicyStateCode > 3) return false;
            if (InferLatencyUs < 100 || InferLatencyUs > 100000) return false;
            if (ActiveHorizonLen < 1 || ActiveHorizonLen > 32) return false;
            if (ProprioQMrad < -3142 || ProprioQMrad > 3142) return false;
            if (ClampTriggeredBit < 0 || ClampTriggeredBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PolicyStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, InferLatencyUs);
            DomainSpec.WriteI32Le(outBuf, 12, ActiveHorizonLen);
            DomainSpec.WriteI32Le(outBuf, 16, ProprioQMrad);
            DomainSpec.WriteI32Le(outBuf, 20, ClampTriggeredBit);
            return 24;
        }
        public static GrootInferenceTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            GrootInferenceTelemetry r = new GrootInferenceTelemetry();
            r.PolicyStateCode = DomainSpec.ReadI32Le(data, 4);
            r.InferLatencyUs = DomainSpec.ReadI32Le(data, 8);
            r.ActiveHorizonLen = DomainSpec.ReadI32Le(data, 12);
            r.ProprioQMrad = DomainSpec.ReadI32Le(data, 16);
            r.ClampTriggeredBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class GrootPolicyLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public GrootPolicyLifecycleClient(RobotClient client) { Client = client; }
        public uint LoadAndWarmupPolicy(GrootPolicyConfigCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class GrootActionChunkClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public GrootActionChunkClient(RobotClient client) { Client = client; }
        public uint ValidateAndDispatchActionChunk(GrootActionChunkCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class GrootObservationTokenClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public GrootObservationTokenClient(RobotClient client) { Client = client; }
        public uint EncodeMultiModalObservation(GrootObservationTokenCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class GrootInferenceTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public GrootInferenceTelemetryClient(RobotClient client) { Client = client; }
        public uint MonitorPolicyLatency(GrootInferenceTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 36;
        public const int Nv = 35;
        public const int Nu = 29;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",gr00t.model.policy,gr00t.eval.service,DROID,";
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
