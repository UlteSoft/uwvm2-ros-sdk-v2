using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[3];
        public float X;
        public float Y;
        public float Z;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.X = 12.5f;
            rec.Y = -2.75f;
            rec.Z = 0.5f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.X = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.Y = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[2])) return null;
            rec.Z = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.X);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 4 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Y);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 8 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Z);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.abb.v1";
        public const uint DefaultVersion = 1280u;
        public const uint DefaultProfileId = 66756009u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 2;
        public const int WireTypeCount = 3;
        public const int OfficialRecordCount = 139;
        public const int OfficialConstantCount = 127;
        public const int RouteCount = 6;
        public const int RouteSampleCount = 6;
        public const int FeedbackRouteCount = 2;
        public const int CommandRouteCount = 4;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 286;
        public const uint PROFILE_ABB_ROBOT_DRIVER_0_5_0 = 66756009u;
        public const uint PROFILE_ABB_ROS2_1_0_0 = 1147717684u;
        public const uint WIRE_TYPE_ABB_RAPID_MSGS_POS = 1u;
        public const uint WIRE_TYPE_ABB_RAPID_MSGS_ORIENT = 2u;
        public const uint WIRE_TYPE_ABB_RAPID_MSGS_POSE = 3u;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED = 1;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR = 2;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED = 3;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING = 4;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED = 1;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON = 2;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF = 3;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED = 1;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED = 2;
        public const int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING = 3;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN = 1;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE = 2;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE = 3;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE = 4;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE = 5;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN = 1;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE = 2;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT = 3;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE = 4;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP = 5;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM = 6;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM = 7;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN = 1;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE = 2;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE = 3;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE = 4;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO = 5;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN = 6;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT = 7;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 = 8;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 = 9;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 = 10;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 = 11;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 = 12;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 = 13;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 = 14;
        public const int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 = 15;
        public const int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN = 1;
        public const int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY = 2;
        public const int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED = 3;
        public const int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED = 4;
        public const int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED = 5;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS = "";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS = 1;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED = 2;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY = "Server is busy";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY = 1001;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME = "Filename is empty";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME = 2001;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME = "Signal name is empty";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME = 2002;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME = "RAPID task name is empty";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME = 2003;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME = "RAPID module name is empty";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME = 2004;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME = "RAPID symbol name is empty";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME = 2005;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE = "Robot controller is not in AUTO mode";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE = 3001;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF = "Motors are off";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF = 3002;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON = "Motors are on";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON = 3003;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED = "RAPID has not been stopped";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED = 3004;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING = "RAPID is not running";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING = 3005;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING = "No runtime states received for any StateMachine Add-In instance";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING = 4001;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK = "RAPID task not found among known StateMachine Add-In instances";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK = 4002;
        public const string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED = "StateMachine Add-In instance has not been initialized";
        public const int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED = 4003;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE = 1;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT = 2;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT = 3;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE = 4;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED = 0;
        public const int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED = 1;
        public const int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN = 1;
        public const int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY = 2;
        public const int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED = 3;
        public const int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED = 4;
        public const int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED = 5;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION = 3;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION = 4;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING = 3;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 = 3;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING = 3;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN = 2;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL = 3;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE = 0;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING = 1;
        public const int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED = 2;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,";
                case 1: return ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,";
                case 2: return ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/abb/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/abb/publish,/abb/call,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_abb_command_result")]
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
        public const int ABB_RWS_OPMODE_INIT = 0;
        public const int ABB_RWS_OPMODE_AUTO = 1;
        public const int ABB_RWS_OPMODE_MANUAL_REDUCED = 2;
        public const int ABB_EGM_STATE_STOPPED = 0;
        public const int ABB_EGM_STATE_RUNNING = 2;
        public const int ABB_MOTORS_OFF = 0;
        public const int ABB_MOTORS_ON = 1;
        public const int ABB_RAPID_EXEC_RUNNING = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class AbbRwsStateCmd {
        public const int Magic = 1464992001;
        public int OpModeCode;
        public int MotorsState;
        public int RapidExecFlag;
        public int SmAddinState;
        public int MechUnitIdx;
        public static AbbRwsStateCmd Sample() {
            AbbRwsStateCmd r = new AbbRwsStateCmd();
            r.OpModeCode = 1;
            r.MotorsState = 1;
            r.RapidExecFlag = 1;
            r.SmAddinState = 2;
            r.MechUnitIdx = 0;
            return r;
        }
        public bool Validate() {
            if (OpModeCode < 0 || OpModeCode > 4) return false;
            if (MotorsState < 0 || MotorsState > 2) return false;
            if (RapidExecFlag < 0 || RapidExecFlag > 1) return false;
            if (SmAddinState < 0 || SmAddinState > 8) return false;
            if (MechUnitIdx < 0 || MechUnitIdx > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, OpModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, MotorsState);
            DomainSpec.WriteI32Le(outBuf, 12, RapidExecFlag);
            DomainSpec.WriteI32Le(outBuf, 16, SmAddinState);
            DomainSpec.WriteI32Le(outBuf, 20, MechUnitIdx);
            return 24;
        }
        public static AbbRwsStateCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AbbRwsStateCmd r = new AbbRwsStateCmd();
            r.OpModeCode = DomainSpec.ReadI32Le(data, 4);
            r.MotorsState = DomainSpec.ReadI32Le(data, 8);
            r.RapidExecFlag = DomainSpec.ReadI32Le(data, 12);
            r.SmAddinState = DomainSpec.ReadI32Le(data, 16);
            r.MechUnitIdx = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AbbEgmJointCmd {
        public const int Magic = 1464992002;
        public int EgmChannelIdx;
        public int AxisIndex;
        public int JointTargetMdeg;
        public int SpeedRefMdegS;
        public int CondMinMs;
        public static AbbEgmJointCmd Sample() {
            AbbEgmJointCmd r = new AbbEgmJointCmd();
            r.EgmChannelIdx = 0;
            r.AxisIndex = 2;
            r.JointTargetMdeg = 45000;
            r.SpeedRefMdegS = 25000;
            r.CondMinMs = 200;
            return r;
        }
        public bool Validate() {
            if (EgmChannelIdx < 0 || EgmChannelIdx > 3) return false;
            if (AxisIndex < 0 || AxisIndex > 5) return false;
            if (JointTargetMdeg < -180000 || JointTargetMdeg > 180000) return false;
            if (SpeedRefMdegS < -120000 || SpeedRefMdegS > 120000) return false;
            if (CondMinMs < 1 || CondMinMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, EgmChannelIdx);
            DomainSpec.WriteI32Le(outBuf, 8, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 12, JointTargetMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedRefMdegS);
            DomainSpec.WriteI32Le(outBuf, 20, CondMinMs);
            return 24;
        }
        public static AbbEgmJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AbbEgmJointCmd r = new AbbEgmJointCmd();
            r.EgmChannelIdx = DomainSpec.ReadI32Le(data, 4);
            r.AxisIndex = DomainSpec.ReadI32Le(data, 8);
            r.JointTargetMdeg = DomainSpec.ReadI32Le(data, 12);
            r.SpeedRefMdegS = DomainSpec.ReadI32Le(data, 16);
            r.CondMinMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AbbRapidIoCmd {
        public const int Magic = 1464992003;
        public int SignalPortIdx;
        public int DigitalOutVal;
        public int AnalogMvOut;
        public int RapidTaskIdx;
        public int SymbolTagId;
        public static AbbRapidIoCmd Sample() {
            AbbRapidIoCmd r = new AbbRapidIoCmd();
            r.SignalPortIdx = 4;
            r.DigitalOutVal = 1;
            r.AnalogMvOut = 5000;
            r.RapidTaskIdx = 0;
            r.SymbolTagId = 101;
            return r;
        }
        public bool Validate() {
            if (SignalPortIdx < 0 || SignalPortIdx > 63) return false;
            if (DigitalOutVal < 0 || DigitalOutVal > 1) return false;
            if (AnalogMvOut < -10000 || AnalogMvOut > 10000) return false;
            if (RapidTaskIdx < 0 || RapidTaskIdx > 7) return false;
            if (SymbolTagId < 1 || SymbolTagId > 99999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SignalPortIdx);
            DomainSpec.WriteI32Le(outBuf, 8, DigitalOutVal);
            DomainSpec.WriteI32Le(outBuf, 12, AnalogMvOut);
            DomainSpec.WriteI32Le(outBuf, 16, RapidTaskIdx);
            DomainSpec.WriteI32Le(outBuf, 20, SymbolTagId);
            return 24;
        }
        public static AbbRapidIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AbbRapidIoCmd r = new AbbRapidIoCmd();
            r.SignalPortIdx = DomainSpec.ReadI32Le(data, 4);
            r.DigitalOutVal = DomainSpec.ReadI32Le(data, 8);
            r.AnalogMvOut = DomainSpec.ReadI32Le(data, 12);
            r.RapidTaskIdx = DomainSpec.ReadI32Le(data, 16);
            r.SymbolTagId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AbbEgmControllerTelemetry {
        public const int Magic = 1464992004;
        public int CtrlModeCode;
        public int EgmUtilPct;
        public int AxisPosMdeg;
        public int AxisVelMdegS;
        public int MotorsOnBit;
        public static AbbEgmControllerTelemetry Sample() {
            AbbEgmControllerTelemetry r = new AbbEgmControllerTelemetry();
            r.CtrlModeCode = 1;
            r.EgmUtilPct = 73;
            r.AxisPosMdeg = 44950;
            r.AxisVelMdegS = 12000;
            r.MotorsOnBit = 1;
            return r;
        }
        public bool Validate() {
            if (CtrlModeCode < 0 || CtrlModeCode > 4) return false;
            if (EgmUtilPct < 0 || EgmUtilPct > 100) return false;
            if (AxisPosMdeg < -180000 || AxisPosMdeg > 180000) return false;
            if (AxisVelMdegS < -120000 || AxisVelMdegS > 120000) return false;
            if (MotorsOnBit < 0 || MotorsOnBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, EgmUtilPct);
            DomainSpec.WriteI32Le(outBuf, 12, AxisPosMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, AxisVelMdegS);
            DomainSpec.WriteI32Le(outBuf, 20, MotorsOnBit);
            return 24;
        }
        public static AbbEgmControllerTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            AbbEgmControllerTelemetry r = new AbbEgmControllerTelemetry();
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 4);
            r.EgmUtilPct = DomainSpec.ReadI32Le(data, 8);
            r.AxisPosMdeg = DomainSpec.ReadI32Le(data, 12);
            r.AxisVelMdegS = DomainSpec.ReadI32Le(data, 16);
            r.MotorsOnBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class AbbRwsStateMachineClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AbbRwsStateMachineClient(RobotClient client) { Client = client; }
        public uint SetAutoMotorsAndRapid(AbbRwsStateCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AbbEgmGuidanceClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AbbEgmGuidanceClient(RobotClient client) { Client = client; }
        public uint SendEgmJointReference(AbbEgmJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AbbRapidIoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AbbRapidIoClient(RobotClient client) { Client = client; }
        public uint WriteSignalAndSymbol(AbbRapidIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class AbbControllerMonitorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public AbbControllerMonitorClient(RobotClient client) { Client = client; }
        public uint MonitorControllerState(AbbEgmControllerTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nu = 0;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,";
                case 1: return ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,";
                case 2: return ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,";
                case 3: return ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,";
                case 4: return ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 5; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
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
