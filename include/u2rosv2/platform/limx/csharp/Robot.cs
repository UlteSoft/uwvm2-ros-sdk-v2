using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public double EstimateHeight;
        public uint HeaderSeq;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.EstimateHeight = 0.625;
            rec.HeaderSeq = 524u;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 4, 0, out bits, out rec.positions[0])) return null;
            rec.EstimateHeight = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[1])) return null;
            rec.HeaderSeq = unchecked((uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 21 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.EstimateHeight);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            int at1 = wire == null ? 0 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.HeaderSeq);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.limx.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 1313700722u;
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
        public const uint PROFILE_LIMXSDK_ROS2_1_0_0 = 3293243281u;
        public const uint PROFILE_LIMXSDK_1_0_0 = 1313700722u;
        public const uint WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT = 1u;
        public const int CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO = 0;
        public const int CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND = 1;
        public const int CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK = 2;
        public const int CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING = 3;
        public const int CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK = 0;
        public const int CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN = 1;
        public const int CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR = 2;
        public const int CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF = 6;
        public const int CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION = 4;
        public const int CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL = 3;
        public const int CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF = 31;
        public const int CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF = 8;
        public const int CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ = 500;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",limxsdk::msg::perception_msgs::HeightEstimateResult,limxsdk::msg::RobotCmd,limxsdk::msg::RobotState,limxsdk::msg::ImuData,limxsdk::msg::SensorJoy,limxsdk::msg::DiagnosticValue,limxsdk::msg::TwistCmd,limxsdk::msg::WheelState,limxsdk::msg::MotorControlParam,limxsdk::msg::SafetyLimit,limxsdk::msg::CalibrationRequest,limxsdk::msg::CalibrationResponse,limxsdk::srv::SetModeRequest,limxsdk::srv::SetModeResponse,limxsdk::srv::CalibrateImuRequest,limxsdk::srv::CalibrateImuResponse,limxsdk::msg::FootContactState,limxsdk::msg::PowerMetrics,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/limx/read,/limx/read,/limx/call,/limx/publish,/limx/publish,/limx/call,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/limx/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/limx/call,/limx/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_limx_command_result")]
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
        public const int DomainDof = 12;
        public const int DomainControlHz = 1000;
        public const int LIMX_MODE_IDLE = 0;
        public const int LIMX_MODE_STAND = 1;
        public const int LIMX_MODE_WALK = 2;
        public const int LIMX_MODE_DAMPING = 3;
        public const int LIMX_MOTOR_KP_ACTIVE = 1;
        public const int LIMX_PERCEPT_FLAT = 0;
        public const int LIMX_PERCEPT_STAIRS = 1;
        public const int LIMX_IMU_CALIB_OK = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class LimxLocomotionModeCmd {
        public const int Magic = 1464996609;
        public int LocoModeCode;
        public int PerceptModeCode;
        public int MotorEnableBit;
        public int StandHeightMm;
        public int WatchdogMs;
        public static LimxLocomotionModeCmd Sample() {
            LimxLocomotionModeCmd r = new LimxLocomotionModeCmd();
            r.LocoModeCode = 2;
            r.PerceptModeCode = 1;
            r.MotorEnableBit = 1;
            r.StandHeightMm = 620;
            r.WatchdogMs = 50;
            return r;
        }
        public bool Validate() {
            if (LocoModeCode < 0 || LocoModeCode > 5) return false;
            if (PerceptModeCode < 0 || PerceptModeCode > 3) return false;
            if (MotorEnableBit < 0 || MotorEnableBit > 1) return false;
            if (StandHeightMm < 350 || StandHeightMm > 850) return false;
            if (WatchdogMs < 5 || WatchdogMs > 2000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LocoModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, PerceptModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, MotorEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, StandHeightMm);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static LimxLocomotionModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            LimxLocomotionModeCmd r = new LimxLocomotionModeCmd();
            r.LocoModeCode = DomainSpec.ReadI32Le(data, 4);
            r.PerceptModeCode = DomainSpec.ReadI32Le(data, 8);
            r.MotorEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.StandHeightMm = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class LimxPointFootMotorCmd {
        public const int Magic = 1464996610;
        public int LegSlotIdx;
        public int MotorIdx;
        public int QDesMrad;
        public int DqDesMradS;
        public int TauFfMnm;
        public static LimxPointFootMotorCmd Sample() {
            LimxPointFootMotorCmd r = new LimxPointFootMotorCmd();
            r.LegSlotIdx = 0;
            r.MotorIdx = 2;
            r.QDesMrad = -450;
            r.DqDesMradS = 800;
            r.TauFfMnm = 9500;
            return r;
        }
        public bool Validate() {
            if (LegSlotIdx < 0 || LegSlotIdx > 1) return false;
            if (MotorIdx < 0 || MotorIdx > 11) return false;
            if (QDesMrad < -3142 || QDesMrad > 3142) return false;
            if (DqDesMradS < -12000 || DqDesMradS > 12000) return false;
            if (TauFfMnm < -80000 || TauFfMnm > 80000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LegSlotIdx);
            DomainSpec.WriteI32Le(outBuf, 8, MotorIdx);
            DomainSpec.WriteI32Le(outBuf, 12, QDesMrad);
            DomainSpec.WriteI32Le(outBuf, 16, DqDesMradS);
            DomainSpec.WriteI32Le(outBuf, 20, TauFfMnm);
            return 24;
        }
        public static LimxPointFootMotorCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            LimxPointFootMotorCmd r = new LimxPointFootMotorCmd();
            r.LegSlotIdx = DomainSpec.ReadI32Le(data, 4);
            r.MotorIdx = DomainSpec.ReadI32Le(data, 8);
            r.QDesMrad = DomainSpec.ReadI32Le(data, 12);
            r.DqDesMradS = DomainSpec.ReadI32Le(data, 16);
            r.TauFfMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class LimxSensorCalibCmd {
        public const int Magic = 1464996611;
        public int CalibActionCode;
        public int HeightGridHz;
        public int ImuRateHz;
        public int FrameWidthCells;
        public int DiagVerboseBit;
        public static LimxSensorCalibCmd Sample() {
            LimxSensorCalibCmd r = new LimxSensorCalibCmd();
            r.CalibActionCode = 1;
            r.HeightGridHz = 30;
            r.ImuRateHz = 500;
            r.FrameWidthCells = 64;
            r.DiagVerboseBit = 1;
            return r;
        }
        public bool Validate() {
            if (CalibActionCode < 0 || CalibActionCode > 3) return false;
            if (HeightGridHz < 5 || HeightGridHz > 100) return false;
            if (ImuRateHz < 100 || ImuRateHz > 1000) return false;
            if (FrameWidthCells < 8 || FrameWidthCells > 256) return false;
            if (DiagVerboseBit < 0 || DiagVerboseBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CalibActionCode);
            DomainSpec.WriteI32Le(outBuf, 8, HeightGridHz);
            DomainSpec.WriteI32Le(outBuf, 12, ImuRateHz);
            DomainSpec.WriteI32Le(outBuf, 16, FrameWidthCells);
            DomainSpec.WriteI32Le(outBuf, 20, DiagVerboseBit);
            return 24;
        }
        public static LimxSensorCalibCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            LimxSensorCalibCmd r = new LimxSensorCalibCmd();
            r.CalibActionCode = DomainSpec.ReadI32Le(data, 4);
            r.HeightGridHz = DomainSpec.ReadI32Le(data, 8);
            r.ImuRateHz = DomainSpec.ReadI32Le(data, 12);
            r.FrameWidthCells = DomainSpec.ReadI32Le(data, 16);
            r.DiagVerboseBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class LimxDiagnosticTelemetry {
        public const int Magic = 1464996612;
        public int LocoModeCode;
        public int EstHeightMm;
        public int ImuPitchMrad;
        public int BattVoltageMv;
        public int DiagFaultMask;
        public static LimxDiagnosticTelemetry Sample() {
            LimxDiagnosticTelemetry r = new LimxDiagnosticTelemetry();
            r.LocoModeCode = 2;
            r.EstHeightMm = 615;
            r.ImuPitchMrad = 10;
            r.BattVoltageMv = 50400;
            r.DiagFaultMask = 0;
            return r;
        }
        public bool Validate() {
            if (LocoModeCode < 0 || LocoModeCode > 5) return false;
            if (EstHeightMm < 0 || EstHeightMm > 1200) return false;
            if (ImuPitchMrad < -1570 || ImuPitchMrad > 1570) return false;
            if (BattVoltageMv < 36000 || BattVoltageMv > 58800) return false;
            if (DiagFaultMask < 0 || DiagFaultMask > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LocoModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, EstHeightMm);
            DomainSpec.WriteI32Le(outBuf, 12, ImuPitchMrad);
            DomainSpec.WriteI32Le(outBuf, 16, BattVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 20, DiagFaultMask);
            return 24;
        }
        public static LimxDiagnosticTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            LimxDiagnosticTelemetry r = new LimxDiagnosticTelemetry();
            r.LocoModeCode = DomainSpec.ReadI32Le(data, 4);
            r.EstHeightMm = DomainSpec.ReadI32Le(data, 8);
            r.ImuPitchMrad = DomainSpec.ReadI32Le(data, 12);
            r.BattVoltageMv = DomainSpec.ReadI32Le(data, 16);
            r.DiagFaultMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class LimxStandLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public LimxStandLifecycleClient(RobotClient client) { Client = client; }
        public uint SwitchLocomotionMode(LimxLocomotionModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class LimxLowLevelMotorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public LimxLowLevelMotorClient(RobotClient client) { Client = client; }
        public uint PublishRobotCmd(LimxPointFootMotorCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class LimxImuCalibrationClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public LimxImuCalibrationClient(RobotClient client) { Client = client; }
        public uint TriggerPerceptionAndCalib(LimxSensorCalibCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class LimxDiagnosticTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public LimxDiagnosticTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeHeightAndDiag(LimxDiagnosticTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 13;
        public const int Nv = 12;
        public const int Nu = 6;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",limxsdk,limxsdk::msg::perception_msgs,";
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
