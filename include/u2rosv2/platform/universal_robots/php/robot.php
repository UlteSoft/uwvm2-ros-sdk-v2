<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1";
    public const DEFAULT_VERSION = 459520;
    public const DEFAULT_PROFILE_ID = 3501097133;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 1;
    public const WIRE_TYPE_COUNT = 3;
    public const OFFICIAL_RECORD_COUNT = 96;
    public const OFFICIAL_CONSTANT_COUNT = 114;
    public const ROUTE_COUNT = 3;
    public const ROUTE_SAMPLE_COUNT = 3;
    public const FEEDBACK_ROUTE_COUNT = 1;
    public const COMMAND_ROUTE_COUNT = 2;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "universal_robots.version", "universal_robots.profile", "universal_robots.wire.decode", "universal_robots.wire.encode",
        "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result"
    ];
    public const PROFILES = [
        "PROFILE_UR_ROS2_7_3_0" => 3501097133
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS" => 1, "WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE" => 2, "WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE" => 3
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL" => "MANUAL", "CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC" => "AUTOMATIC", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT" => "DRAFT", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL" => "FINAL",
        "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED" => "STOPPED", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING" => "PLAYING", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED" => "PAUSED", "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER" => -1,
        "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED" => 0, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING" => 2, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF" => 3,
        "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE" => 6, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING" => 7,
        "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED" => 2, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP" => 3,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP" => 6, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP" => 7,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT" => 9, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID" => 10, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE" => 11,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP" => 12, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP" => 13, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED" => 2,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP" => 3, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP" => 6,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP" => 7, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT" => 9, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID" => 10,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE" => 11, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP" => 12, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP" => 13, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP" => 14,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP" => 15, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP" => 16, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS" => 17, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP" => 18,
        "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP" => 19, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP" => 20, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP" => 22, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP" => 23,
        "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER" => "PROGRAMMER", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR" => "OPERATOR", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE" => "NONE", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED" => "LOCKED",
        "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED" => "RESTRICTED", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER" => "controller", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE" => "software", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM" => "system",
        "CONST_UR_MSGS_MSG_ANALOG_CURRENT" => 0, "CONST_UR_MSGS_MSG_ANALOG_VOLTAGE" => 1, "CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT" => 0, "CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE" => 1,
        "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE" => 249, "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE" => 253, "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE" => 255, "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN" => 1,
        "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM" => 2, "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y" => 3, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1" => 1,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2" => 2, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3" => 3,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4" => 4, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5" => 5, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6" => 6, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7" => 7,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0" => 8, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1" => 9, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2" => 10, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3" => 11,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4" => 12, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5" => 13, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6" => 14, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7" => 15,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0" => 16, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1" => 17, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0" => 18, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1" => 19,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2" => 20, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3" => 21, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG" => 2,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT" => 3, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE" => 4, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2" => 5, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF" => 0,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V" => 12, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V" => 24,
        "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V" => 48, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL" => -1,
        "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS" => -2, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED" => -4, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED" => 1
    ];
    public const OFFICIAL_RECORDS = [
        "ur_dashboard_msgs/msg/OperationalMode", "ur_dashboard_msgs/msg/ProgramInformation", "ur_dashboard_msgs/msg/ProgramState", "ur_dashboard_msgs/msg/RobotMode",
        "ur_dashboard_msgs/msg/SafetyMode", "ur_dashboard_msgs/msg/SafetyStatus", "ur_dashboard_msgs/msg/UserRole", "ur_dashboard_msgs/msg/VersionInformation",
        "ur_dashboard_msgs/srv/AddToLog_Request", "ur_dashboard_msgs/srv/AddToLog_Response", "ur_dashboard_msgs/srv/DownloadProgram_Request", "ur_dashboard_msgs/srv/DownloadProgram_Response",
        "ur_dashboard_msgs/srv/DownloadSupportFile_Request", "ur_dashboard_msgs/srv/DownloadSupportFile_Response", "ur_dashboard_msgs/srv/GenerateFlightReport_Request", "ur_dashboard_msgs/srv/GenerateFlightReport_Response",
        "ur_dashboard_msgs/srv/GenerateSupportFile_Request", "ur_dashboard_msgs/srv/GenerateSupportFile_Response", "ur_dashboard_msgs/srv/GetLoadedProgram_Request", "ur_dashboard_msgs/srv/GetLoadedProgram_Response",
        "ur_dashboard_msgs/srv/GetOperationalMode_Request", "ur_dashboard_msgs/srv/GetOperationalMode_Response", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response",
        "ur_dashboard_msgs/srv/GetProgramState_Request", "ur_dashboard_msgs/srv/GetProgramState_Response", "ur_dashboard_msgs/srv/GetPrograms_Request", "ur_dashboard_msgs/srv/GetPrograms_Response",
        "ur_dashboard_msgs/srv/GetRobotMode_Request", "ur_dashboard_msgs/srv/GetRobotMode_Response", "ur_dashboard_msgs/srv/GetRobotModel_Request", "ur_dashboard_msgs/srv/GetRobotModel_Response",
        "ur_dashboard_msgs/srv/GetSafetyMode_Request", "ur_dashboard_msgs/srv/GetSafetyMode_Response", "ur_dashboard_msgs/srv/GetSafetyStatus_Request", "ur_dashboard_msgs/srv/GetSafetyStatus_Response",
        "ur_dashboard_msgs/srv/GetSerialNumber_Request", "ur_dashboard_msgs/srv/GetSerialNumber_Response", "ur_dashboard_msgs/srv/GetUserRole_Request", "ur_dashboard_msgs/srv/GetUserRole_Response",
        "ur_dashboard_msgs/srv/IsInRemoteControl_Request", "ur_dashboard_msgs/srv/IsInRemoteControl_Response", "ur_dashboard_msgs/srv/IsProgramRunning_Request", "ur_dashboard_msgs/srv/IsProgramRunning_Response",
        "ur_dashboard_msgs/srv/IsProgramSaved_Request", "ur_dashboard_msgs/srv/IsProgramSaved_Response", "ur_dashboard_msgs/srv/Load_Request", "ur_dashboard_msgs/srv/Load_Response",
        "ur_dashboard_msgs/srv/Popup_Request", "ur_dashboard_msgs/srv/Popup_Response", "ur_dashboard_msgs/srv/RawRequest_Request", "ur_dashboard_msgs/srv/RawRequest_Response",
        "ur_dashboard_msgs/srv/SetOperationalMode_Request", "ur_dashboard_msgs/srv/SetOperationalMode_Response", "ur_dashboard_msgs/srv/SetUserRole_Request", "ur_dashboard_msgs/srv/SetUserRole_Response",
        "ur_dashboard_msgs/srv/UploadProgram_Request", "ur_dashboard_msgs/srv/UploadProgram_Response", "ur_dashboard_msgs/action/SetMode_Goal", "ur_dashboard_msgs/action/SetMode_Result",
        "ur_dashboard_msgs/action/SetMode_Feedback", "ur_msgs/msg/Analog", "ur_msgs/msg/Digital", "ur_msgs/msg/FrictionModelParameters",
        "ur_msgs/msg/IOStates", "ur_msgs/msg/MasterboardDataMsg", "ur_msgs/msg/RobotModeDataMsg", "ur_msgs/msg/RobotStateRTMsg",
        "ur_msgs/msg/ToolDataMsg", "ur_msgs/msg/ToolDataT1Msg", "ur_msgs/msg/ToolDataT2Msg", "ur_msgs/srv/GetRobotSoftwareVersion_Request",
        "ur_msgs/srv/GetRobotSoftwareVersion_Response", "ur_msgs/srv/SetAnalogOutput_Request", "ur_msgs/srv/SetAnalogOutput_Response", "ur_msgs/srv/SetForceMode_Request",
        "ur_msgs/srv/SetForceMode_Response", "ur_msgs/srv/SetFrictionModelParameters_Request", "ur_msgs/srv/SetFrictionModelParameters_Response", "ur_msgs/srv/SetGravity_Request",
        "ur_msgs/srv/SetGravity_Response", "ur_msgs/srv/SetIO_Request", "ur_msgs/srv/SetIO_Response", "ur_msgs/srv/SetPayload_Request",
        "ur_msgs/srv/SetPayload_Response", "ur_msgs/srv/SetSpeedSliderFraction_Request", "ur_msgs/srv/SetSpeedSliderFraction_Response", "ur_msgs/action/FollowJointTrajectoryUntil_Goal",
        "ur_msgs/action/FollowJointTrajectoryUntil_Result", "ur_msgs/action/FollowJointTrajectoryUntil_Feedback", "ur_msgs/action/SendScript_Goal", "ur_msgs/action/SendScript_Result",
        "ur_msgs/action/SendScript_Feedback", "ur_msgs/action/ToolContact_Goal", "ur_msgs/action/ToolContact_Result", "ur_msgs/action/ToolContact_Feedback"
    ];
    public const ROUTES = [
        "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/universal_robots/read" => 'feedback',
        "/universal_robots/call" => 'command',
        "/universal_robots/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "ur_dashboard_msgs/msg/OperationalMode" => true, "ur_dashboard_msgs/msg/ProgramInformation" => true, "ur_dashboard_msgs/msg/ProgramState" => true, "ur_dashboard_msgs/msg/RobotMode" => true,
        "ur_dashboard_msgs/msg/SafetyMode" => true, "ur_dashboard_msgs/msg/SafetyStatus" => true, "ur_dashboard_msgs/msg/UserRole" => true, "ur_dashboard_msgs/msg/VersionInformation" => true,
        "ur_dashboard_msgs/srv/AddToLog_Request" => true, "ur_dashboard_msgs/srv/AddToLog_Response" => true, "ur_dashboard_msgs/srv/DownloadProgram_Request" => true, "ur_dashboard_msgs/srv/DownloadProgram_Response" => true,
        "ur_dashboard_msgs/srv/DownloadSupportFile_Request" => true, "ur_dashboard_msgs/srv/DownloadSupportFile_Response" => true, "ur_dashboard_msgs/srv/GenerateFlightReport_Request" => true, "ur_dashboard_msgs/srv/GenerateFlightReport_Response" => true,
        "ur_dashboard_msgs/srv/GenerateSupportFile_Request" => true, "ur_dashboard_msgs/srv/GenerateSupportFile_Response" => true, "ur_dashboard_msgs/srv/GetLoadedProgram_Request" => true, "ur_dashboard_msgs/srv/GetLoadedProgram_Response" => true,
        "ur_dashboard_msgs/srv/GetOperationalMode_Request" => true, "ur_dashboard_msgs/srv/GetOperationalMode_Response" => true, "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request" => true, "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response" => true,
        "ur_dashboard_msgs/srv/GetProgramState_Request" => true, "ur_dashboard_msgs/srv/GetProgramState_Response" => true, "ur_dashboard_msgs/srv/GetPrograms_Request" => true, "ur_dashboard_msgs/srv/GetPrograms_Response" => true,
        "ur_dashboard_msgs/srv/GetRobotMode_Request" => true, "ur_dashboard_msgs/srv/GetRobotMode_Response" => true, "ur_dashboard_msgs/srv/GetRobotModel_Request" => true, "ur_dashboard_msgs/srv/GetRobotModel_Response" => true,
        "ur_dashboard_msgs/srv/GetSafetyMode_Request" => true, "ur_dashboard_msgs/srv/GetSafetyMode_Response" => true, "ur_dashboard_msgs/srv/GetSafetyStatus_Request" => true, "ur_dashboard_msgs/srv/GetSafetyStatus_Response" => true,
        "ur_dashboard_msgs/srv/GetSerialNumber_Request" => true, "ur_dashboard_msgs/srv/GetSerialNumber_Response" => true, "ur_dashboard_msgs/srv/GetUserRole_Request" => true, "ur_dashboard_msgs/srv/GetUserRole_Response" => true,
        "ur_dashboard_msgs/srv/IsInRemoteControl_Request" => true, "ur_dashboard_msgs/srv/IsInRemoteControl_Response" => true, "ur_dashboard_msgs/srv/IsProgramRunning_Request" => true, "ur_dashboard_msgs/srv/IsProgramRunning_Response" => true,
        "ur_dashboard_msgs/srv/IsProgramSaved_Request" => true, "ur_dashboard_msgs/srv/IsProgramSaved_Response" => true, "ur_dashboard_msgs/srv/Load_Request" => true, "ur_dashboard_msgs/srv/Load_Response" => true,
        "ur_dashboard_msgs/srv/Popup_Request" => true, "ur_dashboard_msgs/srv/Popup_Response" => true, "ur_dashboard_msgs/srv/RawRequest_Request" => true, "ur_dashboard_msgs/srv/RawRequest_Response" => true,
        "ur_dashboard_msgs/srv/SetOperationalMode_Request" => true, "ur_dashboard_msgs/srv/SetOperationalMode_Response" => true, "ur_dashboard_msgs/srv/SetUserRole_Request" => true, "ur_dashboard_msgs/srv/SetUserRole_Response" => true,
        "ur_dashboard_msgs/srv/UploadProgram_Request" => true, "ur_dashboard_msgs/srv/UploadProgram_Response" => true, "ur_dashboard_msgs/action/SetMode_Goal" => true, "ur_dashboard_msgs/action/SetMode_Result" => true,
        "ur_dashboard_msgs/action/SetMode_Feedback" => true, "ur_msgs/msg/Analog" => true, "ur_msgs/msg/Digital" => true, "ur_msgs/msg/FrictionModelParameters" => true,
        "ur_msgs/msg/IOStates" => true, "ur_msgs/msg/MasterboardDataMsg" => true, "ur_msgs/msg/RobotModeDataMsg" => true, "ur_msgs/msg/RobotStateRTMsg" => true,
        "ur_msgs/msg/ToolDataMsg" => true, "ur_msgs/msg/ToolDataT1Msg" => true, "ur_msgs/msg/ToolDataT2Msg" => true, "ur_msgs/srv/GetRobotSoftwareVersion_Request" => true,
        "ur_msgs/srv/GetRobotSoftwareVersion_Response" => true, "ur_msgs/srv/SetAnalogOutput_Request" => true, "ur_msgs/srv/SetAnalogOutput_Response" => true, "ur_msgs/srv/SetForceMode_Request" => true,
        "ur_msgs/srv/SetForceMode_Response" => true, "ur_msgs/srv/SetFrictionModelParameters_Request" => true, "ur_msgs/srv/SetFrictionModelParameters_Response" => true, "ur_msgs/srv/SetGravity_Request" => true,
        "ur_msgs/srv/SetGravity_Response" => true, "ur_msgs/srv/SetIO_Request" => true, "ur_msgs/srv/SetIO_Response" => true, "ur_msgs/srv/SetPayload_Request" => true,
        "ur_msgs/srv/SetPayload_Response" => true, "ur_msgs/srv/SetSpeedSliderFraction_Request" => true, "ur_msgs/srv/SetSpeedSliderFraction_Response" => true, "ur_msgs/action/FollowJointTrajectoryUntil_Goal" => true,
        "ur_msgs/action/FollowJointTrajectoryUntil_Result" => true, "ur_msgs/action/FollowJointTrajectoryUntil_Feedback" => true, "ur_msgs/action/SendScript_Goal" => true, "ur_msgs/action/SendScript_Result" => true,
        "ur_msgs/action/SendScript_Feedback" => true, "ur_msgs/action/ToolContact_Goal" => true, "ur_msgs/action/ToolContact_Result" => true, "ur_msgs/action/ToolContact_Feedback" => true
    ];
    private const ROUTE_SET = [
        "/universal_robots/read" => true, "/universal_robots/call" => true, "/universal_robots/publish" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 1, 0, 0, 3];
    private const RECORD_FIELDS = [
        ["name" => "status", "num" => 0, "idx" => 0, "off" => 4, "w" => 1, "big" => false, "sample" => [3]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("universal_robots.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("universal_robots.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("universal_robots.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("universal_robots.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("universal_robots.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("universal_robots.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("universal_robots.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("universal_robots.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 500;
    public const UR_MODE_POWER_OFF = 3;
    public const UR_MODE_IDLE = 5;
    public const UR_MODE_RUNNING = 7;
    public const UR_SAFETY_NORMAL = 1;
    public const UR_SAFETY_PROTECTIVE_STOP = 3;
    public const UR_PROG_STOPPED = 0;
    public const UR_PROG_PLAYING = 1;
    public const UR_TOOL_VOLTAGE_24V = 24;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 6;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "RTDEControlInterface::moveJ" => true,
        "RTDEControlInterface::moveL" => true,
        "RTDEControlInterface::servoJ" => true,
        "RTDEControlInterface::speedJ" => true,
        "RTDEControlInterface::stopJ" => true,
        "RTDEControlInterface::setPayload" => true,
        "RTDEControlInterface::zeroFtSensor" => true,
        "RTDEReceiveInterface::getActualQ" => true,
        "RTDEReceiveInterface::getRobotMode" => true,
        "RTDEReceiveInterface::getSafetyMode" => true,
        "DashboardClient::powerOn" => true,
        "DashboardClient::brakeRelease" => true,
        "DashboardClient::play" => true,
        "DashboardClient::stop" => true,
        "DashboardClient::unlockProtectiveStop" => true,
        "RTDEIOInterface::setStandardDigitalOut" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "ur_dashboard_msgs" => true,
        "ur_msgs" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
            115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
            105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
            81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
            232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
            0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
            100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
            0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
            34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
            32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
            108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
            0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class UrDashboardModeCmd {
    public const MAGIC = 1465000449;
    public int $dashboardOpCode;
    public int $robotModeTarget;
    public int $safetyResetBit;
    public int $programSlotId;
    public int $speedSliderPct;
    public function __construct(int $dashboardOpCode = 1, int $robotModeTarget = 7, int $safetyResetBit = 1, int $programSlotId = 12, int $speedSliderPct = 80) {
        $this->dashboardOpCode = $dashboardOpCode; $this->robotModeTarget = $robotModeTarget; $this->safetyResetBit = $safetyResetBit; $this->programSlotId = $programSlotId; $this->speedSliderPct = $speedSliderPct;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->dashboardOpCode >= 0 && $this->dashboardOpCode <= 8 && $this->robotModeTarget >= 0 && $this->robotModeTarget <= 8 && $this->safetyResetBit >= 0 && $this->safetyResetBit <= 1 && $this->programSlotId >= 0 && $this->programSlotId <= 1024 && $this->speedSliderPct >= 1 && $this->speedSliderPct <= 100;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->dashboardOpCode), Robot::writeI32Le($this->robotModeTarget), Robot::writeI32Le($this->safetyResetBit), Robot::writeI32Le($this->programSlotId), Robot::writeI32Le($this->speedSliderPct));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UrRtdeServoJCmd {
    public const MAGIC = 1465000450;
    public int $axisIndex;
    public int $qDesMrad;
    public int $dqDesMradS;
    public int $lookaheadMs;
    public int $gainP;
    public function __construct(int $axisIndex = 2, int $qDesMrad = 1570, int $dqDesMradS = 900, int $lookaheadMs = 100, int $gainP = 300) {
        $this->axisIndex = $axisIndex; $this->qDesMrad = $qDesMrad; $this->dqDesMradS = $dqDesMradS; $this->lookaheadMs = $lookaheadMs; $this->gainP = $gainP;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->axisIndex >= 0 && $this->axisIndex <= 5 && $this->qDesMrad >= -6283 && $this->qDesMrad <= 6283 && $this->dqDesMradS >= -3300 && $this->dqDesMradS <= 3300 && $this->lookaheadMs >= 30 && $this->lookaheadMs <= 200 && $this->gainP >= 100 && $this->gainP <= 2000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->qDesMrad), Robot::writeI32Le($this->dqDesMradS), Robot::writeI32Le($this->lookaheadMs), Robot::writeI32Le($this->gainP));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UrToolIoPayloadCmd {
    public const MAGIC = 1465000451;
    public int $toolVoltageV;
    public int $doutPinIdx;
    public int $doutLevelBit;
    public int $payloadMassG;
    public int $aoutPermille;
    public function __construct(int $toolVoltageV = 24, int $doutPinIdx = 2, int $doutLevelBit = 1, int $payloadMassG = 1250, int $aoutPermille = 500) {
        $this->toolVoltageV = $toolVoltageV; $this->doutPinIdx = $doutPinIdx; $this->doutLevelBit = $doutLevelBit; $this->payloadMassG = $payloadMassG; $this->aoutPermille = $aoutPermille;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->toolVoltageV >= 0 && $this->toolVoltageV <= 24 && $this->doutPinIdx >= 0 && $this->doutPinIdx <= 17 && $this->doutLevelBit >= 0 && $this->doutLevelBit <= 1 && $this->payloadMassG >= 0 && $this->payloadMassG <= 20000 && $this->aoutPermille >= 0 && $this->aoutPermille <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->toolVoltageV), Robot::writeI32Le($this->doutPinIdx), Robot::writeI32Le($this->doutLevelBit), Robot::writeI32Le($this->payloadMassG), Robot::writeI32Le($this->aoutPermille));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UrRtdeReceiveTelemetry {
    public const MAGIC = 1465000452;
    public int $robotModeCode;
    public int $safetyModeCode;
    public int $programRunning;
    public int $actualQMrad;
    public int $speedScalingPct;
    public function __construct(int $robotModeCode = 7, int $safetyModeCode = 1, int $programRunning = 1, int $actualQMrad = 1569, int $speedScalingPct = 80) {
        $this->robotModeCode = $robotModeCode; $this->safetyModeCode = $safetyModeCode; $this->programRunning = $programRunning; $this->actualQMrad = $actualQMrad; $this->speedScalingPct = $speedScalingPct;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeCode >= 0 && $this->robotModeCode <= 8 && $this->safetyModeCode >= 1 && $this->safetyModeCode <= 11 && $this->programRunning >= 0 && $this->programRunning <= 1 && $this->actualQMrad >= -6283 && $this->actualQMrad <= 6283 && $this->speedScalingPct >= 0 && $this->speedScalingPct <= 100;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeCode), Robot::writeI32Le($this->safetyModeCode), Robot::writeI32Le($this->programRunning), Robot::writeI32Le($this->actualQMrad), Robot::writeI32Le($this->speedScalingPct));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UrDashboardClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function powerOnAndReleaseBrakes(UrDashboardModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UrRtdeControlClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendRtdeServoJ(UrRtdeServoJCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UrToolIoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setToolVoltageAndPayload(UrToolIoPayloadCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UrRtdeReceiveClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readRtdeAndSafetyStatus(UrRtdeReceiveTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
