using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public double Position;
        public double Velocity;
        public double Effort;
        public ushort ErrorCode;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Position = 0.5;
            rec.Velocity = -0.25;
            rec.Effort = 1.75;
            rec.ErrorCode = (ushort)(257);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 0, out bits, out rec.positions[0])) return null;
            rec.Position = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 0, out bits, out rec.positions[1])) return null;
            rec.Velocity = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 3, 0, out bits, out rec.positions[2])) return null;
            rec.Effort = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 4, 0, out bits, out rec.positions[3])) return null;
            rec.ErrorCode = unchecked((ushort)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 20 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Position);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 8);
            int at1 = wire == null ? 28 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Velocity);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 8);
            int at2 = wire == null ? 36 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Effort);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 8);
            int at3 = wire == null ? 44 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.ErrorCode);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.agibot.v1";
        public const uint DefaultVersion = 65536u;
        public const uint DefaultProfileId = 0u;
        public const bool HasProfile = false;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 5;
        public const int WireTypeCount = 133;
        public const int OfficialRecordCount = 133;
        public const int OfficialConstantCount = 176;
        public const int RouteCount = 358;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 200;
        public const int CommandRouteCount = 158;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 18;
        public const uint PROFILE_N_0_8_1 = 2049u;
        public const uint PROFILE_N_0_8_2 = 2050u;
        public const uint PROFILE_N_0_9_0 = 2304u;
        public const uint PROFILE_N_1_0_0 = 65536u;
        public const uint PROFILE_N_1_1_0 = 65792u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433u;
        public const uint WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983u;
        public const uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681u;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0;
        public const int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7;
        public const int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1;
        public const int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3;
        public const int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0;
        public const int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4;
        public const int CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0;
        public const int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1;
        public const int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3;
        public const int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4;
        public const int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0;
        public const int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2;
        public const int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3;
        public const int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0;
        public const int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2;
        public const int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1;
        public const int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4;
        public const int CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2;
        public const int CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255;
        public const int CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3;
        public const int CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1;
        public const int CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400;
        public const int CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4;
        public const int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0;
        public const int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100;
        public const int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200;
        public const int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4;
        public const int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1;
        public const int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0;
        public const int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2;
        public const int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8;
        public const int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001;
        public const int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003;
        public const int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002;
        public const int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001;
        public const int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001;
        public const int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002;
        public const int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0;
        public const int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1;
        public const int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2;
        public const int CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1;
        public const int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2;
        public const int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0;
        public const int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1;
        public const int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0;
        public const int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2;
        public const int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1;
        public const int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2;
        public const int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1;
        public const int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1;
        public const int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0;
        public const int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2;
        public const int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3;
        public const int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4;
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
                case 0: return ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,";
                case 1: return ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,";
                case 2: return ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 3; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_version")]
        public static extern uint RawVersion();
        private static uint RawProfile() { return 0u; }
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_cdr_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_cdr_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_agibot_command_result")]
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
        public const int AIMDK_ACTION_IDLE = 0;
        public const int AIMDK_ACTION_JOINT_CONTROL = 1;
        public const int AIMDK_ACTION_WHOLE_BODY = 2;
        public const int AIMDK_HAND_OMNI = 1;
        public const int AIMDK_AUDIO_DUPLEX = 2;
        public const int AIMDK_POWER_ACTIVE = 1;
        public const int AIMDK_SAFETY_OK = 0;
        public const int AIMDK_SAFETY_ESTOP = 3;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class AimdkLifecycleCmd {
        public const int Magic = 1464992257;
        public int ActionModeCode;
        public int PowerDomainIdx;
        public int EnableMotionBit;
        public int HeadFollowBit;
        public int WatchdogMs;
        public static AimdkLifecycleCmd Sample() {
            AimdkLifecycleCmd r = new AimdkLifecycleCmd();
            r.ActionModeCode = 2;
            r.PowerDomainIdx = 1;
            r.EnableMotionBit = 1;
            r.HeadFollowBit = 1;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (ActionModeCode < 0 || ActionModeCode > 8) return false;
            if (PowerDomainIdx < 0 || PowerDomainIdx > 7) return false;
            if (EnableMotionBit < 0 || EnableMotionBit > 1) return false;
            if (HeadFollowBit < 0 || HeadFollowBit > 1) return false;
            if (WatchdogMs < 10 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ActionModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, PowerDomainIdx);
            DomainSpec.WriteI32Le(outBuf, 12, EnableMotionBit);
            DomainSpec.WriteI32Le(outBuf, 16, HeadFollowBit);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static AimdkLifecycleCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AimdkLifecycleCmd r = new AimdkLifecycleCmd();
            r.ActionModeCode = DomainSpec.ReadI32Le(data, 4);
            r.PowerDomainIdx = DomainSpec.ReadI32Le(data, 8);
            r.EnableMotionBit = DomainSpec.ReadI32Le(data, 12);
            r.HeadFollowBit = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AimdkWholeBodyJointCmd {
        public const int Magic = 1464992258;
        public int LimbGroupIdx;
        public int JointSlotIdx;
        public int PosTargetMrad;
        public int VelLimitMradS;
        public int EffortLimitMnm;
        public static AimdkWholeBodyJointCmd Sample() {
            AimdkWholeBodyJointCmd r = new AimdkWholeBodyJointCmd();
            r.LimbGroupIdx = 1;
            r.JointSlotIdx = 6;
            r.PosTargetMrad = 520;
            r.VelLimitMradS = 1200;
            r.EffortLimitMnm = 22000;
            return r;
        }
        public bool Validate() {
            if (LimbGroupIdx < 0 || LimbGroupIdx > 5) return false;
            if (JointSlotIdx < 0 || JointSlotIdx > 31) return false;
            if (PosTargetMrad < -3142 || PosTargetMrad > 3142) return false;
            if (VelLimitMradS < -6000 || VelLimitMradS > 6000) return false;
            if (EffortLimitMnm < -150000 || EffortLimitMnm > 150000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, LimbGroupIdx);
            DomainSpec.WriteI32Le(outBuf, 8, JointSlotIdx);
            DomainSpec.WriteI32Le(outBuf, 12, PosTargetMrad);
            DomainSpec.WriteI32Le(outBuf, 16, VelLimitMradS);
            DomainSpec.WriteI32Le(outBuf, 20, EffortLimitMnm);
            return 24;
        }
        public static AimdkWholeBodyJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AimdkWholeBodyJointCmd r = new AimdkWholeBodyJointCmd();
            r.LimbGroupIdx = DomainSpec.ReadI32Le(data, 4);
            r.JointSlotIdx = DomainSpec.ReadI32Le(data, 8);
            r.PosTargetMrad = DomainSpec.ReadI32Le(data, 12);
            r.VelLimitMradS = DomainSpec.ReadI32Le(data, 16);
            r.EffortLimitMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AimdkDexHandCmd {
        public const int Magic = 1464992259;
        public int HandSideCode;
        public int FingerMask;
        public int ClosurePermille;
        public int SpeedPermille;
        public int TactileCapMn;
        public static AimdkDexHandCmd Sample() {
            AimdkDexHandCmd r = new AimdkDexHandCmd();
            r.HandSideCode = 1;
            r.FingerMask = 31;
            r.ClosurePermille = 680;
            r.SpeedPermille = 450;
            r.TactileCapMn = 8000;
            return r;
        }
        public bool Validate() {
            if (HandSideCode < 0 || HandSideCode > 1) return false;
            if (FingerMask < 0 || FingerMask > 31) return false;
            if (ClosurePermille < 0 || ClosurePermille > 1000) return false;
            if (SpeedPermille < 1 || SpeedPermille > 1000) return false;
            if (TactileCapMn < 100 || TactileCapMn > 25000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HandSideCode);
            DomainSpec.WriteI32Le(outBuf, 8, FingerMask);
            DomainSpec.WriteI32Le(outBuf, 12, ClosurePermille);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedPermille);
            DomainSpec.WriteI32Le(outBuf, 20, TactileCapMn);
            return 24;
        }
        public static AimdkDexHandCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AimdkDexHandCmd r = new AimdkDexHandCmd();
            r.HandSideCode = DomainSpec.ReadI32Le(data, 4);
            r.FingerMask = DomainSpec.ReadI32Le(data, 8);
            r.ClosurePermille = DomainSpec.ReadI32Le(data, 12);
            r.SpeedPermille = DomainSpec.ReadI32Le(data, 16);
            r.TactileCapMn = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AimdkSystemTelemetry {
        public const int Magic = 1464992260;
        public int SystemStateCode;
        public int ActiveDofCnt;
        public int PackVoltageMv;
        public int JointPosMrad;
        public int SafetyFaultMask;
        public static AimdkSystemTelemetry Sample() {
            AimdkSystemTelemetry r = new AimdkSystemTelemetry();
            r.SystemStateCode = 2;
            r.ActiveDofCnt = 32;
            r.PackVoltageMv = 48200;
            r.JointPosMrad = 515;
            r.SafetyFaultMask = 0;
            return r;
        }
        public bool Validate() {
            if (SystemStateCode < 0 || SystemStateCode > 8) return false;
            if (ActiveDofCnt < 1 || ActiveDofCnt > 32) return false;
            if (PackVoltageMv < 36000 || PackVoltageMv > 58800) return false;
            if (JointPosMrad < -3142 || JointPosMrad > 3142) return false;
            if (SafetyFaultMask < 0 || SafetyFaultMask > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SystemStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, ActiveDofCnt);
            DomainSpec.WriteI32Le(outBuf, 12, PackVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 16, JointPosMrad);
            DomainSpec.WriteI32Le(outBuf, 20, SafetyFaultMask);
            return 24;
        }
        public static AimdkSystemTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AimdkSystemTelemetry r = new AimdkSystemTelemetry();
            r.SystemStateCode = DomainSpec.ReadI32Le(data, 4);
            r.ActiveDofCnt = DomainSpec.ReadI32Le(data, 8);
            r.PackVoltageMv = DomainSpec.ReadI32Le(data, 12);
            r.JointPosMrad = DomainSpec.ReadI32Le(data, 16);
            r.SafetyFaultMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AimdkLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AimdkLifecycleClient(RobotClient client) { Client = client; }
        public uint TransitionMcAction(AimdkLifecycleCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AimdkWholeBodyMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AimdkWholeBodyMotionClient(RobotClient client) { Client = client; }
        public uint PublishWholeBodyJoints(AimdkWholeBodyJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AimdkDexHandEffectorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AimdkDexHandEffectorClient(RobotClient client) { Client = client; }
        public uint SetDexHandGrasp(AimdkDexHandCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AimdkSystemTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AimdkSystemTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeSystemTelemetry(AimdkSystemTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 38;
        public const int Nv = 37;
        public const int Nu = 31;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,";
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
