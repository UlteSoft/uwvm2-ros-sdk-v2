// Complete fourier RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
@_extern(c, "wros_plat_version")
public func wrosPlatformVersion() -> UInt32
@_extern(c, "wros_plat_profile")
public func wrosPlatformProfile() -> UInt32
@_extern(c, "wros_plat_agp_page_count")
public func wrosAgpPageCount(_ totalLen: UInt64, _ pageCap: UInt32) -> UInt64
@_extern(c, "wros_plat_recode_observation")
public func wrosRecodeObservation(_ src: UnsafeRawPointer, _ size: UInt,
    _ dst: UnsafeMutableRawPointer, _ capacity: UInt, _ reading: Int32, _ bits: UInt64) -> UInt
@_extern(c, "wros_plat_verify_robot")
public func wrosVerifyRobotClient() -> Int32
@_extern(c, "wros_plat_verify_agp")
public func wrosVerifyAgp() -> Int32
@_extern(c, "wros_plat_verify_parity")
public func wrosVerifyParity() -> Int32

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.fourier.v1"
public let wrosDefaultVersion: UInt32 = 262401
public let wrosDefaultProfileId: UInt32 = 2370013281
public let wrosProfileCount: UInt32 = 107
public let wrosWireTypeCount: UInt32 = 45
public let wrosOfficialRecordCount: UInt32 = 45
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 7172
public let wrosFeedbackRouteCount: UInt32 = 229
public let wrosCommandRouteCount: UInt32 = 6943
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_AURORA_CLIENT_0_1_1: UInt32 = 2892376631
public let WROS_PROFILE_AURORA_CLIENT_0_1_8: UInt32 = 2741378060
public let WROS_PROFILE_AURORA_1_3_0: UInt32 = 2011830247
public let WROS_PROFILE_AURORA_1_3_0_MAIN: UInt32 = 2376261751
public let WROS_PROFILE_AURORA_4_0_6: UInt32 = 3978289731
public let WROS_PROFILE_AURORA_4_0_6_INTEGRATION: UInt32 = 4240708892
public let WROS_PROFILE_AURORA_4_1_0: UInt32 = 2353235662
public let WROS_PROFILE_AURORA_4_1_1: UInt32 = 2370013281
public let WROS_PROFILE_AURORA_4_1_1_PREMERGE: UInt32 = 3803469215
public let WROS_PROFILE_DEXHAND_0_2_2: UInt32 = 2943553531
public let WROS_PROFILE_DEXHAND_0_2_4: UInt32 = 3044219245
public let WROS_PROFILE_DHX_0_0_2: UInt32 = 1420821209
public let WROS_PROFILE_DYNALINK_GR1_0_0_0: UInt32 = 1436029982
public let WROS_PROFILE_DYNALINK_GR2_0_0_0: UInt32 = 1218649427
public let WROS_PROFILE_DYNALINK_M4_0_0_0: UInt32 = 1017925311
public let WROS_PROFILE_DYNALINK_N1_4_0_0: UInt32 = 3786196247
public let WROS_PROFILE_FSA_CPP_2_0_0_2: UInt32 = 1514622335
public let WROS_PROFILE_FSA_CPP_3_0_0_15: UInt32 = 411255628
public let WROS_PROFILE_FSA_0_1_1: UInt32 = 578879137
public let WROS_PROFILE_FSA_0_2_4: UInt32 = 3668693491
public let WROS_PROFILE_FSA_0_2_6: UInt32 = 3702248729
public let WROS_PROFILE_FSA_0_2_7: UInt32 = 3685471110
public let WROS_PROFILE_FSA_0_2_8: UInt32 = 3870024919
public let WROS_PROFILE_FSA_0_2_9: UInt32 = 3853247300
public let WROS_PROFILE_FSA_0_3_1: UInt32 = 4174293867
public let WROS_PROFILE_FSA_0_3_10: UInt32 = 139968577
public let WROS_PROFILE_FSA_0_3_11: UInt32 = 123190958
public let WROS_PROFILE_FSA_0_3_12: UInt32 = 106413339
public let WROS_PROFILE_FSA_0_3_13: UInt32 = 89635720
public let WROS_PROFILE_FSA_0_3_14: UInt32 = 207079053
public let WROS_PROFILE_FSA_0_3_15: UInt32 = 190301434
public let WROS_PROFILE_FSA_0_3_16: UInt32 = 173523815
public let WROS_PROFILE_FSA_0_3_17: UInt32 = 156746196
public let WROS_PROFILE_FSA_0_3_2: UInt32 = 4191071486
public let WROS_PROFILE_FSA_0_3_3: UInt32 = 4207849105
public let WROS_PROFILE_FSA_0_3_6: UInt32 = 4258181962
public let WROS_PROFILE_FSA_0_3_7: UInt32 = 4274959581
public let WROS_PROFILE_FSA_0_3_8: UInt32 = 4023295296
public let WROS_PROFILE_FSA_0_3_9: UInt32 = 4040072915
public let WROS_PROFILE_GRX_CLIENT_0_1_0: UInt32 = 2637727115
public let WROS_PROFILE_GRX_CLIENT_0_1_1: UInt32 = 2620949496
public let WROS_PROFILE_GRX_CLIENT_0_1_1_RC_3: UInt32 = 3537502543
public let WROS_PROFILE_GRX_CLIENT_0_1_1_RC_6: UInt32 = 3453614448
public let WROS_PROFILE_GRX_CLIENT_0_1_2: UInt32 = 2671282353
public let WROS_PROFILE_GRX_CLIENT_0_1_3: UInt32 = 2654504734
public let WROS_PROFILE_GRX_CLIENT_0_1_4: UInt32 = 2704837591
public let WROS_PROFILE_GRX_CLIENT_0_1_5: UInt32 = 2688059972
public let WROS_PROFILE_GRX_CLIENT_0_2_0_DEVEL: UInt32 = 2570195493
public let WROS_PROFILE_GRX_CLIENT_0_2_0_MAIN: UInt32 = 4250951320
public let WROS_PROFILE_GRX_CLIENT_0_2_0A1: UInt32 = 2055065136
public let WROS_PROFILE_GRX_CLIENT_0_2_0A3: UInt32 = 2088620374
public let WROS_PROFILE_GRX_CLIENT_0_2_0A4: UInt32 = 2138953231
public let WROS_PROFILE_GRX_CLIENT_0_2_0A5: UInt32 = 2122175612
public let WROS_PROFILE_GRX_CLIENT_0_2_0A6: UInt32 = 2172508469
public let WROS_PROFILE_GRX_CLIENT_0_2_0A7: UInt32 = 2155730850
public let WROS_PROFILE_GRX_CLIENT_0_2_0A8: UInt32 = 2206063707
public let WROS_PROFILE_GRX_DDS_0_1_0B0: UInt32 = 89502285
public let WROS_PROFILE_GRX_DDS_0_1_2B0: UInt32 = 3666791687
public let WROS_PROFILE_GRX_DDS_0_1_3B0: UInt32 = 3818782136
public let WROS_PROFILE_GRX_DDS_0_1_4B0: UInt32 = 1216222561
public let WROS_PROFILE_GRX_DDS_0_1_5B0: UInt32 = 3795812666
public let WROS_PROFILE_GRX_DDS_0_1_6B0: UInt32 = 2645976731
public let WROS_PROFILE_GRX_DDS_0_1_7B0: UInt32 = 660877708
public let WROS_PROFILE_GRX_DDS_0_1_8B0: UInt32 = 2353285429
public let WROS_PROFILE_GRX_DDS_0_1_9B0: UInt32 = 627565646
public let WROS_PROFILE_GRX_DDS_0_2_1A0: UInt32 = 2549930728
public let WROS_PROFILE_GRX_DDS_0_2_2A0: UInt32 = 1206630649
public let WROS_PROFILE_GRX_DDS_0_2_3A0: UInt32 = 986543986
public let WROS_PROFILE_GRX_DDS_0_2_3B0: UInt32 = 885731177
public let WROS_PROFILE_GRX_DDS_0_2_4A0: UInt32 = 1643297115
public let WROS_PROFILE_GRX_DDS_0_2_4B0: UInt32 = 3488290752
public let WROS_PROFILE_GRX_DDS_0_2_5_DEV1: UInt32 = 3026990059
public let WROS_PROFILE_GRX_DDS_0_2_5B0: UInt32 = 1178422479
public let WROS_PROFILE_GRX_DDS_0_2_6_DEV1: UInt32 = 3331445604
public let WROS_PROFILE_GRX_DDS_0_2_6_DEV2: UInt32 = 3381778461
public let WROS_PROFILE_GRX_DDS_0_2_6B0: UInt32 = 2328258414
public let WROS_PROFILE_GRX_DDS_0_2_7A0: UInt32 = 2007358942
public let WROS_PROFILE_GRX_DDS_0_2_7B0: UInt32 = 1906546133
public let WROS_PROFILE_GRX_DDS_0_2_8_DEV1: UInt32 = 962966290
public let WROS_PROFILE_GRX_DDS_0_2_8A0: UInt32 = 2622535367
public let WROS_PROFILE_GRX_DDS_0_2_8B0: UInt32 = 172561708
public let WROS_PROFILE_GRX_DEPLOY_0_0_0: UInt32 = 1209231448
public let WROS_PROFILE_NOETIC_0_0_0: UInt32 = 2478883527
public let WROS_PROFILE_NOETIC_0_0_0_FEATURE_STAND: UInt32 = 3090560993
public let WROS_PROFILE_ROCS_1_1_3: UInt32 = 2261680913
public let WROS_PROFILE_ROCS_1_1_4: UInt32 = 2278458532
public let WROS_PROFILE_ROCS_1_2_0: UInt32 = 341653109
public let WROS_PROFILE_ROCS_1_2_1: UInt32 = 324875490
public let WROS_PROFILE_ROCS_1_2_2: UInt32 = 308097871
public let WROS_PROFILE_ROCS_1_2_3: UInt32 = 291320252
public let WROS_PROFILE_ROCS_1_2_4: UInt32 = 274542633
public let WROS_PROFILE_ROCS_1_2_6: UInt32 = 240987395
public let WROS_PROFILE_ROCS_1_2_7: UInt32 = 224209776
public let WROS_PROFILE_ROCS_1_2_8: UInt32 = 475874061
public let WROS_PROFILE_ROCS_1_3_0: UInt32 = 2910900622
public let WROS_PROFILE_ROCS_1_3_1: UInt32 = 2927678241
public let WROS_PROFILE_ROCS_1_3_10: UInt32 = 3318498243
public let WROS_PROFILE_ROCS_1_3_11: UInt32 = 3301720624
public let WROS_PROFILE_ROCS_1_3_2: UInt32 = 2877345384
public let WROS_PROFILE_ROCS_1_3_3: UInt32 = 2894123003
public let WROS_PROFILE_ROCS_1_3_4: UInt32 = 2978011098
public let WROS_PROFILE_ROCS_1_3_5: UInt32 = 2994788717
public let WROS_PROFILE_ROCS_1_3_6: UInt32 = 2944455860
public let WROS_PROFILE_ROCS_1_3_7: UInt32 = 2961233479
public let WROS_PROFILE_ROCS_1_3_8: UInt32 = 2776679670
public let WROS_PROFILE_ROCS_1_3_9: UInt32 = 2793457289
public let WROS_PROFILE_WEBOTS_0_0_1: UInt32 = 2437704512
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: UInt32 = 55612778
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: UInt32 = 266683178
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: UInt32 = 291363906
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: UInt32 = 330320585
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: UInt32 = 365132990
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: UInt32 = 439292324
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: UInt32 = 533032029
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: UInt32 = 576723152
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: UInt32 = 769455799
public let WROS_WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: UInt32 = 869664793
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: UInt32 = 995209720
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: UInt32 = 1180376929
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: UInt32 = 1188020143
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: UInt32 = 1201726192
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: UInt32 = 1260248895
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: UInt32 = 1520577427
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: UInt32 = 1602578552
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: UInt32 = 1616528380
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: UInt32 = 1764886989
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: UInt32 = 1799113704
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: UInt32 = 1983510070
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: UInt32 = 2112844464
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: UInt32 = 2245434116
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: UInt32 = 2283311854
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: UInt32 = 2375212114
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: UInt32 = 2486149816
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: UInt32 = 2565791024
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: UInt32 = 2728161305
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: UInt32 = 2734410941
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: UInt32 = 2788916863
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: UInt32 = 2954359500
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: UInt32 = 3088926404
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: UInt32 = 3236017369
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: UInt32 = 3236428031
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: UInt32 = 3326552388
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: UInt32 = 3355762774
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: UInt32 = 3577675531
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: UInt32 = 3627151910
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: UInt32 = 4017605162
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: UInt32 = 4069950077
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: UInt32 = 4158059459
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: UInt32 = 4186617398
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: UInt32 = 4189478350
public let WROS_WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: UInt32 = 4255332106
public let WROS_WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: UInt32 = 4294830324
public let WROS_CONST_FOURIER_FSMSTATE_PASSIVE: Int32 = 0
public let WROS_CONST_FOURIER_FSMSTATE_PD_STAND: Int32 = 1
public let WROS_CONST_FOURIER_FSMSTATE_WALK: Int32 = 2
public let WROS_CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: Int32 = 10
public let WROS_CONST_FOURIER_UPPERBODYMODE_IDLE: Int32 = 0
public let WROS_CONST_FOURIER_UPPERBODYMODE_ACTUATED: Int32 = 1
public let WROS_CONST_FOURIER_HANDSIDE_LEFT: Int32 = 0
public let WROS_CONST_FOURIER_HANDSIDE_RIGHT: Int32 = 1
public let WROS_CONST_FOURIER_CONTROLMODE_TORQUE: Int32 = 0
public let WROS_CONST_FOURIER_CONTROLMODE_VELOCITY: Int32 = 1
public let WROS_CONST_FOURIER_CONTROLMODE_POSITION: Int32 = 2
public let WROS_CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: Int32 = 3
public let WROS_CONST_FOURIER_AURORASTATUS_OK: Int32 = 0

@_extern(c, "wros_plat_dom_dof")
public func wrosDomainDofQuery() -> UInt32
@_extern(c, "wros_plat_dom_control_hz")
public func wrosDomainControlHzQuery() -> UInt32
@_extern(c, "wros_plat_verify_domain_workflow")
public func wrosVerifyDomainWorkflow() -> Int32
@_extern(c, "wros_plat_has_first_native_method")
public func wrosHasFirstNativeMethod() -> Int32
@_extern(c, "wros_plat_has_native_method_n")
private func raw_wros_has_native_method_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_has_native_group_n")
private func raw_wros_has_native_group_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_mujoco_admit_target_mrad")
public func wrosMujocoAdmitTargetMrad(_ angleMrad: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_compute_pd_milli")
public func wrosMujocoComputePdMilli(_ targetMrad: Int32, _ qposMrad: Int32, _ qvelMradS: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_encode_driver_submit")
public func wrosMujocoEncodeDriverSubmit(_ seq: UInt64, _ deadlineNs: UInt64, _ angleMrad: Int32, _ out: UnsafeMutablePointer<UInt8>, _ cap: Int) -> Int
@_extern(c, "wros_plat_mujoco_decode_driver_result")
public func wrosMujocoDecodeDriverResult(_ frame: UnsafePointer<UInt8>, _ len: Int, _ statusOut: UnsafeMutablePointer<UInt64>, _ bodyLenOut: UnsafeMutablePointer<UInt64>, _ seqOut: UnsafeMutablePointer<UInt64>) -> Int32
@_extern(c, "wros_plat_verify_mujoco_protocol")
public func wrosVerifyMujocoProtocol() -> Int32
public func wrosHasNativeMethod(_ name: StaticString) -> Bool { raw_wros_has_native_method_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public func wrosHasNativeGroup(_ name: StaticString) -> Bool { raw_wros_has_native_group_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public let wrosDomainDof: UInt32 = 32
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 30
public let wrosMujocoNv: Int32 = 29
public let wrosMujocoNu: Int32 = 23
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "AuroraClient::Init"
public let FOURIER_FSM_PASSIVE: Int32 = 0
public let FOURIER_FSM_STAND_UP: Int32 = 1
public let FOURIER_FSM_WALK: Int32 = 2
public let FOURIER_FSM_RL_CONTROL: Int32 = 10
public let FOURIER_PD_LOW_LEVEL: Int32 = 1
public let FOURIER_HAND_LEFT: Int32 = 0
public let FOURIER_HAND_RIGHT: Int32 = 1
public let FOURIER_UPPER_ACTIVE: Int32 = 1

@frozen public struct FourierFsmStateCmd {
    public static let magic: Int32 = 1464995073
    public var fsmStateCode: Int32
    public var upperModeCode: Int32
    public var vxCmdMmS: Int32
    public var vyawMradS: Int32
    public var safetyStandBit: Int32
    public init(fsmStateCode: Int32, upperModeCode: Int32, vxCmdMmS: Int32, vyawMradS: Int32, safetyStandBit: Int32) {
        self.fsmStateCode = fsmStateCode
        self.upperModeCode = upperModeCode
        self.vxCmdMmS = vxCmdMmS
        self.vyawMradS = vyawMradS
        self.safetyStandBit = safetyStandBit
    }
    public static func sample() -> FourierFsmStateCmd {
        return FourierFsmStateCmd(fsmStateCode: 2, upperModeCode: 1, vxCmdMmS: 500, vyawMradS: 0, safetyStandBit: 1)
    }
    public func validate() -> Bool {
        if fsmStateCode < 0 || fsmStateCode > 12 { return false }
        if upperModeCode < 0 || upperModeCode > 4 { return false }
        if vxCmdMmS < -1500 || vxCmdMmS > 2000 { return false }
        if vyawMradS < -1500 || vyawMradS > 1500 { return false }
        if safetyStandBit < 0 || safetyStandBit > 1 { return false }
        return true
    }
}

@frozen public struct FourierWholeBodyPdCmd {
    public static let magic: Int32 = 1464995074
    public var bodySegmentCode: Int32
    public var jointIndex: Int32
    public var qDesMrad: Int32
    public var dqDesMradS: Int32
    public var kpGainMilli: Int32
    public init(bodySegmentCode: Int32, jointIndex: Int32, qDesMrad: Int32, dqDesMradS: Int32, kpGainMilli: Int32) {
        self.bodySegmentCode = bodySegmentCode
        self.jointIndex = jointIndex
        self.qDesMrad = qDesMrad
        self.dqDesMradS = dqDesMradS
        self.kpGainMilli = kpGainMilli
    }
    public static func sample() -> FourierWholeBodyPdCmd {
        return FourierWholeBodyPdCmd(bodySegmentCode: 0, jointIndex: 5, qDesMrad: 250, dqDesMradS: 400, kpGainMilli: 120000)
    }
    public func validate() -> Bool {
        if bodySegmentCode < 0 || bodySegmentCode > 4 { return false }
        if jointIndex < 0 || jointIndex > 31 { return false }
        if qDesMrad < -3142 || qDesMrad > 3142 { return false }
        if dqDesMradS < -8000 || dqDesMradS > 8000 { return false }
        if kpGainMilli < 0 || kpGainMilli > 600000 { return false }
        return true
    }
}

@frozen public struct FourierDexHandCmd {
    public static let magic: Int32 = 1464995075
    public var handSideCode: Int32
    public var fingerIdx: Int32
    public var anglePermille: Int32
    public var forceCapMn: Int32
    public var speedPermille: Int32
    public init(handSideCode: Int32, fingerIdx: Int32, anglePermille: Int32, forceCapMn: Int32, speedPermille: Int32) {
        self.handSideCode = handSideCode
        self.fingerIdx = fingerIdx
        self.anglePermille = anglePermille
        self.forceCapMn = forceCapMn
        self.speedPermille = speedPermille
    }
    public static func sample() -> FourierDexHandCmd {
        return FourierDexHandCmd(handSideCode: 1, fingerIdx: 0, anglePermille: 650, forceCapMn: 6000, speedPermille: 500)
    }
    public func validate() -> Bool {
        if handSideCode < 0 || handSideCode > 1 { return false }
        if fingerIdx < 0 || fingerIdx > 5 { return false }
        if anglePermille < 0 || anglePermille > 1000 { return false }
        if forceCapMn < 200 || forceCapMn > 20000 { return false }
        if speedPermille < 10 || speedPermille > 1000 { return false }
        return true
    }
}

@frozen public struct FourierAuroraTelemetry {
    public static let magic: Int32 = 1464995076
    public var fsmStateCode: Int32
    public var baseVxMmS: Int32
    public var jointQMrad: Int32
    public var imuPitchMrad: Int32
    public var battSocPct: Int32
    public init(fsmStateCode: Int32, baseVxMmS: Int32, jointQMrad: Int32, imuPitchMrad: Int32, battSocPct: Int32) {
        self.fsmStateCode = fsmStateCode
        self.baseVxMmS = baseVxMmS
        self.jointQMrad = jointQMrad
        self.imuPitchMrad = imuPitchMrad
        self.battSocPct = battSocPct
    }
    public static func sample() -> FourierAuroraTelemetry {
        return FourierAuroraTelemetry(fsmStateCode: 2, baseVxMmS: 495, jointQMrad: 248, imuPitchMrad: 15, battSocPct: 91)
    }
    public func validate() -> Bool {
        if fsmStateCode < 0 || fsmStateCode > 12 { return false }
        if baseVxMmS < -2000 || baseVxMmS > 2500 { return false }
        if jointQMrad < -3142 || jointQMrad > 3142 { return false }
        if imuPitchMrad < -1570 || imuPitchMrad > 1570 { return false }
        if battSocPct < 0 || battSocPct > 100 { return false }
        return true
    }
}

@_extern(c, "wros_plat_fourier_fsm_lifecycle_client_set_aurora_fsm_state")
private func raw_wros_plat_fourier_fsm_lifecycle_client_set_aurora_fsm_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FourierFsmLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setAuroraFsmState(_ cmd: FourierFsmStateCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.fsmStateCode, cmd.upperModeCode, cmd.vxCmdMmS, cmd.vyawMradS, cmd.safetyStandBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fourier_fsm_lifecycle_client_set_aurora_fsm_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setAuroraFsmState(_ cmd: FourierFsmStateCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setAuroraFsmState(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fourier_whole_body_pd_client_set_joint_pd_command")
private func raw_wros_plat_fourier_whole_body_pd_client_set_joint_pd_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FourierWholeBodyPdClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setJointPdCommand(_ cmd: FourierWholeBodyPdCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.bodySegmentCode, cmd.jointIndex, cmd.qDesMrad, cmd.dqDesMradS, cmd.kpGainMilli)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fourier_whole_body_pd_client_set_joint_pd_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setJointPdCommand(_ cmd: FourierWholeBodyPdCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setJointPdCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fourier_dex_hand_client_set_dex_hand_fingers")
private func raw_wros_plat_fourier_dex_hand_client_set_dex_hand_fingers(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FourierDexHandClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setDexHandFingers(_ cmd: FourierDexHandCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.handSideCode, cmd.fingerIdx, cmd.anglePermille, cmd.forceCapMn, cmd.speedPermille)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fourier_dex_hand_client_set_dex_hand_fingers(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setDexHandFingers(_ cmd: FourierDexHandCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setDexHandFingers(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fourier_aurora_telemetry_client_decode_aurora_state")
private func raw_wros_plat_fourier_aurora_telemetry_client_decode_aurora_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FourierAuroraTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeAuroraState(_ cmd: FourierAuroraTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.fsmStateCode, cmd.baseVxMmS, cmd.jointQMrad, cmd.imuPitchMrad, cmd.battSocPct)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fourier_aurora_telemetry_client_decode_aurora_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeAuroraState(_ cmd: FourierAuroraTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeAuroraState(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_encode_at")
public func wros_plat_encode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_decode_at")
public func wros_plat_decode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_submit_at")
public func wros_plat_feedback_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_take_at")
public func wros_plat_feedback_take_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_submit_at")
public func wros_plat_command_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_result_at")
public func wros_plat_command_result_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
