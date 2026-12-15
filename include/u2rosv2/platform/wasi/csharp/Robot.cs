using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public byte FsFiletype;
        public ushort FsFlags;
        public ulong FsRightsBase;
        public ulong FsRightsInheriting;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.FsFiletype = (byte)(4);
            rec.FsFlags = (ushort)(1);
            rec.FsRightsBase = 66UL;
            rec.FsRightsInheriting = 4294967297UL;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.FsFiletype = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[1])) return null;
            rec.FsFlags = unchecked((ushort)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 4, 0, out bits, out rec.positions[2])) return null;
            rec.FsRightsBase = bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 5, 0, out bits, out rec.positions[3])) return null;
            rec.FsRightsInheriting = bits;
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            dst[at0] = unchecked((byte)this.FsFiletype);
            int at1 = wire == null ? 2 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.FsFlags);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 2); }
            int at2 = wire == null ? 8 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.FsRightsBase);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            int at3 = wire == null ? 16 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.FsRightsInheriting);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 8); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.wasi.v1";
        public const uint DefaultVersion = 256u;
        public const uint DefaultProfileId = 127807053u;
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
        public const int NativeMethodCount = 18;
        public const uint PROFILE_WASIP1_0_1_0 = 127807053u;
        public const uint WIRE_TYPE_WASI_FDSTAT_T = 1u;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN = 0;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE = 1;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE = 2;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY = 3;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE = 4;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM = 5;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM = 6;
        public const int CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK = 7;
        public const int CONST_WASI_FDSTAT_T_FDFLAG_APPEND = 1;
        public const int CONST_WASI_FDSTAT_T_FDFLAG_DSYNC = 2;
        public const int CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK = 4;
        public const int CONST_WASI_FDSTAT_T_FDFLAG_RSYNC = 8;
        public const int CONST_WASI_FDSTAT_T_FDFLAG_SYNC = 16;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/wasi/read,/wasi/publish,/wasi/call,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/wasi/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/wasi/publish,/wasi/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_wasi_command_result")]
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
        public const int DomainControlHz = 1000;
        public const int WASI_RIGHT_FD_READ = 2;
        public const int WASI_RIGHT_FD_SEEK = 4;
        public const int WASI_RIGHT_FD_WRITE = 64;
        public const int WASI_RIGHT_PATH_OPEN = 8192;
        public const int WASI_CLOCK_REALTIME = 0;
        public const int WASI_CLOCK_MONOTONIC = 1;
        public const int WASI_EVENT_CLOCK = 0;
        public const int WASI_ERRNO_SUCCESS = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class WasiRightsModeCmd {
        public const int Magic = 1465000705;
        public int FdNum;
        public int FiletypeCode;
        public int FdflagsMask;
        public int RightsBaseMask;
        public int NoinheritEnvBit;
        public static WasiRightsModeCmd Sample() {
            WasiRightsModeCmd r = new WasiRightsModeCmd();
            r.FdNum = 3;
            r.FiletypeCode = 3;
            r.FdflagsMask = 4;
            r.RightsBaseMask = 8198;
            r.NoinheritEnvBit = 1;
            return r;
        }
        public bool Validate() {
            if (FdNum < 0 || FdNum > 1024) return false;
            if (FiletypeCode < 0 || FiletypeCode > 7) return false;
            if (FdflagsMask < 0 || FdflagsMask > 31) return false;
            if (RightsBaseMask < 0 || RightsBaseMask > 65535) return false;
            if (NoinheritEnvBit < 0 || NoinheritEnvBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, FdNum);
            DomainSpec.WriteI32Le(outBuf, 8, FiletypeCode);
            DomainSpec.WriteI32Le(outBuf, 12, FdflagsMask);
            DomainSpec.WriteI32Le(outBuf, 16, RightsBaseMask);
            DomainSpec.WriteI32Le(outBuf, 20, NoinheritEnvBit);
            return 24;
        }
        public static WasiRightsModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WasiRightsModeCmd r = new WasiRightsModeCmd();
            r.FdNum = DomainSpec.ReadI32Le(data, 4);
            r.FiletypeCode = DomainSpec.ReadI32Le(data, 8);
            r.FdflagsMask = DomainSpec.ReadI32Le(data, 12);
            r.RightsBaseMask = DomainSpec.ReadI32Le(data, 16);
            r.NoinheritEnvBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WasiFdReadWriteCmd {
        public const int Magic = 1465000706;
        public int FdNum;
        public int IoOpCode;
        public int IovLenBytes;
        public int SeekWhenceCode;
        public int SeekOffset;
        public static WasiFdReadWriteCmd Sample() {
            WasiFdReadWriteCmd r = new WasiFdReadWriteCmd();
            r.FdNum = 1;
            r.IoOpCode = 1;
            r.IovLenBytes = 4096;
            r.SeekWhenceCode = 0;
            r.SeekOffset = 0;
            return r;
        }
        public bool Validate() {
            if (FdNum < 0 || FdNum > 1024) return false;
            if (IoOpCode < 0 || IoOpCode > 3) return false;
            if (IovLenBytes < 0 || IovLenBytes > 1048576) return false;
            if (SeekWhenceCode < 0 || SeekWhenceCode > 2) return false;
            if (SeekOffset < -1048576 || SeekOffset > 1048576) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, FdNum);
            DomainSpec.WriteI32Le(outBuf, 8, IoOpCode);
            DomainSpec.WriteI32Le(outBuf, 12, IovLenBytes);
            DomainSpec.WriteI32Le(outBuf, 16, SeekWhenceCode);
            DomainSpec.WriteI32Le(outBuf, 20, SeekOffset);
            return 24;
        }
        public static WasiFdReadWriteCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WasiFdReadWriteCmd r = new WasiFdReadWriteCmd();
            r.FdNum = DomainSpec.ReadI32Le(data, 4);
            r.IoOpCode = DomainSpec.ReadI32Le(data, 8);
            r.IovLenBytes = DomainSpec.ReadI32Le(data, 12);
            r.SeekWhenceCode = DomainSpec.ReadI32Le(data, 16);
            r.SeekOffset = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WasiClockPollSubCmd {
        public const int Magic = 1465000707;
        public int ClockId;
        public int TimeoutUs;
        public int PrecisionUs;
        public int AbsTimeBit;
        public int SubTagId;
        public static WasiClockPollSubCmd Sample() {
            WasiClockPollSubCmd r = new WasiClockPollSubCmd();
            r.ClockId = 1;
            r.TimeoutUs = 10000;
            r.PrecisionUs = 100;
            r.AbsTimeBit = 0;
            r.SubTagId = 42;
            return r;
        }
        public bool Validate() {
            if (ClockId < 0 || ClockId > 3) return false;
            if (TimeoutUs < 1 || TimeoutUs > 10000000) return false;
            if (PrecisionUs < 0 || PrecisionUs > 100000) return false;
            if (AbsTimeBit < 0 || AbsTimeBit > 1) return false;
            if (SubTagId < 1 || SubTagId > 99999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ClockId);
            DomainSpec.WriteI32Le(outBuf, 8, TimeoutUs);
            DomainSpec.WriteI32Le(outBuf, 12, PrecisionUs);
            DomainSpec.WriteI32Le(outBuf, 16, AbsTimeBit);
            DomainSpec.WriteI32Le(outBuf, 20, SubTagId);
            return 24;
        }
        public static WasiClockPollSubCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WasiClockPollSubCmd r = new WasiClockPollSubCmd();
            r.ClockId = DomainSpec.ReadI32Le(data, 4);
            r.TimeoutUs = DomainSpec.ReadI32Le(data, 8);
            r.PrecisionUs = DomainSpec.ReadI32Le(data, 12);
            r.AbsTimeBit = DomainSpec.ReadI32Le(data, 16);
            r.SubTagId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WasiFdStatTelemetry {
        public const int Magic = 1465000708;
        public int FsFiletypeCode;
        public int FsFlagsMask;
        public int BytesXferred;
        public int ErrnoCode;
        public int MonotonicTicksUs;
        public static WasiFdStatTelemetry Sample() {
            WasiFdStatTelemetry r = new WasiFdStatTelemetry();
            r.FsFiletypeCode = 4;
            r.FsFlagsMask = 4;
            r.BytesXferred = 4096;
            r.ErrnoCode = 0;
            r.MonotonicTicksUs = 12500;
            return r;
        }
        public bool Validate() {
            if (FsFiletypeCode < 0 || FsFiletypeCode > 7) return false;
            if (FsFlagsMask < 0 || FsFlagsMask > 31) return false;
            if (BytesXferred < 0 || BytesXferred > 10485760) return false;
            if (ErrnoCode < 0 || ErrnoCode > 76) return false;
            if (MonotonicTicksUs < 0 || MonotonicTicksUs > 10000000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, FsFiletypeCode);
            DomainSpec.WriteI32Le(outBuf, 8, FsFlagsMask);
            DomainSpec.WriteI32Le(outBuf, 12, BytesXferred);
            DomainSpec.WriteI32Le(outBuf, 16, ErrnoCode);
            DomainSpec.WriteI32Le(outBuf, 20, MonotonicTicksUs);
            return 24;
        }
        public static WasiFdStatTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            WasiFdStatTelemetry r = new WasiFdStatTelemetry();
            r.FsFiletypeCode = DomainSpec.ReadI32Le(data, 4);
            r.FsFlagsMask = DomainSpec.ReadI32Le(data, 8);
            r.BytesXferred = DomainSpec.ReadI32Le(data, 12);
            r.ErrnoCode = DomainSpec.ReadI32Le(data, 16);
            r.MonotonicTicksUs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class WasiCapabilityGrantClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WasiCapabilityGrantClient(RobotClient client) { Client = client; }
        public uint VerifyPreopenFdStat(WasiRightsModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WasiDescriptorIoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WasiDescriptorIoClient(RobotClient client) { Client = client; }
        public uint ExecuteBoundedFdIo(WasiFdReadWriteCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WasiClockPollClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WasiClockPollClient(RobotClient client) { Client = client; }
        public uint SampleClockAndPoll(WasiClockPollSubCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class WasiFdStatTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public WasiFdStatTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeFdStatStruct(WasiFdStatTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 28;
        public const int Nv = 27;
        public const int Nu = 21;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",wasi_snapshot_preview1,";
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
