use wros_robot::{profiles, DigitObservation, JointState};

#[test]
fn full_joint_state_preserves_all_channel_combinations() {
    for profile in [
        profiles::TESLA_OPTIMUS_SITE_FULL,
        profiles::BOSTON_DYNAMICS_ATLAS_SITE_FULL,
        profiles::BOSTON_DYNAMICS_STRETCH_SITE_FULL,
        profiles::AGILITY_DIGIT_SITE_FULL,
    ] {
        for flags in 0u16..8 {
            let mut frame = b"WRJ1".to_vec();
            frame.extend(profile.to_le_bytes());
            frame.extend((-2i32).to_le_bytes());
            frame.extend(900_000_000u32.to_le_bytes());
            frame.extend(1u16.to_le_bytes());
            frame.extend(flags.to_le_bytes());
            frame.extend([3, 0, 0, 0]);
            frame.extend("轴".as_bytes());
            frame.extend([1, b'x']);
            for flag in [1u16, 2, 4] {
                if flags & flag != 0 {
                    frame.extend(f64::from(flag).to_le_bytes());
                }
            }
            let state = JointState::decode(profile, &frame).unwrap();
            assert_eq!((state.sec, state.nanosec), (-2, 900_000_000));
            assert_eq!(state.frame_id, "轴");
            assert_eq!(state.names(), ["x"]);
            assert_eq!(state.position(0), (flags & 1 != 0).then_some(1.0));
            assert_eq!(state.velocity(0), (flags & 2 != 0).then_some(2.0));
            assert_eq!(state.effort(0), (flags & 4 != 0).then_some(4.0));
            assert_eq!(state.position(usize::MAX), None);
            for n in 0..frame.len() {
                assert!(JointState::decode(profile, &frame[..n]).is_err());
            }
            assert!(JointState::decode(profile ^ 1, &frame).is_err());
            if flags != 0 {
                frame[29..37].copy_from_slice(&f64::NAN.to_le_bytes());
                assert!(JointState::decode(profile, &frame).is_err());
            }
            frame[24] = 0;
            assert!(JointState::decode(profile, &frame).is_err());
        }
    }
}

#[test]
fn digit_checks_bounds_and_retains_native_order() {
    let mut frame = b"WDO1".to_vec();
    frame.extend(profiles::AGILITY_DIGIT_OBSERVATION.to_le_bytes());
    frame.extend([1, 0, 76, 0, 0, 0, 0, 0]);
    for n in 0..107 {
        frame.extend(f64::from(n).to_le_bytes());
    }
    let data = DigitObservation::decode(&frame).unwrap();
    assert!(data.error);
    assert_eq!(data.battery_charge, 76);
    assert_eq!(data.base_orientation, [4., 5., 6., 7.]);
    assert_eq!(data.motor_position[0], 27.);
    assert_eq!(data.joint_velocity[9], 106.);
    for n in 0..frame.len() {
        assert!(DigitObservation::decode(&frame[..n]).is_err());
    }
    for i in [4, 8, 10, 12, 23] {
        let mut bad = frame.clone();
        bad[i] ^= 128;
        assert!(DigitObservation::decode(&bad).is_err());
    }
    frame[864..].copy_from_slice(&f64::INFINITY.to_le_bytes());
    assert!(DigitObservation::decode(&frame).is_err());
}
