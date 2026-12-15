require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1".freeze
  DEFAULT_VERSION = 262401
  DEFAULT_PROFILE_ID = 2370013281
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 107
  WIRE_TYPE_COUNT = 45
  OFFICIAL_RECORD_COUNT = 45
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 7172
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 229
  COMMAND_ROUTE_COUNT = 6943
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "fourier.version", "fourier.profile", "fourier.wire.decode", "fourier.wire.encode",
    "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_AURORA_CLIENT_0_1_1" => 2892376631, "PROFILE_AURORA_CLIENT_0_1_8" => 2741378060, "PROFILE_AURORA_1_3_0" => 2011830247, "PROFILE_AURORA_1_3_0_MAIN" => 2376261751,
    "PROFILE_AURORA_4_0_6" => 3978289731, "PROFILE_AURORA_4_0_6_INTEGRATION" => 4240708892, "PROFILE_AURORA_4_1_0" => 2353235662, "PROFILE_AURORA_4_1_1" => 2370013281,
    "PROFILE_AURORA_4_1_1_PREMERGE" => 3803469215, "PROFILE_DEXHAND_0_2_2" => 2943553531, "PROFILE_DEXHAND_0_2_4" => 3044219245, "PROFILE_DHX_0_0_2" => 1420821209,
    "PROFILE_DYNALINK_GR1_0_0_0" => 1436029982, "PROFILE_DYNALINK_GR2_0_0_0" => 1218649427, "PROFILE_DYNALINK_M4_0_0_0" => 1017925311, "PROFILE_DYNALINK_N1_4_0_0" => 3786196247,
    "PROFILE_FSA_CPP_2_0_0_2" => 1514622335, "PROFILE_FSA_CPP_3_0_0_15" => 411255628, "PROFILE_FSA_0_1_1" => 578879137, "PROFILE_FSA_0_2_4" => 3668693491,
    "PROFILE_FSA_0_2_6" => 3702248729, "PROFILE_FSA_0_2_7" => 3685471110, "PROFILE_FSA_0_2_8" => 3870024919, "PROFILE_FSA_0_2_9" => 3853247300,
    "PROFILE_FSA_0_3_1" => 4174293867, "PROFILE_FSA_0_3_10" => 139968577, "PROFILE_FSA_0_3_11" => 123190958, "PROFILE_FSA_0_3_12" => 106413339,
    "PROFILE_FSA_0_3_13" => 89635720, "PROFILE_FSA_0_3_14" => 207079053, "PROFILE_FSA_0_3_15" => 190301434, "PROFILE_FSA_0_3_16" => 173523815,
    "PROFILE_FSA_0_3_17" => 156746196, "PROFILE_FSA_0_3_2" => 4191071486, "PROFILE_FSA_0_3_3" => 4207849105, "PROFILE_FSA_0_3_6" => 4258181962,
    "PROFILE_FSA_0_3_7" => 4274959581, "PROFILE_FSA_0_3_8" => 4023295296, "PROFILE_FSA_0_3_9" => 4040072915, "PROFILE_GRX_CLIENT_0_1_0" => 2637727115,
    "PROFILE_GRX_CLIENT_0_1_1" => 2620949496, "PROFILE_GRX_CLIENT_0_1_1_RC_3" => 3537502543, "PROFILE_GRX_CLIENT_0_1_1_RC_6" => 3453614448, "PROFILE_GRX_CLIENT_0_1_2" => 2671282353,
    "PROFILE_GRX_CLIENT_0_1_3" => 2654504734, "PROFILE_GRX_CLIENT_0_1_4" => 2704837591, "PROFILE_GRX_CLIENT_0_1_5" => 2688059972, "PROFILE_GRX_CLIENT_0_2_0_DEVEL" => 2570195493,
    "PROFILE_GRX_CLIENT_0_2_0_MAIN" => 4250951320, "PROFILE_GRX_CLIENT_0_2_0A1" => 2055065136, "PROFILE_GRX_CLIENT_0_2_0A3" => 2088620374, "PROFILE_GRX_CLIENT_0_2_0A4" => 2138953231,
    "PROFILE_GRX_CLIENT_0_2_0A5" => 2122175612, "PROFILE_GRX_CLIENT_0_2_0A6" => 2172508469, "PROFILE_GRX_CLIENT_0_2_0A7" => 2155730850, "PROFILE_GRX_CLIENT_0_2_0A8" => 2206063707,
    "PROFILE_GRX_DDS_0_1_0B0" => 89502285, "PROFILE_GRX_DDS_0_1_2B0" => 3666791687, "PROFILE_GRX_DDS_0_1_3B0" => 3818782136, "PROFILE_GRX_DDS_0_1_4B0" => 1216222561,
    "PROFILE_GRX_DDS_0_1_5B0" => 3795812666, "PROFILE_GRX_DDS_0_1_6B0" => 2645976731, "PROFILE_GRX_DDS_0_1_7B0" => 660877708, "PROFILE_GRX_DDS_0_1_8B0" => 2353285429,
    "PROFILE_GRX_DDS_0_1_9B0" => 627565646, "PROFILE_GRX_DDS_0_2_1A0" => 2549930728, "PROFILE_GRX_DDS_0_2_2A0" => 1206630649, "PROFILE_GRX_DDS_0_2_3A0" => 986543986,
    "PROFILE_GRX_DDS_0_2_3B0" => 885731177, "PROFILE_GRX_DDS_0_2_4A0" => 1643297115, "PROFILE_GRX_DDS_0_2_4B0" => 3488290752, "PROFILE_GRX_DDS_0_2_5_DEV1" => 3026990059,
    "PROFILE_GRX_DDS_0_2_5B0" => 1178422479, "PROFILE_GRX_DDS_0_2_6_DEV1" => 3331445604, "PROFILE_GRX_DDS_0_2_6_DEV2" => 3381778461, "PROFILE_GRX_DDS_0_2_6B0" => 2328258414,
    "PROFILE_GRX_DDS_0_2_7A0" => 2007358942, "PROFILE_GRX_DDS_0_2_7B0" => 1906546133, "PROFILE_GRX_DDS_0_2_8_DEV1" => 962966290, "PROFILE_GRX_DDS_0_2_8A0" => 2622535367,
    "PROFILE_GRX_DDS_0_2_8B0" => 172561708, "PROFILE_GRX_DEPLOY_0_0_0" => 1209231448, "PROFILE_NOETIC_0_0_0" => 2478883527, "PROFILE_NOETIC_0_0_0_FEATURE_STAND" => 3090560993,
    "PROFILE_ROCS_1_1_3" => 2261680913, "PROFILE_ROCS_1_1_4" => 2278458532, "PROFILE_ROCS_1_2_0" => 341653109, "PROFILE_ROCS_1_2_1" => 324875490,
    "PROFILE_ROCS_1_2_2" => 308097871, "PROFILE_ROCS_1_2_3" => 291320252, "PROFILE_ROCS_1_2_4" => 274542633, "PROFILE_ROCS_1_2_6" => 240987395,
    "PROFILE_ROCS_1_2_7" => 224209776, "PROFILE_ROCS_1_2_8" => 475874061, "PROFILE_ROCS_1_3_0" => 2910900622, "PROFILE_ROCS_1_3_1" => 2927678241,
    "PROFILE_ROCS_1_3_10" => 3318498243, "PROFILE_ROCS_1_3_11" => 3301720624, "PROFILE_ROCS_1_3_2" => 2877345384, "PROFILE_ROCS_1_3_3" => 2894123003,
    "PROFILE_ROCS_1_3_4" => 2978011098, "PROFILE_ROCS_1_3_5" => 2994788717, "PROFILE_ROCS_1_3_6" => 2944455860, "PROFILE_ROCS_1_3_7" => 2961233479,
    "PROFILE_ROCS_1_3_8" => 2776679670, "PROFILE_ROCS_1_3_9" => 2793457289, "PROFILE_WEBOTS_0_0_1" => 2437704512
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT" => 55612778, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND" => 266683178, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT" => 291363906, "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT" => 330320585,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY" => 365132990, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT" => 439292324, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS" => 533032029, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT" => 576723152,
    "WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER" => 769455799, "WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT" => 869664793, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT" => 995209720, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA" => 1180376929,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES" => 1188020143, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY" => 1201726192, "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA" => 1260248895, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE" => 1520577427,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND" => 1602578552, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE" => 1616528380, "WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO" => 1764886989, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM" => 1799113704,
    "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT" => 1983510070, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY" => 2112844464, "WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO" => 2245434116, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE" => 2283311854,
    "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE" => 2375212114, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND" => 2486149816, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE" => 2565791024, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT" => 2728161305,
    "WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT" => 2734410941, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND" => 2788916863, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT" => 2954359500, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND" => 3088926404,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT" => 3236017369, "WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM" => 3236428031, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS" => 3326552388, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT" => 3355762774,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS" => 3577675531, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION" => 3627151910, "WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS" => 4017605162, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT" => 4069950077,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT" => 4158059459, "WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND" => 4186617398, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND" => 4189478350, "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA" => 4255332106,
    "WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS" => 4294830324
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_FOURIER_FSMSTATE_PASSIVE" => 0, "CONST_FOURIER_FSMSTATE_PD_STAND" => 1, "CONST_FOURIER_FSMSTATE_WALK" => 2, "CONST_FOURIER_FSMSTATE_RL_LOCOMOTION" => 10,
    "CONST_FOURIER_UPPERBODYMODE_IDLE" => 0, "CONST_FOURIER_UPPERBODYMODE_ACTUATED" => 1, "CONST_FOURIER_HANDSIDE_LEFT" => 0, "CONST_FOURIER_HANDSIDE_RIGHT" => 1,
    "CONST_FOURIER_CONTROLMODE_TORQUE" => 0, "CONST_FOURIER_CONTROLMODE_VELOCITY" => 1, "CONST_FOURIER_CONTROLMODE_POSITION" => 2, "CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE" => 3,
    "CONST_FOURIER_AURORASTATUS_OK" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "fourier_aurora/msg/AuroraState", "fourier_aurora/msg/AuroraState_Result", "fourier_aurora/msg/AuthorityResourceStatus", "fourier_aurora/msg/BaseData",
    "fourier_aurora/msg/BaseData_Result", "fourier_aurora/msg/CartesianCommand", "fourier_aurora/msg/CartesianStateEntry", "fourier_aurora/msg/ConnectionOptions",
    "fourier_aurora/msg/ContactData", "fourier_aurora/msg/ContactData_Result", "fourier_aurora/msg/ControlGroupCommand", "fourier_aurora/msg/ControlGroupCommand_Result",
    "fourier_aurora/msg/ControlGroupState", "fourier_aurora/msg/ControlGroupStateEntry", "fourier_aurora/msg/ControlGroupState_Result", "fourier_aurora/msg/ControllerParam",
    "fourier_aurora/msg/EndpointMatchStatus", "fourier_aurora/msg/EndpointStatus", "fourier_aurora/msg/ErrorCodeEntry", "fourier_aurora/msg/ErrorCodes",
    "fourier_aurora/msg/ErrorCodes_Result", "fourier_aurora/msg/EstimatorData", "fourier_aurora/msg/EstimatorData_Result", "fourier_aurora/msg/GroupOverrideParam",
    "fourier_aurora/msg/JointCommand", "fourier_aurora/msg/LeaseOption", "fourier_aurora/msg/LeaseResult", "fourier_aurora/msg/MessageHeader",
    "fourier_aurora/msg/MotionCommand", "fourier_aurora/msg/MotionCommand_Result", "fourier_aurora/msg/MotionState", "fourier_aurora/msg/MotionState_Result",
    "fourier_aurora/msg/MotorConfigurationCommand", "fourier_aurora/msg/MotorConfigurationCommand_Result", "fourier_aurora/msg/MotorConfigurationGroupCommand", "fourier_aurora/msg/MotorConfigurationGroupState",
    "fourier_aurora/msg/MotorConfigurationState", "fourier_aurora/msg/MotorConfigurationState_Result", "fourier_aurora/msg/OperationResult", "fourier_aurora/msg/RobotInfo",
    "fourier_aurora/msg/StateInfo", "fourier_aurora/msg/SubControllerCommand", "fourier_aurora/msg/SubControllerCommand_Result", "fourier_bridge/msg/Arguments",
    "fourier_bridge/msg/Result"
  ].freeze
  ROUTES = [
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
    "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
    "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/aurora_state" => 'feedback',
    "/base_data_pub" => 'feedback',
    "/contact_data_pub" => 'feedback',
    "/dds/aurora_state" => 'feedback',
    "/dds/base_data_pub" => 'feedback',
    "/dds/contact_data_pub" => 'feedback',
    "/fourier_aurora_client/AuroraClient/get_base_data" => 'command',
    "/fourier_aurora_client/AuroraClient/get_cartesian_state" => 'command',
    "/fourier_aurora_client/AuroraClient/get_contact_data" => 'command',
    "/fourier_aurora_client/AuroraClient/get_fsm_state" => 'command',
    "/fourier_aurora_client/AuroraClient/get_group_state" => 'command',
    "/fourier_aurora_client/AuroraClient/close" => 'command',
    "/fourier_aurora_client/AuroraClient/set_fsm_state" => 'command',
    "/fourier_aurora_client/AuroraClient/set_joint_positions" => 'command',
    "/fourier_aurora_client/AuroraClient/set_motor_cfg" => 'command',
    "/fourier_aurora_client/AuroraClient/set_stand_pose" => 'command',
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :timestamp, num: 0, idx: 0, off: 8, w: 8, big: true, sample: [6, 0, 0, 0, 1, 0, 0, 0] },
    { name: :q, num: 2, idx: 1, off: 28, w: 8, big: true, sample: [0, 0, 0, 0, 0, 0, 192, 191] },
    { name: :q_dot, num: 3, idx: 1, off: 44, w: 8, big: true, sample: [0, 0, 0, 0, 0, 0, 224, 63] },
    { name: :lf_touch, num: 7, idx: 0, off: 132, w: 8, big: true, sample: [0, 0, 0, 0, 0, 0, 208, 63] },
    { name: :rf_touch, num: 8, idx: 0, off: 140, w: 8, big: true, sample: [0, 0, 0, 0, 0, 0, 232, 63] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 2, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("fourier.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("fourier.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("fourier.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("fourier.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("fourier.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("fourier.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("fourier.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("fourier.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 32
  DOMAIN_CONTROL_HZ = 500
  FOURIER_FSM_PASSIVE = 0
  FOURIER_FSM_STAND_UP = 1
  FOURIER_FSM_WALK = 2
  FOURIER_FSM_RL_CONTROL = 10
  FOURIER_PD_LOW_LEVEL = 1
  FOURIER_HAND_LEFT = 0
  FOURIER_HAND_RIGHT = 1
  FOURIER_UPPER_ACTIVE = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class FourierFsmStateCmd
    MAGIC = 1464995073
    attr_accessor :fsm_state_code, :upper_mode_code, :vx_cmd_mm_s, :vyaw_mrad_s, :safety_stand_bit
    def initialize(fsm_state_code = 2, upper_mode_code = 1, vx_cmd_mm_s = 500, vyaw_mrad_s = 0, safety_stand_bit = 1)
      @fsm_state_code = fsm_state_code; @upper_mode_code = upper_mode_code; @vx_cmd_mm_s = vx_cmd_mm_s; @vyaw_mrad_s = vyaw_mrad_s; @safety_stand_bit = safety_stand_bit
    end
    def self.sample; new; end
    def validate?
      @fsm_state_code.is_a?(Integer) && @fsm_state_code >= 0 && @fsm_state_code <= 12 && @upper_mode_code.is_a?(Integer) && @upper_mode_code >= 0 && @upper_mode_code <= 4 && @vx_cmd_mm_s.is_a?(Integer) && @vx_cmd_mm_s >= -1500 && @vx_cmd_mm_s <= 2000 && @vyaw_mrad_s.is_a?(Integer) && @vyaw_mrad_s >= -1500 && @vyaw_mrad_s <= 1500 && @safety_stand_bit.is_a?(Integer) && @safety_stand_bit >= 0 && @safety_stand_bit <= 1
    end
    def encode
      return nil unless validate?
      [1, 13, 82, 87, (@fsm_state_code & 0xff), ((@fsm_state_code >> 8) & 0xff), ((@fsm_state_code >> 16) & 0xff), ((@fsm_state_code >> 24) & 0xff), (@upper_mode_code & 0xff), ((@upper_mode_code >> 8) & 0xff), ((@upper_mode_code >> 16) & 0xff), ((@upper_mode_code >> 24) & 0xff), (@vx_cmd_mm_s & 0xff), ((@vx_cmd_mm_s >> 8) & 0xff), ((@vx_cmd_mm_s >> 16) & 0xff), ((@vx_cmd_mm_s >> 24) & 0xff), (@vyaw_mrad_s & 0xff), ((@vyaw_mrad_s >> 8) & 0xff), ((@vyaw_mrad_s >> 16) & 0xff), ((@vyaw_mrad_s >> 24) & 0xff), (@safety_stand_bit & 0xff), ((@safety_stand_bit >> 8) & 0xff), ((@safety_stand_bit >> 16) & 0xff), ((@safety_stand_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FourierWholeBodyPdCmd
    MAGIC = 1464995074
    attr_accessor :body_segment_code, :joint_index, :q_des_mrad, :dq_des_mrad_s, :kp_gain_milli
    def initialize(body_segment_code = 0, joint_index = 5, q_des_mrad = 250, dq_des_mrad_s = 400, kp_gain_milli = 120000)
      @body_segment_code = body_segment_code; @joint_index = joint_index; @q_des_mrad = q_des_mrad; @dq_des_mrad_s = dq_des_mrad_s; @kp_gain_milli = kp_gain_milli
    end
    def self.sample; new; end
    def validate?
      @body_segment_code.is_a?(Integer) && @body_segment_code >= 0 && @body_segment_code <= 4 && @joint_index.is_a?(Integer) && @joint_index >= 0 && @joint_index <= 31 && @q_des_mrad.is_a?(Integer) && @q_des_mrad >= -3142 && @q_des_mrad <= 3142 && @dq_des_mrad_s.is_a?(Integer) && @dq_des_mrad_s >= -8000 && @dq_des_mrad_s <= 8000 && @kp_gain_milli.is_a?(Integer) && @kp_gain_milli >= 0 && @kp_gain_milli <= 600000
    end
    def encode
      return nil unless validate?
      [2, 13, 82, 87, (@body_segment_code & 0xff), ((@body_segment_code >> 8) & 0xff), ((@body_segment_code >> 16) & 0xff), ((@body_segment_code >> 24) & 0xff), (@joint_index & 0xff), ((@joint_index >> 8) & 0xff), ((@joint_index >> 16) & 0xff), ((@joint_index >> 24) & 0xff), (@q_des_mrad & 0xff), ((@q_des_mrad >> 8) & 0xff), ((@q_des_mrad >> 16) & 0xff), ((@q_des_mrad >> 24) & 0xff), (@dq_des_mrad_s & 0xff), ((@dq_des_mrad_s >> 8) & 0xff), ((@dq_des_mrad_s >> 16) & 0xff), ((@dq_des_mrad_s >> 24) & 0xff), (@kp_gain_milli & 0xff), ((@kp_gain_milli >> 8) & 0xff), ((@kp_gain_milli >> 16) & 0xff), ((@kp_gain_milli >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FourierDexHandCmd
    MAGIC = 1464995075
    attr_accessor :hand_side_code, :finger_idx, :angle_permille, :force_cap_mn, :speed_permille
    def initialize(hand_side_code = 1, finger_idx = 0, angle_permille = 650, force_cap_mn = 6000, speed_permille = 500)
      @hand_side_code = hand_side_code; @finger_idx = finger_idx; @angle_permille = angle_permille; @force_cap_mn = force_cap_mn; @speed_permille = speed_permille
    end
    def self.sample; new; end
    def validate?
      @hand_side_code.is_a?(Integer) && @hand_side_code >= 0 && @hand_side_code <= 1 && @finger_idx.is_a?(Integer) && @finger_idx >= 0 && @finger_idx <= 5 && @angle_permille.is_a?(Integer) && @angle_permille >= 0 && @angle_permille <= 1000 && @force_cap_mn.is_a?(Integer) && @force_cap_mn >= 200 && @force_cap_mn <= 20000 && @speed_permille.is_a?(Integer) && @speed_permille >= 10 && @speed_permille <= 1000
    end
    def encode
      return nil unless validate?
      [3, 13, 82, 87, (@hand_side_code & 0xff), ((@hand_side_code >> 8) & 0xff), ((@hand_side_code >> 16) & 0xff), ((@hand_side_code >> 24) & 0xff), (@finger_idx & 0xff), ((@finger_idx >> 8) & 0xff), ((@finger_idx >> 16) & 0xff), ((@finger_idx >> 24) & 0xff), (@angle_permille & 0xff), ((@angle_permille >> 8) & 0xff), ((@angle_permille >> 16) & 0xff), ((@angle_permille >> 24) & 0xff), (@force_cap_mn & 0xff), ((@force_cap_mn >> 8) & 0xff), ((@force_cap_mn >> 16) & 0xff), ((@force_cap_mn >> 24) & 0xff), (@speed_permille & 0xff), ((@speed_permille >> 8) & 0xff), ((@speed_permille >> 16) & 0xff), ((@speed_permille >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FourierAuroraTelemetry
    MAGIC = 1464995076
    attr_accessor :fsm_state_code, :base_vx_mm_s, :joint_q_mrad, :imu_pitch_mrad, :batt_soc_pct
    def initialize(fsm_state_code = 2, base_vx_mm_s = 495, joint_q_mrad = 248, imu_pitch_mrad = 15, batt_soc_pct = 91)
      @fsm_state_code = fsm_state_code; @base_vx_mm_s = base_vx_mm_s; @joint_q_mrad = joint_q_mrad; @imu_pitch_mrad = imu_pitch_mrad; @batt_soc_pct = batt_soc_pct
    end
    def self.sample; new; end
    def validate?
      @fsm_state_code.is_a?(Integer) && @fsm_state_code >= 0 && @fsm_state_code <= 12 && @base_vx_mm_s.is_a?(Integer) && @base_vx_mm_s >= -2000 && @base_vx_mm_s <= 2500 && @joint_q_mrad.is_a?(Integer) && @joint_q_mrad >= -3142 && @joint_q_mrad <= 3142 && @imu_pitch_mrad.is_a?(Integer) && @imu_pitch_mrad >= -1570 && @imu_pitch_mrad <= 1570 && @batt_soc_pct.is_a?(Integer) && @batt_soc_pct >= 0 && @batt_soc_pct <= 100
    end
    def encode
      return nil unless validate?
      [4, 13, 82, 87, (@fsm_state_code & 0xff), ((@fsm_state_code >> 8) & 0xff), ((@fsm_state_code >> 16) & 0xff), ((@fsm_state_code >> 24) & 0xff), (@base_vx_mm_s & 0xff), ((@base_vx_mm_s >> 8) & 0xff), ((@base_vx_mm_s >> 16) & 0xff), ((@base_vx_mm_s >> 24) & 0xff), (@joint_q_mrad & 0xff), ((@joint_q_mrad >> 8) & 0xff), ((@joint_q_mrad >> 16) & 0xff), ((@joint_q_mrad >> 24) & 0xff), (@imu_pitch_mrad & 0xff), ((@imu_pitch_mrad >> 8) & 0xff), ((@imu_pitch_mrad >> 16) & 0xff), ((@imu_pitch_mrad >> 24) & 0xff), (@batt_soc_pct & 0xff), ((@batt_soc_pct >> 8) & 0xff), ((@batt_soc_pct >> 16) & 0xff), ((@batt_soc_pct >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FourierFsmLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_aurora_fsm_state(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FourierWholeBodyPdClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_joint_pd_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FourierDexHandClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_dex_hand_fingers(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FourierAuroraTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_aurora_state(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 30
  MUJOCO_NV = 29
  MUJOCO_NU = 23
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "AuroraClient::Init" => true,
    "AuroraClient::SetFsmState" => true,
    "AuroraClient::GetFsmState" => true,
    "AuroraClient::SetVelocityCommand" => true,
    "AuroraClient::SetJointPosition" => true,
    "AuroraClient::SetJointPd" => true,
    "AuroraClient::SetUpperBodyMode" => true,
    "AuroraClient::GetJointPosition" => true,
    "AuroraClient::GetJointVelocity" => true,
    "AuroraClient::GetJointEffort" => true,
    "AuroraClient::GetBaseRpy" => true,
    "AuroraClient::GetBaseOmega" => true,
    "AuroraClient::SetDexHand" => true,
    "AuroraClient::GetDexHandState" => true,
    "AuroraClient::Close" => true,
    "AuroraClient::GetBatteryState" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "fourier_aurora" => true,
    "lcm_wire" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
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
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
