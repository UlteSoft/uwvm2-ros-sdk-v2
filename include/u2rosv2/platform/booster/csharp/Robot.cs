using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[3];
        public float Rpy;
        public float Gyro;
        public float Acc;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Rpy = 0.25f;
            rec.Gyro = -1.5f;
            rec.Acc = 9.75f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 1, out bits, out rec.positions[0])) return null;
            rec.Rpy = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 1, out bits, out rec.positions[1])) return null;
            rec.Gyro = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 1, out bits, out rec.positions[2])) return null;
            rec.Acc = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 8 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Rpy);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 4);
            int at1 = wire == null ? 20 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Gyro);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            int at2 = wire == null ? 32 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Acc);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 4);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.booster.v1";
        public const uint DefaultVersion = 0u;
        public const uint DefaultProfileId = 1381128135u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 3;
        public const int WireTypeCount = 44;
        public const int OfficialRecordCount = 44;
        public const int OfficialConstantCount = 22;
        public const int RouteCount = 256;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 77;
        public const int CommandRouteCount = 179;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_DDS_0_1_0 = 2156572553u;
        public const uint PROFILE_ROBOCUP_0_0_0 = 3719475107u;
        public const uint PROFILE_ROS2_0_0_0 = 1381128135u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER = 133884411u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG = 921379441u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE = 1212298560u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND = 1328383740u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG = 1539807115u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE = 1566055396u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD = 1574650312u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE = 1590628540u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD = 1741710169u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG = 1759816953u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID = 1794595277u;
        public const uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS = 1896550415u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE = 1912194301u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS = 2035415419u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST = 2423911084u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG = 2625770875u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST = 2949663358u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG = 3202059037u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE = 3345205692u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM = 3398891788u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE = 3714408117u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE = 3785134926u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE = 3951959874u;
        public const uint WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG = 4207518768u;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK = 1;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END = 1;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START = 1;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP = 1;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN = 2;
        public const int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING = 1;
        public const int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP = 3;
        public const int CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL = 0;
        public const int CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL = 1;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_booster_command_result")]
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
        public const int DomainDof = 23;
        public const int DomainControlHz = 500;
        public const int BOOSTER_MODE_DAMPING = 0;
        public const int BOOSTER_MODE_PREPARE = 1;
        public const int BOOSTER_MODE_WALKING = 2;
        public const int BOOSTER_MODE_CUSTOM = 3;
        public const int BOOSTER_HAND_LEFT = 0;
        public const int BOOSTER_HAND_RIGHT = 1;
        public const int BOOSTER_LED_READY = 2;
        public const int BOOSTER_SUBTITLE_EN = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class BoosterLocoModeCmd {
        public const int Magic = 1464992769;
        public int LocoModeCode;
        public int PrepareHeightMm;
        public int GaitEnableBit;
        public int RecoverTriggerBit;
        public int ApiTokenId;
        public static BoosterLocoModeCmd Sample() {
            BoosterLocoModeCmd r = new BoosterLocoModeCmd();
            r.LocoModeCode = 2;
            r.PrepareHeightMm = 680;
            r.GaitEnableBit = 1;
            r.RecoverTriggerBit = 0;
            r.ApiTokenId = 2001;
            return r;
        }
        public bool Validate() {
            if (LocoModeCode < 0 || LocoModeCode > 5) return false;
            if (PrepareHeightMm < 200 || PrepareHeightMm > 900) return false;
            if (GaitEnableBit < 0 || GaitEnableBit > 1) return false;
            if (RecoverTriggerBit < 0 || RecoverTriggerBit > 1) return false;
            if (ApiTokenId < 1000 || ApiTokenId > 9999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LocoModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, PrepareHeightMm);
            DomainSpec.WriteI32Le(outBuf, 12, GaitEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, RecoverTriggerBit);
            DomainSpec.WriteI32Le(outBuf, 20, ApiTokenId);
            return 24;
        }
        public static BoosterLocoModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            BoosterLocoModeCmd r = new BoosterLocoModeCmd();
            r.LocoModeCode = DomainSpec.ReadI32Le(data, 4);
            r.PrepareHeightMm = DomainSpec.ReadI32Le(data, 8);
            r.GaitEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.RecoverTriggerBit = DomainSpec.ReadI32Le(data, 16);
            r.ApiTokenId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class BoosterLowMotorCmd {
        public const int Magic = 1464992770;
        public int MotorSlotIdx;
        public int PosQMrad;
        public int VelDqMradS;
        public int KpGainMilli;
        public int KdGainMilli;
        public static BoosterLowMotorCmd Sample() {
            BoosterLowMotorCmd r = new BoosterLowMotorCmd();
            r.MotorSlotIdx = 4;
            r.PosQMrad = 350;
            r.VelDqMradS = 900;
            r.KpGainMilli = 45000;
            r.KdGainMilli = 2500;
            return r;
        }
        public bool Validate() {
            if (MotorSlotIdx < 0 || MotorSlotIdx > 22) return false;
            if (PosQMrad < -3142 || PosQMrad > 3142) return false;
            if (VelDqMradS < -8000 || VelDqMradS > 8000) return false;
            if (KpGainMilli < 0 || KpGainMilli > 500000) return false;
            if (KdGainMilli < 0 || KdGainMilli > 50000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotorSlotIdx);
            DomainSpec.WriteI32Le(outBuf, 8, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 12, VelDqMradS);
            DomainSpec.WriteI32Le(outBuf, 16, KpGainMilli);
            DomainSpec.WriteI32Le(outBuf, 20, KdGainMilli);
            return 24;
        }
        public static BoosterLowMotorCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            BoosterLowMotorCmd r = new BoosterLowMotorCmd();
            r.MotorSlotIdx = DomainSpec.ReadI32Le(data, 4);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 8);
            r.VelDqMradS = DomainSpec.ReadI32Le(data, 12);
            r.KpGainMilli = DomainSpec.ReadI32Le(data, 16);
            r.KdGainMilli = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class BoosterHeadHandAuxCmd {
        public const int Magic = 1464992771;
        public int HandSideCode;
        public int HeadPitchMrad;
        public int HeadYawMrad;
        public int HandClosePermille;
        public int LedPatternCode;
        public static BoosterHeadHandAuxCmd Sample() {
            BoosterHeadHandAuxCmd r = new BoosterHeadHandAuxCmd();
            r.HandSideCode = 0;
            r.HeadPitchMrad = 150;
            r.HeadYawMrad = -100;
            r.HandClosePermille = 500;
            r.LedPatternCode = 2;
            return r;
        }
        public bool Validate() {
            if (HandSideCode < 0 || HandSideCode > 1) return false;
            if (HeadPitchMrad < -600 || HeadPitchMrad > 600) return false;
            if (HeadYawMrad < -1200 || HeadYawMrad > 1200) return false;
            if (HandClosePermille < 0 || HandClosePermille > 1000) return false;
            if (LedPatternCode < 0 || LedPatternCode > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HandSideCode);
            DomainSpec.WriteI32Le(outBuf, 8, HeadPitchMrad);
            DomainSpec.WriteI32Le(outBuf, 12, HeadYawMrad);
            DomainSpec.WriteI32Le(outBuf, 16, HandClosePermille);
            DomainSpec.WriteI32Le(outBuf, 20, LedPatternCode);
            return 24;
        }
        public static BoosterHeadHandAuxCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            BoosterHeadHandAuxCmd r = new BoosterHeadHandAuxCmd();
            r.HandSideCode = DomainSpec.ReadI32Le(data, 4);
            r.HeadPitchMrad = DomainSpec.ReadI32Le(data, 8);
            r.HeadYawMrad = DomainSpec.ReadI32Le(data, 12);
            r.HandClosePermille = DomainSpec.ReadI32Le(data, 16);
            r.LedPatternCode = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class BoosterDiagTelemetry {
        public const int Magic = 1464992772;
        public int LocoModeCode;
        public int ImuPitchMrad;
        public int BodyVxMmS;
        public int BattSocPct;
        public int TempMaxMc;
        public static BoosterDiagTelemetry Sample() {
            BoosterDiagTelemetry r = new BoosterDiagTelemetry();
            r.LocoModeCode = 2;
            r.ImuPitchMrad = 12;
            r.BodyVxMmS = 800;
            r.BattSocPct = 89;
            r.TempMaxMc = 41200;
            return r;
        }
        public bool Validate() {
            if (LocoModeCode < 0 || LocoModeCode > 5) return false;
            if (ImuPitchMrad < -1570 || ImuPitchMrad > 1570) return false;
            if (BodyVxMmS < -2000 || BodyVxMmS > 2500) return false;
            if (BattSocPct < 0 || BattSocPct > 100) return false;
            if (TempMaxMc < -10000 || TempMaxMc > 95000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LocoModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ImuPitchMrad);
            DomainSpec.WriteI32Le(outBuf, 12, BodyVxMmS);
            DomainSpec.WriteI32Le(outBuf, 16, BattSocPct);
            DomainSpec.WriteI32Le(outBuf, 20, TempMaxMc);
            return 24;
        }
        public static BoosterDiagTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            BoosterDiagTelemetry r = new BoosterDiagTelemetry();
            r.LocoModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ImuPitchMrad = DomainSpec.ReadI32Le(data, 8);
            r.BodyVxMmS = DomainSpec.ReadI32Le(data, 12);
            r.BattSocPct = DomainSpec.ReadI32Le(data, 16);
            r.TempMaxMc = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class BoosterLocoModeClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public BoosterLocoModeClient(RobotClient client) { Client = client; }
        public uint ChangeLocomotionMode(BoosterLocoModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class BoosterLowMotorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public BoosterLowMotorClient(RobotClient client) { Client = client; }
        public uint PublishLowLevelMotorCmd(BoosterLowMotorCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class BoosterHeadHandAuxClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public BoosterHeadHandAuxClient(RobotClient client) { Client = client; }
        public uint RotateHeadAndControlHand(BoosterHeadHandAuxCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class BoosterDiagTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public BoosterDiagTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeImuAndMotorDiag(BoosterDiagTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 30;
        public const int Nv = 29;
        public const int Nu = 23;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",booster_interface,booster_robotics_sdk,";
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
