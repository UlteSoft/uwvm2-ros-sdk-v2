// Complete unitree RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.unitree.v1"
pub let default_version : UInt = 131072U
pub let default_profile_id : UInt = 3146355910U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 3
pub let official_record_count : Int = 43
pub let official_constant_count : Int = 12
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_unitree_ros2_2_0_0 : UInt = 3146355910U
pub let wire_type_unitree_go_bmsstate : UInt = 1U
pub let wire_type_unitree_go_imustate : UInt = 2U
pub let wire_type_unitree_go_auxfloat32 : UInt = 3U
pub let const_unitree_go_msg_lowstate_low_state_cdr_bytes : Int = 1054
pub let const_unitree_go_msg_bmsstate_bms_state_body_bytes : Int = 44
pub let const_unitree_go_msg_motorstate_motor_count : Int = 20
pub let const_unitree_hg_msg_lowstate_hg_low_state_cdr_bytes : Int = 1987
pub let const_unitree_robot_go2_sportclient_sport_api_damp : Int = 1001
pub let const_unitree_robot_go2_sportclient_sport_api_balance_stand : Int = 1002
pub let const_unitree_robot_go2_sportclient_sport_api_stand_up : Int = 1004
pub let const_unitree_robot_go2_sportclient_sport_api_stand_down : Int = 1005
pub let const_unitree_robot_go2_sportclient_sport_api_move : Int = 1008
pub let const_unitree_robot_go2_sportclient_sport_api_sit : Int = 1009
pub let const_unitree_go_msg_lowstate_go2_motor_count : Int = 20
pub let const_unitree_go_msg_bmsstate_bms_cell_count : Int = 8

extern "c" fn wros_mbt_version() -> UInt = "wros_plat_version"
extern "c" fn wros_mbt_profile() -> UInt = "wros_plat_profile"
extern "c" fn wros_mbt_verify_robot() -> Int = "wros_plat_verify_robot"
extern "c" fn wros_mbt_verify_agp() -> Int = "wros_plat_verify_agp"
extern "c" fn wros_mbt_verify_parity() -> Int = "wros_plat_verify_parity"

pub fn client_version() -> UInt { wros_mbt_version() }
pub fn client_profile() -> UInt { wros_mbt_profile() }
pub fn verify_robot_client() -> Bool { wros_mbt_verify_robot() == 1 }
pub fn verify_agp() -> Bool { wros_mbt_verify_agp() == 1 }
pub fn verify_parity() -> Bool { wros_mbt_verify_parity() == 1 }

pub fn agp_encode_page(flags : UInt, total_len : UInt64, page_offset : UInt, payload : Array[Int]) -> Array[Int]? {
  if page_offset.to_uint64() + payload.length().to_uint64() > total_len { return None }
  let out : Array[Int] = [0x41, 0x47, 0x50, 0x01]
  for i = 0; i < 4; i = i + 1 { out.push(((flags >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < 8; i = i + 1 { out.push(((total_len >> (8 * i)) & 0xffUL).to_int()) }
  for i = 0; i < 4; i = i + 1 { out.push(((page_offset >> (8 * i)) & 0xffU).to_int()) }
  let plen = payload.length().to_uint()
  for i = 0; i < 4; i = i + 1 { out.push(((plen >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < payload.length(); i = i + 1 { out.push(payload[i] & 0xff) }
  Some(out)
}

pub fn agp_decode_page(frame : Array[Int]) -> (UInt, UInt64, UInt, Array[Int])? {
  if frame.length() < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 { return None }
  let mut fl : UInt = 0U; let mut tl : UInt64 = 0UL; let mut off : UInt = 0U; let mut pl : UInt = 0U
  for i = 0; i < 4; i = i + 1 { fl = fl | ((frame[4 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 8; i = i + 1 { tl = tl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { off = off | ((frame[16 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { pl = pl | ((frame[20 + i] & 0xff).to_uint() << (8 * i)) }
  if 24UL + pl.to_uint64() != frame.length().to_uint64() { return None }
  if off.to_uint64() + pl.to_uint64() > tl { return None }
  let pay : Array[Int] = []
  for i = 24; i < frame.length(); i = i + 1 { pay.push(frame[i] & 0xff) }
  Some((fl, tl, off, pay))
}

pub fn agp_page_count(total_len : UInt64, page_cap : UInt) -> UInt64 {
  if total_len == 0UL || page_cap == 0U { return 0UL }
  let c = page_cap.to_uint64()
  (total_len + c - 1UL) / c
}

pub fn driver_encode_command(seq : UInt64, payload : Array[Int]) -> Array[Int] {
  let out : Array[Int] = []
  for i = 0; i < 8; i = i + 1 {
    out.push(((seq >> (8 * i)) & 0xffUL).to_int())
  }
  for i = 0; i < payload.length(); i = i + 1 {
    out.push(payload[i] & 0xff)
  }
  out
}

pub fn driver_decode_feedback(frame : Array[Int]) -> (UInt64, Array[Int])? {
  if frame.length() < 8 { return None }
  let mut seq : UInt64 = 0
  for i = 0; i < 8; i = i + 1 {
    seq = seq | ((frame[i] & 0xff).to_uint64() << (8 * i))
  }
  let payload : Array[Int] = []
  for i = 8; i < frame.length(); i = i + 1 {
    payload.push(frame[i] & 0xff)
  }
  Some((seq, payload))
}

pub let domain_dof : Int = 20
pub let domain_control_hz : Int = 1000
pub let unitree_sport_damp : Int = 1001
pub let unitree_sport_balance_stand : Int = 1002
pub let unitree_sport_stand_up : Int = 1004
pub let unitree_sport_sit : Int = 1009
pub let unitree_sport_speed_level : Int = 1015
pub let unitree_motor_pos_stop : Int = 21460000
pub let unitree_vui_green : Int = 2
pub let unitree_bms_active : Int = 1
extern "c" fn wros_mbt_dom_dof() -> UInt = "wros_plat_dom_dof"
extern "c" fn wros_mbt_dom_hz() -> UInt = "wros_plat_dom_control_hz"
extern "c" fn wros_mbt_verify_domain_workflow() -> Int = "wros_plat_verify_domain_workflow"
pub fn domain_dof_query() -> UInt { wros_mbt_dom_dof() }
pub fn domain_hz_query() -> UInt { wros_mbt_dom_hz() }
pub fn verify_domain_workflow() -> Bool { wros_mbt_verify_domain_workflow() == 1 }

fn wros_is_byte(x : Int) -> Bool { x >= 0 && x <= 255 }
fn wros_read_i32_le(b : Array[Int], off : Int) -> Int {
  let u = (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24)
  u
}
fn wros_push_i32_le(out : Array[Int], v : Int) -> Unit {
  for i = 0; i < 4; i = i + 1 { out.push((v >> (8 * i)) & 0xff) }
}

pub struct UnitreeSportModeCmd {
  sport_api_id : Int
  speed_level : Int
  vx_mm_s : Int
  vy_mm_s : Int
  vyaw_mrad_s : Int
}
pub fn UnitreeSportModeCmd::sample() -> UnitreeSportModeCmd {
  { sport_api_id: 1004, speed_level: 1, vx_mm_s: 800, vy_mm_s: 0, vyaw_mrad_s: 500 }
}
pub fn UnitreeSportModeCmd::validate(self : UnitreeSportModeCmd) -> Bool {
  if self.sport_api_id < 1001 || self.sport_api_id > 1050 { return false }
  if self.speed_level < -1 || self.speed_level > 1 { return false }
  if self.vx_mm_s < -2500 || self.vx_mm_s > 3500 { return false }
  if self.vy_mm_s < -1500 || self.vy_mm_s > 1500 { return false }
  if self.vyaw_mrad_s < -4000 || self.vyaw_mrad_s > 4000 { return false }
  true
}
pub fn UnitreeSportModeCmd::encode(self : UnitreeSportModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000193)
  wros_push_i32_le(out, self.sport_api_id)
  wros_push_i32_le(out, self.speed_level)
  wros_push_i32_le(out, self.vx_mm_s)
  wros_push_i32_le(out, self.vy_mm_s)
  wros_push_i32_le(out, self.vyaw_mrad_s)
  Some(out)
}
pub fn UnitreeSportModeCmd::decode(data : Array[Int]) -> UnitreeSportModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000193 { return None }
  let rec : UnitreeSportModeCmd = { sport_api_id: wros_read_i32_le(data, 4), speed_level: wros_read_i32_le(data, 8), vx_mm_s: wros_read_i32_le(data, 12), vy_mm_s: wros_read_i32_le(data, 16), vyaw_mrad_s: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UnitreeLowMotorCmd {
  motor_index : Int
  q_mrad : Int
  dq_mrad_s : Int
  tau_mnm : Int
  kp_milli : Int
}
pub fn UnitreeLowMotorCmd::sample() -> UnitreeLowMotorCmd {
  { motor_index: 0, q_mrad: 125, dq_mrad_s: 600, tau_mnm: 3200, kp_milli: 20000 }
}
pub fn UnitreeLowMotorCmd::validate(self : UnitreeLowMotorCmd) -> Bool {
  if self.motor_index < 0 || self.motor_index > 19 { return false }
  if self.q_mrad < -3142 || self.q_mrad > 3142 { return false }
  if self.dq_mrad_s < -12000 || self.dq_mrad_s > 12000 { return false }
  if self.tau_mnm < -45000 || self.tau_mnm > 45000 { return false }
  if self.kp_milli < 0 || self.kp_milli > 200000 { return false }
  true
}
pub fn UnitreeLowMotorCmd::encode(self : UnitreeLowMotorCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000194)
  wros_push_i32_le(out, self.motor_index)
  wros_push_i32_le(out, self.q_mrad)
  wros_push_i32_le(out, self.dq_mrad_s)
  wros_push_i32_le(out, self.tau_mnm)
  wros_push_i32_le(out, self.kp_milli)
  Some(out)
}
pub fn UnitreeLowMotorCmd::decode(data : Array[Int]) -> UnitreeLowMotorCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000194 { return None }
  let rec : UnitreeLowMotorCmd = { motor_index: wros_read_i32_le(data, 4), q_mrad: wros_read_i32_le(data, 8), dq_mrad_s: wros_read_i32_le(data, 12), tau_mnm: wros_read_i32_le(data, 16), kp_milli: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UnitreeVuiAvoidCmd {
  vui_volume_lvl : Int
  led_brightness : Int
  led_color_code : Int
  avoid_enable_bit : Int
  radar_freq_hz : Int
}
pub fn UnitreeVuiAvoidCmd::sample() -> UnitreeVuiAvoidCmd {
  { vui_volume_lvl: 6, led_brightness: 8, led_color_code: 2, avoid_enable_bit: 1, radar_freq_hz: 15 }
}
pub fn UnitreeVuiAvoidCmd::validate(self : UnitreeVuiAvoidCmd) -> Bool {
  if self.vui_volume_lvl < 0 || self.vui_volume_lvl > 10 { return false }
  if self.led_brightness < 0 || self.led_brightness > 10 { return false }
  if self.led_color_code < 0 || self.led_color_code > 6 { return false }
  if self.avoid_enable_bit < 0 || self.avoid_enable_bit > 1 { return false }
  if self.radar_freq_hz < 5 || self.radar_freq_hz > 30 { return false }
  true
}
pub fn UnitreeVuiAvoidCmd::encode(self : UnitreeVuiAvoidCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000195)
  wros_push_i32_le(out, self.vui_volume_lvl)
  wros_push_i32_le(out, self.led_brightness)
  wros_push_i32_le(out, self.led_color_code)
  wros_push_i32_le(out, self.avoid_enable_bit)
  wros_push_i32_le(out, self.radar_freq_hz)
  Some(out)
}
pub fn UnitreeVuiAvoidCmd::decode(data : Array[Int]) -> UnitreeVuiAvoidCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000195 { return None }
  let rec : UnitreeVuiAvoidCmd = { vui_volume_lvl: wros_read_i32_le(data, 4), led_brightness: wros_read_i32_le(data, 8), led_color_code: wros_read_i32_le(data, 12), avoid_enable_bit: wros_read_i32_le(data, 16), radar_freq_hz: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UnitreeBmsSportTelemetry {
  bms_soc_pct : Int
  bms_current_ma : Int
  bms_cycle_cnt : Int
  cell_temp_c : Int
  tick_ms : Int
}
pub fn UnitreeBmsSportTelemetry::sample() -> UnitreeBmsSportTelemetry {
  { bms_soc_pct: 92, bms_current_ma: -4200, bms_cycle_cnt: 38, cell_temp_c: 29, tick_ms: 41347 }
}
pub fn UnitreeBmsSportTelemetry::validate(self : UnitreeBmsSportTelemetry) -> Bool {
  if self.bms_soc_pct < 0 || self.bms_soc_pct > 100 { return false }
  if self.bms_current_ma < -60000 || self.bms_current_ma > 60000 { return false }
  if self.bms_cycle_cnt < 0 || self.bms_cycle_cnt > 5000 { return false }
  if self.cell_temp_c < -20 || self.cell_temp_c > 80 { return false }
  if self.tick_ms < 0 || self.tick_ms > 10000000 { return false }
  true
}
pub fn UnitreeBmsSportTelemetry::encode(self : UnitreeBmsSportTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000196)
  wros_push_i32_le(out, self.bms_soc_pct)
  wros_push_i32_le(out, self.bms_current_ma)
  wros_push_i32_le(out, self.bms_cycle_cnt)
  wros_push_i32_le(out, self.cell_temp_c)
  wros_push_i32_le(out, self.tick_ms)
  Some(out)
}
pub fn UnitreeBmsSportTelemetry::decode(data : Array[Int]) -> UnitreeBmsSportTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000196 { return None }
  let rec : UnitreeBmsSportTelemetry = { bms_soc_pct: wros_read_i32_le(data, 4), bms_current_ma: wros_read_i32_le(data, 8), bms_cycle_cnt: wros_read_i32_le(data, 12), cell_temp_c: wros_read_i32_le(data, 16), tick_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UnitreeSportClient {
  mut next_seq : UInt64
}
pub fn UnitreeSportClient::new() -> UnitreeSportClient { { next_seq: 1UL } }
pub fn UnitreeSportClient::call_sport_api_command(self : UnitreeSportClient, cmd : UnitreeSportModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UnitreeSportClient::call_sport_api_command_submit(self : UnitreeSportClient, cmd : UnitreeSportModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.call_sport_api_command(cmd) {
    None => (22, [])
    Some(req) => transport("unitree.command.submit", capability, memory_index, req)
  }
}

pub struct UnitreeLowLevelMotorClient {
  mut next_seq : UInt64
}
pub fn UnitreeLowLevelMotorClient::new() -> UnitreeLowLevelMotorClient { { next_seq: 1UL } }
pub fn UnitreeLowLevelMotorClient::publish_low_cmd_motor(self : UnitreeLowLevelMotorClient, cmd : UnitreeLowMotorCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UnitreeLowLevelMotorClient::publish_low_cmd_motor_submit(self : UnitreeLowLevelMotorClient, cmd : UnitreeLowMotorCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_low_cmd_motor(cmd) {
    None => (22, [])
    Some(req) => transport("unitree.command.submit", capability, memory_index, req)
  }
}

pub struct UnitreeVuiObstacleClient {
  mut next_seq : UInt64
}
pub fn UnitreeVuiObstacleClient::new() -> UnitreeVuiObstacleClient { { next_seq: 1UL } }
pub fn UnitreeVuiObstacleClient::configure_vui_and_avoidance(self : UnitreeVuiObstacleClient, cmd : UnitreeVuiAvoidCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UnitreeVuiObstacleClient::configure_vui_and_avoidance_submit(self : UnitreeVuiObstacleClient, cmd : UnitreeVuiAvoidCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.configure_vui_and_avoidance(cmd) {
    None => (22, [])
    Some(req) => transport("unitree.command.submit", capability, memory_index, req)
  }
}

pub struct UnitreeBmsTelemetryClient {
  mut next_seq : UInt64
}
pub fn UnitreeBmsTelemetryClient::new() -> UnitreeBmsTelemetryClient { { next_seq: 1UL } }
pub fn UnitreeBmsTelemetryClient::decode_bms_and_sport_state(self : UnitreeBmsTelemetryClient, cmd : UnitreeBmsSportTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UnitreeBmsTelemetryClient::decode_bms_and_sport_state_submit(self : UnitreeBmsTelemetryClient, cmd : UnitreeBmsSportTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_bms_and_sport_state(cmd) {
    None => (22, [])
    Some(req) => transport("unitree.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 19
pub let mujoco_nv : Int = 18
pub let mujoco_nu : Int = 12
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "SportClient::Init", "SportClient::Damp", "SportClient::BalanceStand",
  "SportClient::StandUp", "SportClient::StandDown", "SportClient::Move",
  "SportClient::Sit", "SportClient::RecoveryStand", "SportClient::SpeedLevel",
  "VuiClient::SetBrightness", "VuiClient::SetVolume", "ObstaclesAvoidClient::SwitchSet",
  "LowClient::PublishLowCmd", "LowStateSubscriber::Read", "BmsStateSubscriber::Read",
  "ImuStateSubscriber::Read"
]
pub let native_group_list : Array[String] = [
  "unitree_api", "unitree_go", "unitree_hg"
]
extern "c" fn wros_mbt_has_first_native_method() -> Int = "wros_plat_has_first_native_method"
extern "c" fn wros_mbt_verify_mujoco_protocol() -> Int = "wros_plat_verify_mujoco_protocol"
pub fn has_first_native_method() -> Bool { wros_mbt_has_first_native_method() == 1 }
pub fn verify_mujoco_protocol() -> Bool { wros_mbt_verify_mujoco_protocol() == 1 }
pub fn has_native_method(name : String) -> Bool {
  for i = 0; i < native_method_list.length(); i = i + 1 {
    if native_method_list[i] == name { return true }
  }
  false
}
pub fn has_native_group(name : String) -> Bool {
  for i = 0; i < native_group_list.length(); i = i + 1 {
    if native_group_list[i] == name { return true }
  }
  false
}
pub fn mujoco_admit_target_mrad(angle_mrad : Int) -> Bool {
  angle_mrad >= -1000 && angle_mrad <= 1000
}
pub fn mujoco_compute_pd_milli(target_mrad : Int, qpos_mrad : Int, qvel_mrad_s : Int) -> Int {
  let diff = target_mrad.to_int64() - qpos_mrad.to_int64()
  let num = 2000L * diff - 100L * qvel_mrad_s.to_int64()
  let q = num / 1000L
  if q > 1000L { return 1000 }
  if q < -1000L { return -1000 }
  q.to_int()
}
let mujoco_submit_template_288 : Array[Int] = [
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
]
fn wros_write_u64_le_arr(out : Array[Int], off : Int, v : UInt64) -> Unit {
  for i = 0; i < 8; i = i + 1 {
    out[off + i] = ((v >> (8 * i)) & 0xffUL).to_int()
  }
}
fn wros_mrad_f64_le_bytes(angle_mrad : Int) -> Array[Int] {
  if angle_mrad == 0 { return [0, 0, 0, 0, 0, 0, 0, 0] }
  let sign = if angle_mrad < 0 { 1 } else { 0 }
  let mut n = if angle_mrad < 0 { -angle_mrad } else { angle_mrad }
  let mut d = 1000
  let mut e = 0
  while n >= d * 2 { d = d * 2; e = e + 1 }
  while n < d { n = n * 2; e = e - 1 }
  n = n - d
  let mut hi20 = 0
  for _i = 0; _i < 20; _i = _i + 1 { n = n * 2; hi20 = hi20 * 2; if n >= d { hi20 = hi20 + 1; n = n - d } }
  let mut mid16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; mid16 = mid16 * 2; if n >= d { mid16 = mid16 + 1; n = n - d } }
  let mut lo16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; lo16 = lo16 * 2; if n >= d { lo16 = lo16 + 1; n = n - d } }
  if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1) {
    lo16 = lo16 + 1
    if lo16 == 65536 {
      lo16 = 0; mid16 = mid16 + 1
      if mid16 == 65536 { mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 { hi20 = 0; e = e + 1 } }
    }
  }
  let b45 = hi20 & 65535
  let b67 = (sign * 2048 + (e + 1023)) * 16 + ((hi20 >> 16) & 15)
  [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
}
pub fn mujoco_encode_driver_submit(seq : UInt64, deadline_ns : UInt64, angle_mrad : Int) -> Array[Int]? {
  if !mujoco_admit_target_mrad(angle_mrad) { return None }
  let out : Array[Int] = []
  for i = 0; i < 288; i = i + 1 { out.push(mujoco_submit_template_288[i]) }
  wros_write_u64_le_arr(out, 0, seq)
  wros_write_u64_le_arr(out, 8, deadline_ns)
  wros_write_u64_le_arr(out, 32, seq)
  let fb = wros_mrad_f64_le_bytes(angle_mrad)
  for i = 0; i < 8; i = i + 1 { out[256 + i] = fb[i] }
  wros_write_u64_le_arr(out, 280, deadline_ns)
  Some(out)
}
pub fn mujoco_decode_driver_result(frame : Array[Int]) -> (UInt64, UInt64, UInt64)? {
  if frame.length() < 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(frame[i]) { return None } }
  let mut st = 0UL; let mut bl = 0UL; let mut sq = 0UL
  for i = 0; i < 8; i = i + 1 {
    st = st | ((frame[i] & 0xff).to_uint64() << (8 * i))
    bl = bl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i))
    sq = sq | ((frame[16 + i] & 0xff).to_uint64() << (8 * i))
  }
  Some((st, bl, sq))
}

pub extern "C" fn wros_plat_encode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_encode_at"
pub extern "C" fn wros_plat_decode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_decode_at"
pub extern "C" fn wros_plat_feedback_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_submit_at"
pub extern "C" fn wros_plat_feedback_take_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_take_at"
pub extern "C" fn wros_plat_command_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_submit_at"
pub extern "C" fn wros_plat_command_result_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_result_at"