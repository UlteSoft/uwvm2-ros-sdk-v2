using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public byte Soc;
        public int Current;
        public ushort Cycle;
        public ushort CellVol;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Soc = (byte)(85);
            rec.Current = (int)(-1250);
            rec.Cycle = (ushort)(42);
            rec.CellVol = (ushort)(3980);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 3, 0, out bits, out rec.positions[0])) return null;
            rec.Soc = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 4, 0, out bits, out rec.positions[1])) return null;
            rec.Current = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 5, 0, out bits, out rec.positions[2])) return null;
            rec.Cycle = unchecked((ushort)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 8, 1, out bits, out rec.positions[3])) return null;
            rec.CellVol = unchecked((ushort)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 7 : positions[0];
            dst[at0] = unchecked((byte)this.Soc);
            int at1 = wire == null ? 8 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Current);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            int at2 = wire == null ? 12 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Cycle);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 2); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 2);
            int at3 = wire == null ? 20 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.CellVol);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 2); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at3, 2);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.unitree.v1";
        public const uint DefaultVersion = 131072u;
        public const uint DefaultProfileId = 3146355910u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 3;
        public const int OfficialRecordCount = 43;
        public const int OfficialConstantCount = 12;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_UNITREE_ROS2_2_0_0 = 3146355910u;
        public const uint WIRE_TYPE_UNITREE_GO_BMSSTATE = 1u;
        public const uint WIRE_TYPE_UNITREE_GO_IMUSTATE = 2u;
        public const uint WIRE_TYPE_UNITREE_GO_AUXFLOAT32 = 3u;
        public const int CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES = 1054;
        public const int CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES = 44;
        public const int CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT = 20;
        public const int CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES = 1987;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP = 1001;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND = 1002;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP = 1004;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN = 1005;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE = 1008;
        public const int CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT = 1009;
        public const int CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT = 20;
        public const int CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT = 8;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/unitree/read,/unitree/call,/unitree/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/unitree/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/unitree/call,/unitree/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_unitree_command_result")]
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
        public const int DomainDof = 20;
        public const int DomainControlHz = 1000;
        public const int UNITREE_SPORT_DAMP = 1001;
        public const int UNITREE_SPORT_BALANCE_STAND = 1002;
        public const int UNITREE_SPORT_STAND_UP = 1004;
        public const int UNITREE_SPORT_SIT = 1009;
        public const int UNITREE_SPORT_SPEED_LEVEL = 1015;
        public const int UNITREE_MOTOR_POS_STOP = 21460000;
        public const int UNITREE_VUI_GREEN = 2;
        public const int UNITREE_BMS_ACTIVE = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class UnitreeSportModeCmd {
        public const int Magic = 1465000193;
        public int SportApiId;
        public int SpeedLevel;
        public int VxMmS;
        public int VyMmS;
        public int VyawMradS;
        public static UnitreeSportModeCmd Sample() {
            UnitreeSportModeCmd r = new UnitreeSportModeCmd();
            r.SportApiId = 1004;
            r.SpeedLevel = 1;
            r.VxMmS = 800;
            r.VyMmS = 0;
            r.VyawMradS = 500;
            return r;
        }
        public bool Validate() {
            if (SportApiId < 1001 || SportApiId > 1050) return false;
            if (SpeedLevel < -1 || SpeedLevel > 1) return false;
            if (VxMmS < -2500 || VxMmS > 3500) return false;
            if (VyMmS < -1500 || VyMmS > 1500) return false;
            if (VyawMradS < -4000 || VyawMradS > 4000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SportApiId);
            DomainSpec.WriteI32Le(outBuf, 8, SpeedLevel);
            DomainSpec.WriteI32Le(outBuf, 12, VxMmS);
            DomainSpec.WriteI32Le(outBuf, 16, VyMmS);
            DomainSpec.WriteI32Le(outBuf, 20, VyawMradS);
            return 24;
        }
        public static UnitreeSportModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UnitreeSportModeCmd r = new UnitreeSportModeCmd();
            r.SportApiId = DomainSpec.ReadI32Le(data, 4);
            r.SpeedLevel = DomainSpec.ReadI32Le(data, 8);
            r.VxMmS = DomainSpec.ReadI32Le(data, 12);
            r.VyMmS = DomainSpec.ReadI32Le(data, 16);
            r.VyawMradS = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UnitreeLowMotorCmd {
        public const int Magic = 1465000194;
        public int MotorIndex;
        public int QMrad;
        public int DqMradS;
        public int TauMnm;
        public int KpMilli;
        public static UnitreeLowMotorCmd Sample() {
            UnitreeLowMotorCmd r = new UnitreeLowMotorCmd();
            r.MotorIndex = 0;
            r.QMrad = 125;
            r.DqMradS = 600;
            r.TauMnm = 3200;
            r.KpMilli = 20000;
            return r;
        }
        public bool Validate() {
            if (MotorIndex < 0 || MotorIndex > 19) return false;
            if (QMrad < -3142 || QMrad > 3142) return false;
            if (DqMradS < -12000 || DqMradS > 12000) return false;
            if (TauMnm < -45000 || TauMnm > 45000) return false;
            if (KpMilli < 0 || KpMilli > 200000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotorIndex);
            DomainSpec.WriteI32Le(outBuf, 8, QMrad);
            DomainSpec.WriteI32Le(outBuf, 12, DqMradS);
            DomainSpec.WriteI32Le(outBuf, 16, TauMnm);
            DomainSpec.WriteI32Le(outBuf, 20, KpMilli);
            return 24;
        }
        public static UnitreeLowMotorCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UnitreeLowMotorCmd r = new UnitreeLowMotorCmd();
            r.MotorIndex = DomainSpec.ReadI32Le(data, 4);
            r.QMrad = DomainSpec.ReadI32Le(data, 8);
            r.DqMradS = DomainSpec.ReadI32Le(data, 12);
            r.TauMnm = DomainSpec.ReadI32Le(data, 16);
            r.KpMilli = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UnitreeVuiAvoidCmd {
        public const int Magic = 1465000195;
        public int VuiVolumeLvl;
        public int LedBrightness;
        public int LedColorCode;
        public int AvoidEnableBit;
        public int RadarFreqHz;
        public static UnitreeVuiAvoidCmd Sample() {
            UnitreeVuiAvoidCmd r = new UnitreeVuiAvoidCmd();
            r.VuiVolumeLvl = 6;
            r.LedBrightness = 8;
            r.LedColorCode = 2;
            r.AvoidEnableBit = 1;
            r.RadarFreqHz = 15;
            return r;
        }
        public bool Validate() {
            if (VuiVolumeLvl < 0 || VuiVolumeLvl > 10) return false;
            if (LedBrightness < 0 || LedBrightness > 10) return false;
            if (LedColorCode < 0 || LedColorCode > 6) return false;
            if (AvoidEnableBit < 0 || AvoidEnableBit > 1) return false;
            if (RadarFreqHz < 5 || RadarFreqHz > 30) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, VuiVolumeLvl);
            DomainSpec.WriteI32Le(outBuf, 8, LedBrightness);
            DomainSpec.WriteI32Le(outBuf, 12, LedColorCode);
            DomainSpec.WriteI32Le(outBuf, 16, AvoidEnableBit);
            DomainSpec.WriteI32Le(outBuf, 20, RadarFreqHz);
            return 24;
        }
        public static UnitreeVuiAvoidCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UnitreeVuiAvoidCmd r = new UnitreeVuiAvoidCmd();
            r.VuiVolumeLvl = DomainSpec.ReadI32Le(data, 4);
            r.LedBrightness = DomainSpec.ReadI32Le(data, 8);
            r.LedColorCode = DomainSpec.ReadI32Le(data, 12);
            r.AvoidEnableBit = DomainSpec.ReadI32Le(data, 16);
            r.RadarFreqHz = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UnitreeBmsSportTelemetry {
        public const int Magic = 1465000196;
        public int BmsSocPct;
        public int BmsCurrentMa;
        public int BmsCycleCnt;
        public int CellTempC;
        public int TickMs;
        public static UnitreeBmsSportTelemetry Sample() {
            UnitreeBmsSportTelemetry r = new UnitreeBmsSportTelemetry();
            r.BmsSocPct = 92;
            r.BmsCurrentMa = -4200;
            r.BmsCycleCnt = 38;
            r.CellTempC = 29;
            r.TickMs = 41347;
            return r;
        }
        public bool Validate() {
            if (BmsSocPct < 0 || BmsSocPct > 100) return false;
            if (BmsCurrentMa < -60000 || BmsCurrentMa > 60000) return false;
            if (BmsCycleCnt < 0 || BmsCycleCnt > 5000) return false;
            if (CellTempC < -20 || CellTempC > 80) return false;
            if (TickMs < 0 || TickMs > 10000000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, BmsSocPct);
            DomainSpec.WriteI32Le(outBuf, 8, BmsCurrentMa);
            DomainSpec.WriteI32Le(outBuf, 12, BmsCycleCnt);
            DomainSpec.WriteI32Le(outBuf, 16, CellTempC);
            DomainSpec.WriteI32Le(outBuf, 20, TickMs);
            return 24;
        }
        public static UnitreeBmsSportTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UnitreeBmsSportTelemetry r = new UnitreeBmsSportTelemetry();
            r.BmsSocPct = DomainSpec.ReadI32Le(data, 4);
            r.BmsCurrentMa = DomainSpec.ReadI32Le(data, 8);
            r.BmsCycleCnt = DomainSpec.ReadI32Le(data, 12);
            r.CellTempC = DomainSpec.ReadI32Le(data, 16);
            r.TickMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UnitreeSportClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UnitreeSportClient(RobotClient client) { Client = client; }
        public uint CallSportApiCommand(UnitreeSportModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UnitreeLowLevelMotorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UnitreeLowLevelMotorClient(RobotClient client) { Client = client; }
        public uint PublishLowCmdMotor(UnitreeLowMotorCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UnitreeVuiObstacleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UnitreeVuiObstacleClient(RobotClient client) { Client = client; }
        public uint ConfigureVuiAndAvoidance(UnitreeVuiAvoidCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UnitreeBmsTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UnitreeBmsTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeBmsAndSportState(UnitreeBmsSportTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 19;
        public const int Nv = 18;
        public const int Nu = 12;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",unitree_api,unitree_go,unitree_hg,";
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
