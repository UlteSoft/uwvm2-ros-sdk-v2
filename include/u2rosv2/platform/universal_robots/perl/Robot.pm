package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/universal_robots/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1";
our $DEFAULT_VERSION = 459520;
our $DEFAULT_PROFILE_ID = 3501097133;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 1;
our $WIRE_TYPE_COUNT = 3;
our $OFFICIAL_RECORD_COUNT = 96;
our $OFFICIAL_CONSTANT_COUNT = 114;
our $ROUTE_COUNT = 3;
our $ROUTE_SAMPLE_COUNT = 3;
our $FEEDBACK_ROUTE_COUNT = 1;
our $COMMAND_ROUTE_COUNT = 2;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "universal_robots.version", "universal_robots.profile", "universal_robots.wire.decode", "universal_robots.wire.encode",
    "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result"
);
our %PROFILES = (
    "PROFILE_UR_ROS2_7_3_0" => 3501097133
);
our %WIRE_TYPES = (
    "WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS" => 1, "WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE" => 2, "WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE" => 3
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/universal_robots/read" => 'feedback',
    "/universal_robots/call" => 'command',
    "/universal_robots/publish" => 'command',
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 1, 0, 0, 3);
my @RECORD_FIELDS = (
    { name => "status", num => 0, idx => 0, off => 4, w => 1, big => 0, sample => [3] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('universal_robots.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('universal_robots.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 500;
our $UR_MODE_POWER_OFF = 3;
our $UR_MODE_IDLE = 5;
our $UR_MODE_RUNNING = 7;
our $UR_SAFETY_NORMAL = 1;
our $UR_SAFETY_PROTECTIVE_STOP = 3;
our $UR_PROG_STOPPED = 0;
our $UR_PROG_PLAYING = 1;
our $UR_TOOL_VOLTAGE_24V = 24;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub ur_dashboard_mode_cmd_sample { return { dashboard_op_code => 1, robot_mode_target => 7, safety_reset_bit => 1, program_slot_id => 12, speed_slider_pct => 80 }; }
sub ur_dashboard_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{dashboard_op_code}, 0, 8); return 0 unless _wros_is_int_in($r->{robot_mode_target}, 0, 8); return 0 unless _wros_is_int_in($r->{safety_reset_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{program_slot_id}, 0, 1024); return 0 unless _wros_is_int_in($r->{speed_slider_pct}, 1, 100); return 1; }
sub ur_dashboard_mode_cmd_encode { my ($r) = @_; return undef unless ur_dashboard_mode_cmd_validate($r); return [_wros_i32_le_bytes(1465000449), _wros_i32_le_bytes($r->{dashboard_op_code}), _wros_i32_le_bytes($r->{robot_mode_target}), _wros_i32_le_bytes($r->{safety_reset_bit}), _wros_i32_le_bytes($r->{program_slot_id}), _wros_i32_le_bytes($r->{speed_slider_pct})]; }
sub ur_dashboard_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1465000449; my $r = { dashboard_op_code => _wros_read_i32_le($b, 4), robot_mode_target => _wros_read_i32_le($b, 8), safety_reset_bit => _wros_read_i32_le($b, 12), program_slot_id => _wros_read_i32_le($b, 16), speed_slider_pct => _wros_read_i32_le($b, 20) }; return ur_dashboard_mode_cmd_validate($r) ? $r : undef; }
sub UrDashboardModeCmd { return ur_dashboard_mode_cmd_sample(); }
sub ur_rtde_servo_j_cmd_sample { return { axis_index => 2, q_des_mrad => 1570, dq_des_mrad_s => 900, lookahead_ms => 100, gain_p => 300 }; }
sub ur_rtde_servo_j_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{axis_index}, 0, 5); return 0 unless _wros_is_int_in($r->{q_des_mrad}, -6283, 6283); return 0 unless _wros_is_int_in($r->{dq_des_mrad_s}, -3300, 3300); return 0 unless _wros_is_int_in($r->{lookahead_ms}, 30, 200); return 0 unless _wros_is_int_in($r->{gain_p}, 100, 2000); return 1; }
sub ur_rtde_servo_j_cmd_encode { my ($r) = @_; return undef unless ur_rtde_servo_j_cmd_validate($r); return [_wros_i32_le_bytes(1465000450), _wros_i32_le_bytes($r->{axis_index}), _wros_i32_le_bytes($r->{q_des_mrad}), _wros_i32_le_bytes($r->{dq_des_mrad_s}), _wros_i32_le_bytes($r->{lookahead_ms}), _wros_i32_le_bytes($r->{gain_p})]; }
sub ur_rtde_servo_j_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1465000450; my $r = { axis_index => _wros_read_i32_le($b, 4), q_des_mrad => _wros_read_i32_le($b, 8), dq_des_mrad_s => _wros_read_i32_le($b, 12), lookahead_ms => _wros_read_i32_le($b, 16), gain_p => _wros_read_i32_le($b, 20) }; return ur_rtde_servo_j_cmd_validate($r) ? $r : undef; }
sub UrRtdeServoJCmd { return ur_rtde_servo_j_cmd_sample(); }
sub ur_tool_io_payload_cmd_sample { return { tool_voltage_v => 24, dout_pin_idx => 2, dout_level_bit => 1, payload_mass_g => 1250, aout_permille => 500 }; }
sub ur_tool_io_payload_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{tool_voltage_v}, 0, 24); return 0 unless _wros_is_int_in($r->{dout_pin_idx}, 0, 17); return 0 unless _wros_is_int_in($r->{dout_level_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{payload_mass_g}, 0, 20000); return 0 unless _wros_is_int_in($r->{aout_permille}, 0, 1000); return 1; }
sub ur_tool_io_payload_cmd_encode { my ($r) = @_; return undef unless ur_tool_io_payload_cmd_validate($r); return [_wros_i32_le_bytes(1465000451), _wros_i32_le_bytes($r->{tool_voltage_v}), _wros_i32_le_bytes($r->{dout_pin_idx}), _wros_i32_le_bytes($r->{dout_level_bit}), _wros_i32_le_bytes($r->{payload_mass_g}), _wros_i32_le_bytes($r->{aout_permille})]; }
sub ur_tool_io_payload_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1465000451; my $r = { tool_voltage_v => _wros_read_i32_le($b, 4), dout_pin_idx => _wros_read_i32_le($b, 8), dout_level_bit => _wros_read_i32_le($b, 12), payload_mass_g => _wros_read_i32_le($b, 16), aout_permille => _wros_read_i32_le($b, 20) }; return ur_tool_io_payload_cmd_validate($r) ? $r : undef; }
sub UrToolIoPayloadCmd { return ur_tool_io_payload_cmd_sample(); }
sub ur_rtde_receive_telemetry_sample { return { robot_mode_code => 7, safety_mode_code => 1, program_running => 1, actual_q_mrad => 1569, speed_scaling_pct => 80 }; }
sub ur_rtde_receive_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_code}, 0, 8); return 0 unless _wros_is_int_in($r->{safety_mode_code}, 1, 11); return 0 unless _wros_is_int_in($r->{program_running}, 0, 1); return 0 unless _wros_is_int_in($r->{actual_q_mrad}, -6283, 6283); return 0 unless _wros_is_int_in($r->{speed_scaling_pct}, 0, 100); return 1; }
sub ur_rtde_receive_telemetry_encode { my ($r) = @_; return undef unless ur_rtde_receive_telemetry_validate($r); return [_wros_i32_le_bytes(1465000452), _wros_i32_le_bytes($r->{robot_mode_code}), _wros_i32_le_bytes($r->{safety_mode_code}), _wros_i32_le_bytes($r->{program_running}), _wros_i32_le_bytes($r->{actual_q_mrad}), _wros_i32_le_bytes($r->{speed_scaling_pct})]; }
sub ur_rtde_receive_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1465000452; my $r = { robot_mode_code => _wros_read_i32_le($b, 4), safety_mode_code => _wros_read_i32_le($b, 8), program_running => _wros_read_i32_le($b, 12), actual_q_mrad => _wros_read_i32_le($b, 16), speed_scaling_pct => _wros_read_i32_le($b, 20) }; return ur_rtde_receive_telemetry_validate($r) ? $r : undef; }
sub UrRtdeReceiveTelemetry { return ur_rtde_receive_telemetry_sample(); }
sub new_ur_dashboard_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::UrDashboardClient'; }
package UwRosV2::PlatformRobot::UrDashboardClient;
sub power_on_and_release_brakes { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ur_dashboard_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ur_rtde_control_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::UrRtdeControlClient'; }
package UwRosV2::PlatformRobot::UrRtdeControlClient;
sub send_rtde_servo_j { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ur_rtde_servo_j_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ur_tool_io_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::UrToolIoClient'; }
package UwRosV2::PlatformRobot::UrToolIoClient;
sub set_tool_voltage_and_payload { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ur_tool_io_payload_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ur_rtde_receive_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::UrRtdeReceiveClient'; }
package UwRosV2::PlatformRobot::UrRtdeReceiveClient;
sub read_rtde_and_safety_status { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ur_rtde_receive_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 6;
our $MUJOCO_NV = 6;
our $MUJOCO_NU = 6;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',ur_dashboard_msgs,ur_msgs,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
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
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
