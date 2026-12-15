export interface Wrs1Observation {
  kind: 'WRS1';
  profile: number;
  stamp_ns: string;
  name: string[];
  position: number[];
  velocity: number[];
  effort: number[];
}

export interface Wrj1Observation {
  kind: 'WRJ1';
  profile: number;
  sec: number;
  nanosec: number;
  frame_id: string;
  name: string[];
  position: number[];
  velocity: number[];
  effort: number[];
}

export interface Wdo1Observation {
  kind: 'WDO1';
  profile: number;
  time: number;
  error: boolean;
  battery_charge: number;
  base_translation: number[];
  base_orientation: number[];
  base_linear_velocity: number[];
  base_angular_velocity: number[];
  imu_orientation: number[];
  imu_angular_velocity: number[];
  imu_linear_acceleration: number[];
  imu_magnetic_field: number[];
  motor_position: number[];
  motor_velocity: number[];
  motor_torque: number[];
  joint_position: number[];
  joint_velocity: number[];
}

export type RobotStateObservation =
  | Wrs1Observation
  | Wrj1Observation
  | Wdo1Observation;

export function decode_state(
  bytes: Uint8Array,
  expected_profile_id: number
): RobotStateObservation | null;
