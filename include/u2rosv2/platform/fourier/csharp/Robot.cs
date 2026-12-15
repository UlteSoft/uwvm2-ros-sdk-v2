using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[5];
        public long Timestamp;
        public double Q;
        public double QDot;
        public double LfTouch;
        public double RfTouch;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Timestamp = 4294967302L;
            rec.Q = -0.125;
            rec.QDot = 0.5;
            rec.LfTouch = 0.25;
            rec.RfTouch = 0.75;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 2, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Timestamp = unchecked((long)bits);
            if (!Observation.ProjectAt(data, data.Length, 2, 2, 1, out bits, out rec.positions[1])) return null;
            rec.Q = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 2, 3, 1, out bits, out rec.positions[2])) return null;
            rec.QDot = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 2, 7, 0, out bits, out rec.positions[3])) return null;
            rec.LfTouch = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 2, 8, 0, out bits, out rec.positions[4])) return null;
            rec.RfTouch = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 8 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Timestamp);
              if (BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            int at1 = wire == null ? 28 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Q);
              if (BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            int at2 = wire == null ? 44 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.QDot);
              if (BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            int at3 = wire == null ? 132 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.LfTouch);
              if (BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 8); }
            int at4 = wire == null ? 140 : positions[4];
            { byte[] fb = BitConverter.GetBytes(this.RfTouch);
              if (BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at4, 8); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.fourier.v1";
        public const uint DefaultVersion = 262401u;
        public const uint DefaultProfileId = 2370013281u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 107;
        public const int WireTypeCount = 45;
        public const int OfficialRecordCount = 45;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 7172;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 229;
        public const int CommandRouteCount = 6943;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_AURORA_CLIENT_0_1_1 = 2892376631u;
        public const uint PROFILE_AURORA_CLIENT_0_1_8 = 2741378060u;
        public const uint PROFILE_AURORA_1_3_0 = 2011830247u;
        public const uint PROFILE_AURORA_1_3_0_MAIN = 2376261751u;
        public const uint PROFILE_AURORA_4_0_6 = 3978289731u;
        public const uint PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892u;
        public const uint PROFILE_AURORA_4_1_0 = 2353235662u;
        public const uint PROFILE_AURORA_4_1_1 = 2370013281u;
        public const uint PROFILE_AURORA_4_1_1_PREMERGE = 3803469215u;
        public const uint PROFILE_DEXHAND_0_2_2 = 2943553531u;
        public const uint PROFILE_DEXHAND_0_2_4 = 3044219245u;
        public const uint PROFILE_DHX_0_0_2 = 1420821209u;
        public const uint PROFILE_DYNALINK_GR1_0_0_0 = 1436029982u;
        public const uint PROFILE_DYNALINK_GR2_0_0_0 = 1218649427u;
        public const uint PROFILE_DYNALINK_M4_0_0_0 = 1017925311u;
        public const uint PROFILE_DYNALINK_N1_4_0_0 = 3786196247u;
        public const uint PROFILE_FSA_CPP_2_0_0_2 = 1514622335u;
        public const uint PROFILE_FSA_CPP_3_0_0_15 = 411255628u;
        public const uint PROFILE_FSA_0_1_1 = 578879137u;
        public const uint PROFILE_FSA_0_2_4 = 3668693491u;
        public const uint PROFILE_FSA_0_2_6 = 3702248729u;
        public const uint PROFILE_FSA_0_2_7 = 3685471110u;
        public const uint PROFILE_FSA_0_2_8 = 3870024919u;
        public const uint PROFILE_FSA_0_2_9 = 3853247300u;
        public const uint PROFILE_FSA_0_3_1 = 4174293867u;
        public const uint PROFILE_FSA_0_3_10 = 139968577u;
        public const uint PROFILE_FSA_0_3_11 = 123190958u;
        public const uint PROFILE_FSA_0_3_12 = 106413339u;
        public const uint PROFILE_FSA_0_3_13 = 89635720u;
        public const uint PROFILE_FSA_0_3_14 = 207079053u;
        public const uint PROFILE_FSA_0_3_15 = 190301434u;
        public const uint PROFILE_FSA_0_3_16 = 173523815u;
        public const uint PROFILE_FSA_0_3_17 = 156746196u;
        public const uint PROFILE_FSA_0_3_2 = 4191071486u;
        public const uint PROFILE_FSA_0_3_3 = 4207849105u;
        public const uint PROFILE_FSA_0_3_6 = 4258181962u;
        public const uint PROFILE_FSA_0_3_7 = 4274959581u;
        public const uint PROFILE_FSA_0_3_8 = 4023295296u;
        public const uint PROFILE_FSA_0_3_9 = 4040072915u;
        public const uint PROFILE_GRX_CLIENT_0_1_0 = 2637727115u;
        public const uint PROFILE_GRX_CLIENT_0_1_1 = 2620949496u;
        public const uint PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543u;
        public const uint PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448u;
        public const uint PROFILE_GRX_CLIENT_0_1_2 = 2671282353u;
        public const uint PROFILE_GRX_CLIENT_0_1_3 = 2654504734u;
        public const uint PROFILE_GRX_CLIENT_0_1_4 = 2704837591u;
        public const uint PROFILE_GRX_CLIENT_0_1_5 = 2688059972u;
        public const uint PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493u;
        public const uint PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850u;
        public const uint PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707u;
        public const uint PROFILE_GRX_DDS_0_1_0B0 = 89502285u;
        public const uint PROFILE_GRX_DDS_0_1_2B0 = 3666791687u;
        public const uint PROFILE_GRX_DDS_0_1_3B0 = 3818782136u;
        public const uint PROFILE_GRX_DDS_0_1_4B0 = 1216222561u;
        public const uint PROFILE_GRX_DDS_0_1_5B0 = 3795812666u;
        public const uint PROFILE_GRX_DDS_0_1_6B0 = 2645976731u;
        public const uint PROFILE_GRX_DDS_0_1_7B0 = 660877708u;
        public const uint PROFILE_GRX_DDS_0_1_8B0 = 2353285429u;
        public const uint PROFILE_GRX_DDS_0_1_9B0 = 627565646u;
        public const uint PROFILE_GRX_DDS_0_2_1A0 = 2549930728u;
        public const uint PROFILE_GRX_DDS_0_2_2A0 = 1206630649u;
        public const uint PROFILE_GRX_DDS_0_2_3A0 = 986543986u;
        public const uint PROFILE_GRX_DDS_0_2_3B0 = 885731177u;
        public const uint PROFILE_GRX_DDS_0_2_4A0 = 1643297115u;
        public const uint PROFILE_GRX_DDS_0_2_4B0 = 3488290752u;
        public const uint PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059u;
        public const uint PROFILE_GRX_DDS_0_2_5B0 = 1178422479u;
        public const uint PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604u;
        public const uint PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461u;
        public const uint PROFILE_GRX_DDS_0_2_6B0 = 2328258414u;
        public const uint PROFILE_GRX_DDS_0_2_7A0 = 2007358942u;
        public const uint PROFILE_GRX_DDS_0_2_7B0 = 1906546133u;
        public const uint PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290u;
        public const uint PROFILE_GRX_DDS_0_2_8A0 = 2622535367u;
        public const uint PROFILE_GRX_DDS_0_2_8B0 = 172561708u;
        public const uint PROFILE_GRX_DEPLOY_0_0_0 = 1209231448u;
        public const uint PROFILE_NOETIC_0_0_0 = 2478883527u;
        public const uint PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993u;
        public const uint PROFILE_ROCS_1_1_3 = 2261680913u;
        public const uint PROFILE_ROCS_1_1_4 = 2278458532u;
        public const uint PROFILE_ROCS_1_2_0 = 341653109u;
        public const uint PROFILE_ROCS_1_2_1 = 324875490u;
        public const uint PROFILE_ROCS_1_2_2 = 308097871u;
        public const uint PROFILE_ROCS_1_2_3 = 291320252u;
        public const uint PROFILE_ROCS_1_2_4 = 274542633u;
        public const uint PROFILE_ROCS_1_2_6 = 240987395u;
        public const uint PROFILE_ROCS_1_2_7 = 224209776u;
        public const uint PROFILE_ROCS_1_2_8 = 475874061u;
        public const uint PROFILE_ROCS_1_3_0 = 2910900622u;
        public const uint PROFILE_ROCS_1_3_1 = 2927678241u;
        public const uint PROFILE_ROCS_1_3_10 = 3318498243u;
        public const uint PROFILE_ROCS_1_3_11 = 3301720624u;
        public const uint PROFILE_ROCS_1_3_2 = 2877345384u;
        public const uint PROFILE_ROCS_1_3_3 = 2894123003u;
        public const uint PROFILE_ROCS_1_3_4 = 2978011098u;
        public const uint PROFILE_ROCS_1_3_5 = 2994788717u;
        public const uint PROFILE_ROCS_1_3_6 = 2944455860u;
        public const uint PROFILE_ROCS_1_3_7 = 2961233479u;
        public const uint PROFILE_ROCS_1_3_8 = 2776679670u;
        public const uint PROFILE_ROCS_1_3_9 = 2793457289u;
        public const uint PROFILE_WEBOTS_0_0_1 = 2437704512u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799u;
        public const uint WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350u;
        public const uint WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106u;
        public const uint WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324u;
        public const int CONST_FOURIER_FSMSTATE_PASSIVE = 0;
        public const int CONST_FOURIER_FSMSTATE_PD_STAND = 1;
        public const int CONST_FOURIER_FSMSTATE_WALK = 2;
        public const int CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10;
        public const int CONST_FOURIER_UPPERBODYMODE_IDLE = 0;
        public const int CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1;
        public const int CONST_FOURIER_HANDSIDE_LEFT = 0;
        public const int CONST_FOURIER_HANDSIDE_RIGHT = 1;
        public const int CONST_FOURIER_CONTROLMODE_TORQUE = 0;
        public const int CONST_FOURIER_CONTROLMODE_VELOCITY = 1;
        public const int CONST_FOURIER_CONTROLMODE_POSITION = 2;
        public const int CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3;
        public const int CONST_FOURIER_AURORASTATUS_OK = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fourier_command_result")]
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
        public const int FOURIER_FSM_PASSIVE = 0;
        public const int FOURIER_FSM_STAND_UP = 1;
        public const int FOURIER_FSM_WALK = 2;
        public const int FOURIER_FSM_RL_CONTROL = 10;
        public const int FOURIER_PD_LOW_LEVEL = 1;
        public const int FOURIER_HAND_LEFT = 0;
        public const int FOURIER_HAND_RIGHT = 1;
        public const int FOURIER_UPPER_ACTIVE = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class FourierFsmStateCmd {
        public const int Magic = 1464995073;
        public int FsmStateCode;
        public int UpperModeCode;
        public int VxCmdMmS;
        public int VyawMradS;
        public int SafetyStandBit;
        public static FourierFsmStateCmd Sample() {
            FourierFsmStateCmd r = new FourierFsmStateCmd();
            r.FsmStateCode = 2;
            r.UpperModeCode = 1;
            r.VxCmdMmS = 500;
            r.VyawMradS = 0;
            r.SafetyStandBit = 1;
            return r;
        }
        public bool Validate() {
            if (FsmStateCode < 0 || FsmStateCode > 12) return false;
            if (UpperModeCode < 0 || UpperModeCode > 4) return false;
            if (VxCmdMmS < -1500 || VxCmdMmS > 2000) return false;
            if (VyawMradS < -1500 || VyawMradS > 1500) return false;
            if (SafetyStandBit < 0 || SafetyStandBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, FsmStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, UpperModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, VxCmdMmS);
            DomainSpec.WriteI32Le(outBuf, 16, VyawMradS);
            DomainSpec.WriteI32Le(outBuf, 20, SafetyStandBit);
            return 24;
        }
        public static FourierFsmStateCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FourierFsmStateCmd r = new FourierFsmStateCmd();
            r.FsmStateCode = DomainSpec.ReadI32Le(data, 4);
            r.UpperModeCode = DomainSpec.ReadI32Le(data, 8);
            r.VxCmdMmS = DomainSpec.ReadI32Le(data, 12);
            r.VyawMradS = DomainSpec.ReadI32Le(data, 16);
            r.SafetyStandBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FourierWholeBodyPdCmd {
        public const int Magic = 1464995074;
        public int BodySegmentCode;
        public int JointIndex;
        public int QDesMrad;
        public int DqDesMradS;
        public int KpGainMilli;
        public static FourierWholeBodyPdCmd Sample() {
            FourierWholeBodyPdCmd r = new FourierWholeBodyPdCmd();
            r.BodySegmentCode = 0;
            r.JointIndex = 5;
            r.QDesMrad = 250;
            r.DqDesMradS = 400;
            r.KpGainMilli = 120000;
            return r;
        }
        public bool Validate() {
            if (BodySegmentCode < 0 || BodySegmentCode > 4) return false;
            if (JointIndex < 0 || JointIndex > 31) return false;
            if (QDesMrad < -3142 || QDesMrad > 3142) return false;
            if (DqDesMradS < -8000 || DqDesMradS > 8000) return false;
            if (KpGainMilli < 0 || KpGainMilli > 600000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, BodySegmentCode);
            DomainSpec.WriteI32Le(outBuf, 8, JointIndex);
            DomainSpec.WriteI32Le(outBuf, 12, QDesMrad);
            DomainSpec.WriteI32Le(outBuf, 16, DqDesMradS);
            DomainSpec.WriteI32Le(outBuf, 20, KpGainMilli);
            return 24;
        }
        public static FourierWholeBodyPdCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FourierWholeBodyPdCmd r = new FourierWholeBodyPdCmd();
            r.BodySegmentCode = DomainSpec.ReadI32Le(data, 4);
            r.JointIndex = DomainSpec.ReadI32Le(data, 8);
            r.QDesMrad = DomainSpec.ReadI32Le(data, 12);
            r.DqDesMradS = DomainSpec.ReadI32Le(data, 16);
            r.KpGainMilli = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FourierDexHandCmd {
        public const int Magic = 1464995075;
        public int HandSideCode;
        public int FingerIdx;
        public int AnglePermille;
        public int ForceCapMn;
        public int SpeedPermille;
        public static FourierDexHandCmd Sample() {
            FourierDexHandCmd r = new FourierDexHandCmd();
            r.HandSideCode = 1;
            r.FingerIdx = 0;
            r.AnglePermille = 650;
            r.ForceCapMn = 6000;
            r.SpeedPermille = 500;
            return r;
        }
        public bool Validate() {
            if (HandSideCode < 0 || HandSideCode > 1) return false;
            if (FingerIdx < 0 || FingerIdx > 5) return false;
            if (AnglePermille < 0 || AnglePermille > 1000) return false;
            if (ForceCapMn < 200 || ForceCapMn > 20000) return false;
            if (SpeedPermille < 10 || SpeedPermille > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, HandSideCode);
            DomainSpec.WriteI32Le(outBuf, 8, FingerIdx);
            DomainSpec.WriteI32Le(outBuf, 12, AnglePermille);
            DomainSpec.WriteI32Le(outBuf, 16, ForceCapMn);
            DomainSpec.WriteI32Le(outBuf, 20, SpeedPermille);
            return 24;
        }
        public static FourierDexHandCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FourierDexHandCmd r = new FourierDexHandCmd();
            r.HandSideCode = DomainSpec.ReadI32Le(data, 4);
            r.FingerIdx = DomainSpec.ReadI32Le(data, 8);
            r.AnglePermille = DomainSpec.ReadI32Le(data, 12);
            r.ForceCapMn = DomainSpec.ReadI32Le(data, 16);
            r.SpeedPermille = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FourierAuroraTelemetry {
        public const int Magic = 1464995076;
        public int FsmStateCode;
        public int BaseVxMmS;
        public int JointQMrad;
        public int ImuPitchMrad;
        public int BattSocPct;
        public static FourierAuroraTelemetry Sample() {
            FourierAuroraTelemetry r = new FourierAuroraTelemetry();
            r.FsmStateCode = 2;
            r.BaseVxMmS = 495;
            r.JointQMrad = 248;
            r.ImuPitchMrad = 15;
            r.BattSocPct = 91;
            return r;
        }
        public bool Validate() {
            if (FsmStateCode < 0 || FsmStateCode > 12) return false;
            if (BaseVxMmS < -2000 || BaseVxMmS > 2500) return false;
            if (JointQMrad < -3142 || JointQMrad > 3142) return false;
            if (ImuPitchMrad < -1570 || ImuPitchMrad > 1570) return false;
            if (BattSocPct < 0 || BattSocPct > 100) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, FsmStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, BaseVxMmS);
            DomainSpec.WriteI32Le(outBuf, 12, JointQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, ImuPitchMrad);
            DomainSpec.WriteI32Le(outBuf, 20, BattSocPct);
            return 24;
        }
        public static FourierAuroraTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FourierAuroraTelemetry r = new FourierAuroraTelemetry();
            r.FsmStateCode = DomainSpec.ReadI32Le(data, 4);
            r.BaseVxMmS = DomainSpec.ReadI32Le(data, 8);
            r.JointQMrad = DomainSpec.ReadI32Le(data, 12);
            r.ImuPitchMrad = DomainSpec.ReadI32Le(data, 16);
            r.BattSocPct = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FourierFsmLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FourierFsmLifecycleClient(RobotClient client) { Client = client; }
        public uint SetAuroraFsmState(FourierFsmStateCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FourierWholeBodyPdClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FourierWholeBodyPdClient(RobotClient client) { Client = client; }
        public uint SetJointPdCommand(FourierWholeBodyPdCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FourierDexHandClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FourierDexHandClient(RobotClient client) { Client = client; }
        public uint SetDexHandFingers(FourierDexHandCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FourierAuroraTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FourierAuroraTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeAuroraState(FourierAuroraTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",fourier_aurora,lcm_wire,";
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
