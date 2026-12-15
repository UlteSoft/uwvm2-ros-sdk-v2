using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public int Digital1;
        public int Digital2;
        public float Analog1;
        public float Analog2;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Digital1 = (int)(1);
            rec.Digital2 = (int)(0);
            rec.Analog1 = 1.25f;
            rec.Analog2 = 3.5f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Digital1 = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.Digital2 = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[2])) return null;
            rec.Analog1 = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 3, 0, out bits, out rec.positions[3])) return null;
            rec.Analog2 = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Digital1);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 4 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Digital2);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 8 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Analog1);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            int at3 = wire == null ? 12 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.Analog2);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 4); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.ufactory.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 740312003u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 20;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_XARM_ROS2_2_0_0 = 2924500240u;
        public const uint PROFILE_XARM_ROS_1_0_0 = 740312003u;
        public const uint WIRE_TYPE_XARM_MSGS_IOSTATE = 1u;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ = 0;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J = 1;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J = 2;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL = 5;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT = 1;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY = 2;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP = 4;
        public const int CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT = 8;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE = 3;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR = 5;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR = 4;
        public const int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG = 6;
        public const int CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT = 16;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ufactory/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ufactory/call,/ufactory/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_command_result")]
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
        public const int DomainDof = 7;
        public const int DomainControlHz = 250;
        public const int XARM_MODE_POS_TRAJ = 0;
        public const int XARM_MODE_SERVO_J = 1;
        public const int XARM_MODE_JOINT_TEACH = 2;
        public const int XARM_MODE_CART_VEL = 5;
        public const int XARM_STATE_SPORT = 1;
        public const int XARM_STATE_READY = 2;
        public const int XARM_STATE_STOP = 4;
        public const int XARM_ERR_NONE = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class XArmAxisStateModeCmd {
        public const int Magic = 1464999937;
        public int MotionEnableBit;
        public int CtrlModeCode;
        public int RobotStateReq;
        public int CleanErrorBit;
        public int AxisDofCnt;
        public static XArmAxisStateModeCmd Sample() {
            XArmAxisStateModeCmd r = new XArmAxisStateModeCmd();
            r.MotionEnableBit = 1;
            r.CtrlModeCode = 1;
            r.RobotStateReq = 0;
            r.CleanErrorBit = 1;
            r.AxisDofCnt = 7;
            return r;
        }
        public bool Validate() {
            if (MotionEnableBit < 0 || MotionEnableBit > 1) return false;
            if (CtrlModeCode < 0 || CtrlModeCode > 7) return false;
            if (RobotStateReq < 0 || RobotStateReq > 5) return false;
            if (CleanErrorBit < 0 || CleanErrorBit > 1) return false;
            if (AxisDofCnt < 5 || AxisDofCnt > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotionEnableBit);
            DomainSpec.WriteI32Le(outBuf, 8, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, RobotStateReq);
            DomainSpec.WriteI32Le(outBuf, 16, CleanErrorBit);
            DomainSpec.WriteI32Le(outBuf, 20, AxisDofCnt);
            return 24;
        }
        public static XArmAxisStateModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            XArmAxisStateModeCmd r = new XArmAxisStateModeCmd();
            r.MotionEnableBit = DomainSpec.ReadI32Le(data, 4);
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 8);
            r.RobotStateReq = DomainSpec.ReadI32Le(data, 12);
            r.CleanErrorBit = DomainSpec.ReadI32Le(data, 16);
            r.AxisDofCnt = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class XArmServoJointCmd {
        public const int Magic = 1464999938;
        public int ServoStreamBit;
        public int AxisIndex;
        public int AngleMdeg;
        public int SpeedMdegS;
        public int AccMdegS2;
        public static XArmServoJointCmd Sample() {
            XArmServoJointCmd r = new XArmServoJointCmd();
            r.ServoStreamBit = 1;
            r.AxisIndex = 2;
            r.AngleMdeg = 45000;
            r.SpeedMdegS = 30000;
            r.AccMdegS2 = 60000;
            return r;
        }
        public bool Validate() {
            if (ServoStreamBit < 0 || ServoStreamBit > 1) return false;
            if (AxisIndex < 0 || AxisIndex > 6) return false;
            if (AngleMdeg < -360000 || AngleMdeg > 360000) return false;
            if (SpeedMdegS < 100 || SpeedMdegS > 180000) return false;
            if (AccMdegS2 < 100 || AccMdegS2 > 500000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ServoStreamBit);
            DomainSpec.WriteI32Le(outBuf, 8, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 12, AngleMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedMdegS);
            DomainSpec.WriteI32Le(outBuf, 20, AccMdegS2);
            return 24;
        }
        public static XArmServoJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            XArmServoJointCmd r = new XArmServoJointCmd();
            r.ServoStreamBit = DomainSpec.ReadI32Le(data, 4);
            r.AxisIndex = DomainSpec.ReadI32Le(data, 8);
            r.AngleMdeg = DomainSpec.ReadI32Le(data, 12);
            r.SpeedMdegS = DomainSpec.ReadI32Le(data, 16);
            r.AccMdegS2 = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class XArmGripperIoCmd {
        public const int Magic = 1464999939;
        public int GripperEnableBit;
        public int GripperPosTicks;
        public int GripperSpeedTicks;
        public int TgpioDoMask;
        public int CgpioDoMask;
        public static XArmGripperIoCmd Sample() {
            XArmGripperIoCmd r = new XArmGripperIoCmd();
            r.GripperEnableBit = 1;
            r.GripperPosTicks = 450;
            r.GripperSpeedTicks = 1500;
            r.TgpioDoMask = 1;
            r.CgpioDoMask = 2;
            return r;
        }
        public bool Validate() {
            if (GripperEnableBit < 0 || GripperEnableBit > 1) return false;
            if (GripperPosTicks < 0 || GripperPosTicks > 850) return false;
            if (GripperSpeedTicks < 100 || GripperSpeedTicks > 5000) return false;
            if (TgpioDoMask < 0 || TgpioDoMask > 3) return false;
            if (CgpioDoMask < 0 || CgpioDoMask > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperEnableBit);
            DomainSpec.WriteI32Le(outBuf, 8, GripperPosTicks);
            DomainSpec.WriteI32Le(outBuf, 12, GripperSpeedTicks);
            DomainSpec.WriteI32Le(outBuf, 16, TgpioDoMask);
            DomainSpec.WriteI32Le(outBuf, 20, CgpioDoMask);
            return 24;
        }
        public static XArmGripperIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            XArmGripperIoCmd r = new XArmGripperIoCmd();
            r.GripperEnableBit = DomainSpec.ReadI32Le(data, 4);
            r.GripperPosTicks = DomainSpec.ReadI32Le(data, 8);
            r.GripperSpeedTicks = DomainSpec.ReadI32Le(data, 12);
            r.TgpioDoMask = DomainSpec.ReadI32Le(data, 16);
            r.CgpioDoMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class XArmRealtimeTelemetry {
        public const int Magic = 1464999940;
        public int ErrCode;
        public int WarnCode;
        public int DigitalIoWord;
        public int MeasQMdeg;
        public int CollisionSens;
        public static XArmRealtimeTelemetry Sample() {
            XArmRealtimeTelemetry r = new XArmRealtimeTelemetry();
            r.ErrCode = 0;
            r.WarnCode = 0;
            r.DigitalIoWord = 1;
            r.MeasQMdeg = 44990;
            r.CollisionSens = 3;
            return r;
        }
        public bool Validate() {
            if (ErrCode < 0 || ErrCode > 255) return false;
            if (WarnCode < 0 || WarnCode > 255) return false;
            if (DigitalIoWord < 0 || DigitalIoWord > 65535) return false;
            if (MeasQMdeg < -360000 || MeasQMdeg > 360000) return false;
            if (CollisionSens < 0 || CollisionSens > 5) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ErrCode);
            DomainSpec.WriteI32Le(outBuf, 8, WarnCode);
            DomainSpec.WriteI32Le(outBuf, 12, DigitalIoWord);
            DomainSpec.WriteI32Le(outBuf, 16, MeasQMdeg);
            DomainSpec.WriteI32Le(outBuf, 20, CollisionSens);
            return 24;
        }
        public static XArmRealtimeTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            XArmRealtimeTelemetry r = new XArmRealtimeTelemetry();
            r.ErrCode = DomainSpec.ReadI32Le(data, 4);
            r.WarnCode = DomainSpec.ReadI32Le(data, 8);
            r.DigitalIoWord = DomainSpec.ReadI32Le(data, 12);
            r.MeasQMdeg = DomainSpec.ReadI32Le(data, 16);
            r.CollisionSens = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class XArmMotionStateClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public XArmMotionStateClient(RobotClient client) { Client = client; }
        public uint EnableAndConfigureMode(XArmAxisStateModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class XArmServoMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public XArmServoMotionClient(RobotClient client) { Client = client; }
        public uint SendServoJointSetpoint(XArmServoJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class XArmGripperCioClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public XArmGripperCioClient(RobotClient client) { Client = client; }
        public uint ControlGripperAndGpio(XArmGripperIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class XArmRealtimeTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public XArmRealtimeTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeIoAndErrorState(XArmRealtimeTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 6;
        public const int Nv = 6;
        public const int Nu = 6;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",xarm_msgs,xarm_api,XArmAPI,";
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
