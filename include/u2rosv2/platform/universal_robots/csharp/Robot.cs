using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[1];
        public sbyte Status;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Status = (sbyte)(3);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Status = unchecked((sbyte)(byte)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            dst[at0] = unchecked((byte)this.Status);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.universal_robots.v1";
        public const uint DefaultVersion = 459520u;
        public const uint DefaultProfileId = 3501097133u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 3;
        public const int OfficialRecordCount = 96;
        public const int OfficialConstantCount = 114;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_UR_ROS2_7_3_0 = 3501097133u;
        public const uint WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS = 1u;
        public const uint WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE = 2u;
        public const uint WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE = 3u;
        public const string CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL = "MANUAL";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC = "AUTOMATIC";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT = "DRAFT";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL = "FINAL";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED = "STOPPED";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING = "PLAYING";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED = "PAUSED";
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER = -1;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED = 0;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY = 1;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING = 2;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF = 3;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON = 4;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE = 5;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE = 6;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING = 7;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE = 8;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL = 1;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED = 2;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP = 3;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY = 4;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP = 5;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP = 6;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP = 7;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION = 8;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT = 9;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID = 10;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE = 11;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL = 1;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED = 2;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP = 3;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY = 4;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP = 5;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP = 6;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP = 7;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION = 8;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT = 9;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID = 10;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE = 11;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP = 14;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP = 15;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP = 16;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS = 17;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP = 18;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP = 19;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP = 20;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP = 22;
        public const int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP = 23;
        public const string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER = "PROGRAMMER";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR = "OPERATOR";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE = "NONE";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED = "LOCKED";
        public const string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED = "RESTRICTED";
        public const string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER = "controller";
        public const string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE = "software";
        public const string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM = "system";
        public const int CONST_UR_MSGS_MSG_ANALOG_CURRENT = 0;
        public const int CONST_UR_MSGS_MSG_ANALOG_VOLTAGE = 1;
        public const int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT = 0;
        public const int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE = 1;
        public const int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE = 249;
        public const int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE = 253;
        public const int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE = 255;
        public const int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN = 1;
        public const int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM = 2;
        public const int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y = 3;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 = 0;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 = 1;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 = 0;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 = 1;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 = 2;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 = 3;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 = 4;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 = 5;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 = 6;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 = 7;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 = 8;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 = 9;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 = 10;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 = 11;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 = 12;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 = 13;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 = 14;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 = 15;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 = 16;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 = 17;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 = 18;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 = 19;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 = 20;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 = 21;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT = 1;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG = 2;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT = 3;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE = 4;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 = 5;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF = 0;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON = 1;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V = 0;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V = 12;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V = 24;
        public const int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V = 48;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT = 0;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL = 0;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL = -1;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS = -2;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP = -3;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED = -4;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED = 0;
        public const int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED = 1;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,";
                case 1: return ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,";
                case 2: return ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/universal_robots/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/universal_robots/call,/universal_robots/publish,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_universal_robots_command_result")]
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
        public const int DomainControlHz = 500;
        public const int UR_MODE_POWER_OFF = 3;
        public const int UR_MODE_IDLE = 5;
        public const int UR_MODE_RUNNING = 7;
        public const int UR_SAFETY_NORMAL = 1;
        public const int UR_SAFETY_PROTECTIVE_STOP = 3;
        public const int UR_PROG_STOPPED = 0;
        public const int UR_PROG_PLAYING = 1;
        public const int UR_TOOL_VOLTAGE_24V = 24;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class UrDashboardModeCmd {
        public const int Magic = 1465000449;
        public int DashboardOpCode;
        public int RobotModeTarget;
        public int SafetyResetBit;
        public int ProgramSlotId;
        public int SpeedSliderPct;
        public static UrDashboardModeCmd Sample() {
            UrDashboardModeCmd r = new UrDashboardModeCmd();
            r.DashboardOpCode = 1;
            r.RobotModeTarget = 7;
            r.SafetyResetBit = 1;
            r.ProgramSlotId = 12;
            r.SpeedSliderPct = 80;
            return r;
        }
        public bool Validate() {
            if (DashboardOpCode < 0 || DashboardOpCode > 8) return false;
            if (RobotModeTarget < 0 || RobotModeTarget > 8) return false;
            if (SafetyResetBit < 0 || SafetyResetBit > 1) return false;
            if (ProgramSlotId < 0 || ProgramSlotId > 1024) return false;
            if (SpeedSliderPct < 1 || SpeedSliderPct > 100) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, DashboardOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, RobotModeTarget);
            DomainSpec.WriteI32Le(outBuf, 12, SafetyResetBit);
            DomainSpec.WriteI32Le(outBuf, 16, ProgramSlotId);
            DomainSpec.WriteI32Le(outBuf, 20, SpeedSliderPct);
            return 24;
        }
        public static UrDashboardModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UrDashboardModeCmd r = new UrDashboardModeCmd();
            r.DashboardOpCode = DomainSpec.ReadI32Le(data, 4);
            r.RobotModeTarget = DomainSpec.ReadI32Le(data, 8);
            r.SafetyResetBit = DomainSpec.ReadI32Le(data, 12);
            r.ProgramSlotId = DomainSpec.ReadI32Le(data, 16);
            r.SpeedSliderPct = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UrRtdeServoJCmd {
        public const int Magic = 1465000450;
        public int AxisIndex;
        public int QDesMrad;
        public int DqDesMradS;
        public int LookaheadMs;
        public int GainP;
        public static UrRtdeServoJCmd Sample() {
            UrRtdeServoJCmd r = new UrRtdeServoJCmd();
            r.AxisIndex = 2;
            r.QDesMrad = 1570;
            r.DqDesMradS = 900;
            r.LookaheadMs = 100;
            r.GainP = 300;
            return r;
        }
        public bool Validate() {
            if (AxisIndex < 0 || AxisIndex > 5) return false;
            if (QDesMrad < -6283 || QDesMrad > 6283) return false;
            if (DqDesMradS < -3300 || DqDesMradS > 3300) return false;
            if (LookaheadMs < 30 || LookaheadMs > 200) return false;
            if (GainP < 100 || GainP > 2000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 8, QDesMrad);
            DomainSpec.WriteI32Le(outBuf, 12, DqDesMradS);
            DomainSpec.WriteI32Le(outBuf, 16, LookaheadMs);
            DomainSpec.WriteI32Le(outBuf, 20, GainP);
            return 24;
        }
        public static UrRtdeServoJCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UrRtdeServoJCmd r = new UrRtdeServoJCmd();
            r.AxisIndex = DomainSpec.ReadI32Le(data, 4);
            r.QDesMrad = DomainSpec.ReadI32Le(data, 8);
            r.DqDesMradS = DomainSpec.ReadI32Le(data, 12);
            r.LookaheadMs = DomainSpec.ReadI32Le(data, 16);
            r.GainP = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UrToolIoPayloadCmd {
        public const int Magic = 1465000451;
        public int ToolVoltageV;
        public int DoutPinIdx;
        public int DoutLevelBit;
        public int PayloadMassG;
        public int AoutPermille;
        public static UrToolIoPayloadCmd Sample() {
            UrToolIoPayloadCmd r = new UrToolIoPayloadCmd();
            r.ToolVoltageV = 24;
            r.DoutPinIdx = 2;
            r.DoutLevelBit = 1;
            r.PayloadMassG = 1250;
            r.AoutPermille = 500;
            return r;
        }
        public bool Validate() {
            if (ToolVoltageV < 0 || ToolVoltageV > 24) return false;
            if (DoutPinIdx < 0 || DoutPinIdx > 17) return false;
            if (DoutLevelBit < 0 || DoutLevelBit > 1) return false;
            if (PayloadMassG < 0 || PayloadMassG > 20000) return false;
            if (AoutPermille < 0 || AoutPermille > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ToolVoltageV);
            DomainSpec.WriteI32Le(outBuf, 8, DoutPinIdx);
            DomainSpec.WriteI32Le(outBuf, 12, DoutLevelBit);
            DomainSpec.WriteI32Le(outBuf, 16, PayloadMassG);
            DomainSpec.WriteI32Le(outBuf, 20, AoutPermille);
            return 24;
        }
        public static UrToolIoPayloadCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UrToolIoPayloadCmd r = new UrToolIoPayloadCmd();
            r.ToolVoltageV = DomainSpec.ReadI32Le(data, 4);
            r.DoutPinIdx = DomainSpec.ReadI32Le(data, 8);
            r.DoutLevelBit = DomainSpec.ReadI32Le(data, 12);
            r.PayloadMassG = DomainSpec.ReadI32Le(data, 16);
            r.AoutPermille = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UrRtdeReceiveTelemetry {
        public const int Magic = 1465000452;
        public int RobotModeCode;
        public int SafetyModeCode;
        public int ProgramRunning;
        public int ActualQMrad;
        public int SpeedScalingPct;
        public static UrRtdeReceiveTelemetry Sample() {
            UrRtdeReceiveTelemetry r = new UrRtdeReceiveTelemetry();
            r.RobotModeCode = 7;
            r.SafetyModeCode = 1;
            r.ProgramRunning = 1;
            r.ActualQMrad = 1569;
            r.SpeedScalingPct = 80;
            return r;
        }
        public bool Validate() {
            if (RobotModeCode < 0 || RobotModeCode > 8) return false;
            if (SafetyModeCode < 1 || SafetyModeCode > 11) return false;
            if (ProgramRunning < 0 || ProgramRunning > 1) return false;
            if (ActualQMrad < -6283 || ActualQMrad > 6283) return false;
            if (SpeedScalingPct < 0 || SpeedScalingPct > 100) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, SafetyModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, ProgramRunning);
            DomainSpec.WriteI32Le(outBuf, 16, ActualQMrad);
            DomainSpec.WriteI32Le(outBuf, 20, SpeedScalingPct);
            return 24;
        }
        public static UrRtdeReceiveTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            UrRtdeReceiveTelemetry r = new UrRtdeReceiveTelemetry();
            r.RobotModeCode = DomainSpec.ReadI32Le(data, 4);
            r.SafetyModeCode = DomainSpec.ReadI32Le(data, 8);
            r.ProgramRunning = DomainSpec.ReadI32Le(data, 12);
            r.ActualQMrad = DomainSpec.ReadI32Le(data, 16);
            r.SpeedScalingPct = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class UrDashboardClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UrDashboardClient(RobotClient client) { Client = client; }
        public uint PowerOnAndReleaseBrakes(UrDashboardModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UrRtdeControlClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UrRtdeControlClient(RobotClient client) { Client = client; }
        public uint SendRtdeServoJ(UrRtdeServoJCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UrToolIoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UrToolIoClient(RobotClient client) { Client = client; }
        public uint SetToolVoltageAndPayload(UrToolIoPayloadCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class UrRtdeReceiveClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public UrRtdeReceiveClient(RobotClient client) { Client = client; }
        public uint ReadRtdeAndSafetyStatus(UrRtdeReceiveTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",ur_dashboard_msgs,ur_msgs,";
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
