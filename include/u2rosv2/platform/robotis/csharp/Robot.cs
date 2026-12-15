using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public byte Bumper;
        public int LeftEncoder;
        public int RightEncoder;
        public float Battery;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Bumper = (byte)(3);
            rec.LeftEncoder = (int)(-105);
            rec.RightEncoder = (int)(300);
            rec.Battery = 12.25f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 4, 0, out bits, out rec.positions[0])) return null;
            rec.Bumper = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 11, 0, out bits, out rec.positions[1])) return null;
            rec.LeftEncoder = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 12, 0, out bits, out rec.positions[2])) return null;
            rec.RightEncoder = unchecked((int)(uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 13, 0, out bits, out rec.positions[3])) return null;
            rec.Battery = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 21 : positions[0];
            dst[at0] = unchecked((byte)this.Bumper);
            int at1 = wire == null ? 37 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.LeftEncoder);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 41 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.RightEncoder);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            int at3 = wire == null ? 45 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.Battery);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.robotis.v1";
        public const uint DefaultVersion = 66054u;
        public const uint DefaultProfileId = 169880558u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 18;
        public const int OfficialConstantCount = 16;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_TURTLEBOT3_ROS2_2_2_6 = 2017983292u;
        public const uint PROFILE_TURTLEBOT3_1_2_6 = 169880558u;
        public const uint WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE = 1u;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD = 2;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 = 2;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR = 2;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON = 1;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF = 2;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE = 0;
        public const int CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE = 1;
        public const int CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 = 2;
        public const int CONST_DYNAMIXEL_SDK_COMM_SUCCESS = 0;
        public const int CONST_DYNAMIXEL_SDK_COMM_TX_FAIL = -1001;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/robotis/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/robotis/call,/robotis/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_robotis_command_result")]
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
        public const int DomainControlHz = 250;
        public const int DXL_TORQUE_DISABLE = 0;
        public const int DXL_TORQUE_ENABLE = 1;
        public const int DXL_MODE_CURRENT = 0;
        public const int DXL_MODE_VELOCITY = 1;
        public const int DXL_MODE_POSITION = 3;
        public const int DXL_MODE_EXT_POSITION = 4;
        public const int TB3_BUMPER_NONE = 0;
        public const int DXL_COMM_SUCCESS = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class DynamixelOperatingModeCmd {
        public const int Magic = 1464998401;
        public int DxlMotorId;
        public int OperatingMode;
        public int TorqueEnableBit;
        public int ProtocolVer;
        public int BaudrateCode;
        public static DynamixelOperatingModeCmd Sample() {
            DynamixelOperatingModeCmd r = new DynamixelOperatingModeCmd();
            r.DxlMotorId = 1;
            r.OperatingMode = 3;
            r.TorqueEnableBit = 1;
            r.ProtocolVer = 2;
            r.BaudrateCode = 3;
            return r;
        }
        public bool Validate() {
            if (DxlMotorId < 1 || DxlMotorId > 252) return false;
            if (OperatingMode < 0 || OperatingMode > 16) return false;
            if (TorqueEnableBit < 0 || TorqueEnableBit > 1) return false;
            if (ProtocolVer < 1 || ProtocolVer > 2) return false;
            if (BaudrateCode < 0 || BaudrateCode > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, DxlMotorId);
            DomainSpec.WriteI32Le(outBuf, 8, OperatingMode);
            DomainSpec.WriteI32Le(outBuf, 12, TorqueEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, ProtocolVer);
            DomainSpec.WriteI32Le(outBuf, 20, BaudrateCode);
            return 24;
        }
        public static DynamixelOperatingModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DynamixelOperatingModeCmd r = new DynamixelOperatingModeCmd();
            r.DxlMotorId = DomainSpec.ReadI32Le(data, 4);
            r.OperatingMode = DomainSpec.ReadI32Le(data, 8);
            r.TorqueEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.ProtocolVer = DomainSpec.ReadI32Le(data, 16);
            r.BaudrateCode = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DynamixelSyncGoalCmd {
        public const int Magic = 1464998402;
        public int ServoCount;
        public int TargetMotorId;
        public int GoalTickPos;
        public int ProfileVelTicks;
        public int GoalCurrentMa;
        public static DynamixelSyncGoalCmd Sample() {
            DynamixelSyncGoalCmd r = new DynamixelSyncGoalCmd();
            r.ServoCount = 4;
            r.TargetMotorId = 2;
            r.GoalTickPos = 2048;
            r.ProfileVelTicks = 150;
            r.GoalCurrentMa = 600;
            return r;
        }
        public bool Validate() {
            if (ServoCount < 1 || ServoCount > 12) return false;
            if (TargetMotorId < 1 || TargetMotorId > 252) return false;
            if (GoalTickPos < -1048575 || GoalTickPos > 1048575) return false;
            if (ProfileVelTicks < 0 || ProfileVelTicks > 32767) return false;
            if (GoalCurrentMa < -5000 || GoalCurrentMa > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ServoCount);
            DomainSpec.WriteI32Le(outBuf, 8, TargetMotorId);
            DomainSpec.WriteI32Le(outBuf, 12, GoalTickPos);
            DomainSpec.WriteI32Le(outBuf, 16, ProfileVelTicks);
            DomainSpec.WriteI32Le(outBuf, 20, GoalCurrentMa);
            return 24;
        }
        public static DynamixelSyncGoalCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DynamixelSyncGoalCmd r = new DynamixelSyncGoalCmd();
            r.ServoCount = DomainSpec.ReadI32Le(data, 4);
            r.TargetMotorId = DomainSpec.ReadI32Le(data, 8);
            r.GoalTickPos = DomainSpec.ReadI32Le(data, 12);
            r.ProfileVelTicks = DomainSpec.ReadI32Le(data, 16);
            r.GoalCurrentMa = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DynamixelRegisterIoCmd {
        public const int Magic = 1464998403;
        public int RegAddr;
        public int RegWidthBytes;
        public int RegVal;
        public int Tb3SoundId;
        public int LedStatusBit;
        public static DynamixelRegisterIoCmd Sample() {
            DynamixelRegisterIoCmd r = new DynamixelRegisterIoCmd();
            r.RegAddr = 116;
            r.RegWidthBytes = 4;
            r.RegVal = 2048;
            r.Tb3SoundId = 1;
            r.LedStatusBit = 1;
            return r;
        }
        public bool Validate() {
            if (RegAddr < 0 || RegAddr > 650) return false;
            if (RegWidthBytes < 1 || RegWidthBytes > 4) return false;
            if (RegVal < -1000000 || RegVal > 1000000) return false;
            if (Tb3SoundId < 0 || Tb3SoundId > 6) return false;
            if (LedStatusBit < 0 || LedStatusBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RegAddr);
            DomainSpec.WriteI32Le(outBuf, 8, RegWidthBytes);
            DomainSpec.WriteI32Le(outBuf, 12, RegVal);
            DomainSpec.WriteI32Le(outBuf, 16, Tb3SoundId);
            DomainSpec.WriteI32Le(outBuf, 20, LedStatusBit);
            return 24;
        }
        public static DynamixelRegisterIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DynamixelRegisterIoCmd r = new DynamixelRegisterIoCmd();
            r.RegAddr = DomainSpec.ReadI32Le(data, 4);
            r.RegWidthBytes = DomainSpec.ReadI32Le(data, 8);
            r.RegVal = DomainSpec.ReadI32Le(data, 12);
            r.Tb3SoundId = DomainSpec.ReadI32Le(data, 16);
            r.LedStatusBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DynamixelBusTelemetry {
        public const int Magic = 1464998404;
        public int BumperStateMask;
        public int BattVoltageMv;
        public int LeftEncTicks;
        public int RightEncTicks;
        public int HwErrStatus;
        public static DynamixelBusTelemetry Sample() {
            DynamixelBusTelemetry r = new DynamixelBusTelemetry();
            r.BumperStateMask = 0;
            r.BattVoltageMv = 11800;
            r.LeftEncTicks = 4096;
            r.RightEncTicks = 4100;
            r.HwErrStatus = 0;
            return r;
        }
        public bool Validate() {
            if (BumperStateMask < 0 || BumperStateMask > 15) return false;
            if (BattVoltageMv < 9500 || BattVoltageMv > 13200) return false;
            if (LeftEncTicks < -10000000 || LeftEncTicks > 10000000) return false;
            if (RightEncTicks < -10000000 || RightEncTicks > 10000000) return false;
            if (HwErrStatus < 0 || HwErrStatus > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, BumperStateMask);
            DomainSpec.WriteI32Le(outBuf, 8, BattVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 12, LeftEncTicks);
            DomainSpec.WriteI32Le(outBuf, 16, RightEncTicks);
            DomainSpec.WriteI32Le(outBuf, 20, HwErrStatus);
            return 24;
        }
        public static DynamixelBusTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DynamixelBusTelemetry r = new DynamixelBusTelemetry();
            r.BumperStateMask = DomainSpec.ReadI32Le(data, 4);
            r.BattVoltageMv = DomainSpec.ReadI32Le(data, 8);
            r.LeftEncTicks = DomainSpec.ReadI32Le(data, 12);
            r.RightEncTicks = DomainSpec.ReadI32Le(data, 16);
            r.HwErrStatus = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DynamixelTorqueModeClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DynamixelTorqueModeClient(RobotClient client) { Client = client; }
        public uint SetOperatingModeAndTorque(DynamixelOperatingModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DynamixelSyncWriteClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DynamixelSyncWriteClient(RobotClient client) { Client = client; }
        public uint GroupSyncWriteGoalPositions(DynamixelSyncGoalCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DynamixelControlTableClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DynamixelControlTableClient(RobotClient client) { Client = client; }
        public uint WriteControlTableRegister(DynamixelRegisterIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DynamixelBusTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DynamixelBusTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeTurtleBot3SensorState(DynamixelBusTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,";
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
