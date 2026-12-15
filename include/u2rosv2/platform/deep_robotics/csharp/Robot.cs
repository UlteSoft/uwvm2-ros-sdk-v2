using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public float Roll;
        public float Yaw;
        public float OmegaZ;
        public float AccZ;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Roll = 0.25f;
            rec.Yaw = -0.75f;
            rec.OmegaZ = 1.5f;
            rec.AccZ = 9.5f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Roll = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 0, out bits, out rec.positions[1])) return null;
            rec.Yaw = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 5, 0, out bits, out rec.positions[2])) return null;
            rec.OmegaZ = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 8, 0, out bits, out rec.positions[3])) return null;
            rec.AccZ = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Roll);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 4);
            int at1 = wire == null ? 12 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Yaw);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            int at2 = wire == null ? 24 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.OmegaZ);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 4);
            int at3 = wire == null ? 36 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.AccZ);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at3, 4);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
        public const uint DefaultVersion = 65792u;
        public const uint DefaultProfileId = 247606524u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 21;
        public const int WireTypeCount = 44;
        public const int OfficialRecordCount = 44;
        public const int OfficialConstantCount = 14;
        public const int RouteCount = 435;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 197;
        public const int CommandRouteCount = 238;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_DR02_MONITOR_1_0_0 = 1560655757u;
        public const uint PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708u;
        public const uint PROFILE_DR02_PRO_1_4_0 = 2278995488u;
        public const uint PROFILE_DR02_STD_SIM_1_2_0 = 4005795130u;
        public const uint PROFILE_DR02_STD_1_3_0 = 2332643467u;
        public const uint PROFILE_DRDDS_1_1_0 = 247606524u;
        public const uint PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450u;
        public const uint PROFILE_LITE3_UDP_0_1_0 = 2832499959u;
        public const uint PROFILE_LITE3_1_3_0 = 3602970516u;
        public const uint PROFILE_M20_MONITOR_1_0_0 = 2963382702u;
        public const uint PROFILE_M20_PRO_1_4_1 = 2960084068u;
        public const uint PROFILE_M20_1_4_1 = 1139889934u;
        public const uint PROFILE_M20S_MONITOR_1_0_0 = 3213968151u;
        public const uint PROFILE_M20S_1_4_1 = 13283751u;
        public const uint PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645u;
        public const uint PROFILE_S10_MONITOR_1_0_0 = 3586260183u;
        public const uint PROFILE_S10_PIPER_1_0_0 = 1476170863u;
        public const uint PROFILE_S10_1_4_1 = 422194407u;
        public const uint PROFILE_X30_MONITOR_3_0_26 = 4011931858u;
        public const uint PROFILE_X30_ROS1_4_0_0 = 3741754872u;
        public const uint PROFILE_X30_UDP_2_2_90 = 83968907u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542u;
        public const uint WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506u;
        public const uint WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043u;
        public const uint WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598u;
        public const uint WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
        public const uint WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664u;
        public const uint WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733u;
        public const uint WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903u;
        public const uint WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839u;
        public const uint WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406u;
        public const uint WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958u;
        public const uint WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262u;
        public const uint WIRE_TYPE_DRDDS_MSG_STEER = 2889427812u;
        public const uint WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608u;
        public const uint WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268u;
        public const uint WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866u;
        public const uint WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479u;
        public const uint WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825u;
        public const uint WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622u;
        public const uint WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911u;
        public const uint WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382u;
        public const uint WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626u;
        public const uint WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198u;
        public const uint WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445u;
        public const uint WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359u;
        public const uint WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271u;
        public const uint WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254u;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2;
        public const int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3;
        public const int CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1;
        public const int CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2;
        public const int CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1;
        public const int CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2;
        public const int CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1;
        public const int CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_command_result")]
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
        public const int DR_MODE_PASSIVE = 0;
        public const int DR_MODE_STAND_UP = 1;
        public const int DR_MODE_TROT = 2;
        public const int DR_MODE_JOINT_RT = 4;
        public const int DR_GAIT_NORMAL = 0;
        public const int DR_GAIT_STAIRS = 1;
        public const int DR_PAYLOAD_POWER_ON = 1;
        public const int DR_IMU_NOMINAL = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class DeepRoboticsGaitModeCmd {
        public const int Magic = 1464993537;
        public int RobotModeCode;
        public int GaitTypeCode;
        public int BodyHeightMm;
        public int StandEnableBit;
        public int WatchdogMs;
        public static DeepRoboticsGaitModeCmd Sample() {
            DeepRoboticsGaitModeCmd r = new DeepRoboticsGaitModeCmd();
            r.RobotModeCode = 2;
            r.GaitTypeCode = 1;
            r.BodyHeightMm = 320;
            r.StandEnableBit = 1;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (RobotModeCode < 0 || RobotModeCode > 6) return false;
            if (GaitTypeCode < 0 || GaitTypeCode > 4) return false;
            if (BodyHeightMm < 180 || BodyHeightMm > 480) return false;
            if (StandEnableBit < 0 || StandEnableBit > 1) return false;
            if (WatchdogMs < 10 || WatchdogMs > 2000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, GaitTypeCode);
            DomainSpec.WriteI32Le(outBuf, 12, BodyHeightMm);
            DomainSpec.WriteI32Le(outBuf, 16, StandEnableBit);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static DeepRoboticsGaitModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DeepRoboticsGaitModeCmd r = new DeepRoboticsGaitModeCmd();
            r.RobotModeCode = DomainSpec.ReadI32Le(data, 4);
            r.GaitTypeCode = DomainSpec.ReadI32Le(data, 8);
            r.BodyHeightMm = DomainSpec.ReadI32Le(data, 12);
            r.StandEnableBit = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DeepRoboticsJointTorqueCmd {
        public const int Magic = 1464993538;
        public int LegIndex;
        public int JointIndex;
        public int PosQMrad;
        public int VelDqMradS;
        public int TorqueFfMnm;
        public static DeepRoboticsJointTorqueCmd Sample() {
            DeepRoboticsJointTorqueCmd r = new DeepRoboticsJointTorqueCmd();
            r.LegIndex = 0;
            r.JointIndex = 2;
            r.PosQMrad = -780;
            r.VelDqMradS = 1500;
            r.TorqueFfMnm = 12000;
            return r;
        }
        public bool Validate() {
            if (LegIndex < 0 || LegIndex > 3) return false;
            if (JointIndex < 0 || JointIndex > 11) return false;
            if (PosQMrad < -3142 || PosQMrad > 3142) return false;
            if (VelDqMradS < -12000 || VelDqMradS > 12000) return false;
            if (TorqueFfMnm < -80000 || TorqueFfMnm > 80000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LegIndex);
            DomainSpec.WriteI32Le(outBuf, 8, JointIndex);
            DomainSpec.WriteI32Le(outBuf, 12, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, VelDqMradS);
            DomainSpec.WriteI32Le(outBuf, 20, TorqueFfMnm);
            return 24;
        }
        public static DeepRoboticsJointTorqueCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DeepRoboticsJointTorqueCmd r = new DeepRoboticsJointTorqueCmd();
            r.LegIndex = DomainSpec.ReadI32Le(data, 4);
            r.JointIndex = DomainSpec.ReadI32Le(data, 8);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 12);
            r.VelDqMradS = DomainSpec.ReadI32Le(data, 16);
            r.TorqueFfMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DeepRoboticsPayloadIoCmd {
        public const int Magic = 1464993539;
        public int PayloadRailBit;
        public int LidarPowerBit;
        public int HeadlightPct;
        public int GaitStepHeightMm;
        public int AuxPortIdx;
        public static DeepRoboticsPayloadIoCmd Sample() {
            DeepRoboticsPayloadIoCmd r = new DeepRoboticsPayloadIoCmd();
            r.PayloadRailBit = 1;
            r.LidarPowerBit = 1;
            r.HeadlightPct = 75;
            r.GaitStepHeightMm = 90;
            r.AuxPortIdx = 1;
            return r;
        }
        public bool Validate() {
            if (PayloadRailBit < 0 || PayloadRailBit > 1) return false;
            if (LidarPowerBit < 0 || LidarPowerBit > 1) return false;
            if (HeadlightPct < 0 || HeadlightPct > 100) return false;
            if (GaitStepHeightMm < 20 || GaitStepHeightMm > 180) return false;
            if (AuxPortIdx < 0 || AuxPortIdx > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PayloadRailBit);
            DomainSpec.WriteI32Le(outBuf, 8, LidarPowerBit);
            DomainSpec.WriteI32Le(outBuf, 12, HeadlightPct);
            DomainSpec.WriteI32Le(outBuf, 16, GaitStepHeightMm);
            DomainSpec.WriteI32Le(outBuf, 20, AuxPortIdx);
            return 24;
        }
        public static DeepRoboticsPayloadIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DeepRoboticsPayloadIoCmd r = new DeepRoboticsPayloadIoCmd();
            r.PayloadRailBit = DomainSpec.ReadI32Le(data, 4);
            r.LidarPowerBit = DomainSpec.ReadI32Le(data, 8);
            r.HeadlightPct = DomainSpec.ReadI32Le(data, 12);
            r.GaitStepHeightMm = DomainSpec.ReadI32Le(data, 16);
            r.AuxPortIdx = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DeepRoboticsStateTelemetry {
        public const int Magic = 1464993540;
        public int RobotModeCode;
        public int ImuRollMrad;
        public int FootContactMask;
        public int BattVoltageMv;
        public int JointTempMc;
        public static DeepRoboticsStateTelemetry Sample() {
            DeepRoboticsStateTelemetry r = new DeepRoboticsStateTelemetry();
            r.RobotModeCode = 2;
            r.ImuRollMrad = 8;
            r.FootContactMask = 10;
            r.BattVoltageMv = 49500;
            r.JointTempMc = 43000;
            return r;
        }
        public bool Validate() {
            if (RobotModeCode < 0 || RobotModeCode > 6) return false;
            if (ImuRollMrad < -1570 || ImuRollMrad > 1570) return false;
            if (FootContactMask < 0 || FootContactMask > 15) return false;
            if (BattVoltageMv < 36000 || BattVoltageMv > 58800) return false;
            if (JointTempMc < -10000 || JointTempMc > 95000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ImuRollMrad);
            DomainSpec.WriteI32Le(outBuf, 12, FootContactMask);
            DomainSpec.WriteI32Le(outBuf, 16, BattVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 20, JointTempMc);
            return 24;
        }
        public static DeepRoboticsStateTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DeepRoboticsStateTelemetry r = new DeepRoboticsStateTelemetry();
            r.RobotModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ImuRollMrad = DomainSpec.ReadI32Le(data, 8);
            r.FootContactMask = DomainSpec.ReadI32Le(data, 12);
            r.BattVoltageMv = DomainSpec.ReadI32Le(data, 16);
            r.JointTempMc = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DeepRoboticsGaitModeClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DeepRoboticsGaitModeClient(RobotClient client) { Client = client; }
        public uint SetLocomotionGait(DeepRoboticsGaitModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DeepRoboticsJointTorqueClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DeepRoboticsJointTorqueClient(RobotClient client) { Client = client; }
        public uint SendLegJointCommand(DeepRoboticsJointTorqueCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DeepRoboticsPayloadIoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DeepRoboticsPayloadIoClient(RobotClient client) { Client = client; }
        public uint ConfigurePayloadRails(DeepRoboticsPayloadIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DeepRoboticsStateTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DeepRoboticsStateTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeImuAndContact(DeepRoboticsStateTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",drdds,dr_sdk,";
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
