// Complete realman F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.JointError <> expected.JointError then failwith "JointError"
        if actual.Dof <> expected.Dof then failwith "Dof"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x01uy; 0x02uy; 0x02uy |]
    let reenc = Array.zeroCreate<byte> 13
    let rn = encodeObservation (sampleObservation ()) reenc
    if rn <> sampleFrame.Length || reenc <> sampleFrame then failwith "encode"

    let payload = [| 0x11uy; 0x22uy; 0x33uy; 0x44uy |]
    let env = Array.zeroCreate<byte> 12
    if encodeCommandEnvelope 42UL payload env <> 12 then failwith "env enc"
    match decodeFeedbackEnvelope env with
    | Some (seq, back) when seq = 42UL && back = payload -> ()
    | _ -> failwith "env dec"
    if (decodeFeedbackEnvelope (Array.zeroCreate<byte> 7)).IsSome then failwith "short"

    let client = RobotClient(0u, 0UL)
    if client.Version() <> defaultVersion then failwith "version"
    if client.Profile() <> defaultProfileId then failwith "profile"
    let gbuf = Array.zeroCreate<byte> 73
    let wbuf = Array.zeroCreate<byte> 77
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 7 || domainControlHz <> 500 || REALMAN_ARM_DISABLED <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "rm_ros_interfaces/Jointerrorcode") then failwith "rec"
    if not (hasRoute "/realman/read") then failwith "route"
    if not (hasNativeMethod "RM_Arm::rm_create_robot_arm") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "rm_ros_interfaces") then failwith "ng"
    let sub_RealmanArmStateClient = RealmanArmStateClient(client)
    let cmd_RealmanArmStateClient = RealmanArmEnableCmd.Sample()
    let bad_RealmanArmStateClient = { cmd_RealmanArmStateClient with ArmEnableBit = 8 }
    let w24_RealmanArmStateClient = Array.zeroCreate<byte> 24
    let rb_RealmanArmStateClient = Array.zeroCreate<byte> 32
    if bad_RealmanArmStateClient.Validate() || bad_RealmanArmStateClient.Encode(w24_RealmanArmStateClient) >= 0 then failwith "bad_val"
    let (bst_RealmanArmStateClient, _) = sub_RealmanArmStateClient.SetArmPowerAndCollision(bad_RealmanArmStateClient, rb_RealmanArmStateClient)
    if bst_RealmanArmStateClient <> 22u || sub_RealmanArmStateClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RealmanArmStateClient.Validate()) || cmd_RealmanArmStateClient.Encode(w24_RealmanArmStateClient) <> 24 then failwith "cmd_enc"
    match RealmanArmEnableCmd.Decode(w24_RealmanArmStateClient) with
    | Some d when d.ArmEnableBit = cmd_RealmanArmStateClient.ArmEnableBit -> ()
    | _ -> failwith "cmd_dec"
    if (RealmanArmEnableCmd.Decode(w24_RealmanArmStateClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RealmanArmStateClient.[0] <- w24_RealmanArmStateClient.[0] ^^^ 0xffuy
    if (RealmanArmEnableCmd.Decode(w24_RealmanArmStateClient)).IsSome then failwith "magic24"
    let (ost_RealmanArmStateClient, _) = sub_RealmanArmStateClient.SetArmPowerAndCollision(cmd_RealmanArmStateClient, rb_RealmanArmStateClient)
    if ost_RealmanArmStateClient = 0u || sub_RealmanArmStateClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RealmanCanfdMoveClient = RealmanCanfdMoveClient(client)
    let cmd_RealmanCanfdMoveClient = RealmanMoveJServoCmd.Sample()
    let bad_RealmanCanfdMoveClient = { cmd_RealmanCanfdMoveClient with CmdKindCode = 18 }
    let w24_RealmanCanfdMoveClient = Array.zeroCreate<byte> 24
    let rb_RealmanCanfdMoveClient = Array.zeroCreate<byte> 32
    if bad_RealmanCanfdMoveClient.Validate() || bad_RealmanCanfdMoveClient.Encode(w24_RealmanCanfdMoveClient) >= 0 then failwith "bad_val"
    let (bst_RealmanCanfdMoveClient, _) = sub_RealmanCanfdMoveClient.SendMovejCanfd(bad_RealmanCanfdMoveClient, rb_RealmanCanfdMoveClient)
    if bst_RealmanCanfdMoveClient <> 22u || sub_RealmanCanfdMoveClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RealmanCanfdMoveClient.Validate()) || cmd_RealmanCanfdMoveClient.Encode(w24_RealmanCanfdMoveClient) <> 24 then failwith "cmd_enc"
    match RealmanMoveJServoCmd.Decode(w24_RealmanCanfdMoveClient) with
    | Some d when d.CmdKindCode = cmd_RealmanCanfdMoveClient.CmdKindCode -> ()
    | _ -> failwith "cmd_dec"
    if (RealmanMoveJServoCmd.Decode(w24_RealmanCanfdMoveClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RealmanCanfdMoveClient.[0] <- w24_RealmanCanfdMoveClient.[0] ^^^ 0xffuy
    if (RealmanMoveJServoCmd.Decode(w24_RealmanCanfdMoveClient)).IsSome then failwith "magic24"
    let (ost_RealmanCanfdMoveClient, _) = sub_RealmanCanfdMoveClient.SendMovejCanfd(cmd_RealmanCanfdMoveClient, rb_RealmanCanfdMoveClient)
    if ost_RealmanCanfdMoveClient = 0u || sub_RealmanCanfdMoveClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RealmanForceGripperClient = RealmanForceGripperClient(client)
    let cmd_RealmanForceGripperClient = RealmanForceGripperCmd.Sample()
    let bad_RealmanForceGripperClient = { cmd_RealmanForceGripperClient with EffectorOpCode = 15 }
    let w24_RealmanForceGripperClient = Array.zeroCreate<byte> 24
    let rb_RealmanForceGripperClient = Array.zeroCreate<byte> 32
    if bad_RealmanForceGripperClient.Validate() || bad_RealmanForceGripperClient.Encode(w24_RealmanForceGripperClient) >= 0 then failwith "bad_val"
    let (bst_RealmanForceGripperClient, _) = sub_RealmanForceGripperClient.PickGripperAndZeroForce(bad_RealmanForceGripperClient, rb_RealmanForceGripperClient)
    if bst_RealmanForceGripperClient <> 22u || sub_RealmanForceGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RealmanForceGripperClient.Validate()) || cmd_RealmanForceGripperClient.Encode(w24_RealmanForceGripperClient) <> 24 then failwith "cmd_enc"
    match RealmanForceGripperCmd.Decode(w24_RealmanForceGripperClient) with
    | Some d when d.EffectorOpCode = cmd_RealmanForceGripperClient.EffectorOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (RealmanForceGripperCmd.Decode(w24_RealmanForceGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RealmanForceGripperClient.[0] <- w24_RealmanForceGripperClient.[0] ^^^ 0xffuy
    if (RealmanForceGripperCmd.Decode(w24_RealmanForceGripperClient)).IsSome then failwith "magic24"
    let (ost_RealmanForceGripperClient, _) = sub_RealmanForceGripperClient.PickGripperAndZeroForce(cmd_RealmanForceGripperClient, rb_RealmanForceGripperClient)
    if ost_RealmanForceGripperClient = 0u || sub_RealmanForceGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RealmanRealtimeTelemetryClient = RealmanRealtimeTelemetryClient(client)
    let cmd_RealmanRealtimeTelemetryClient = RealmanArmTelemetry.Sample()
    let bad_RealmanRealtimeTelemetryClient = { cmd_RealmanRealtimeTelemetryClient with ArmErrCode = 99999 }
    let w24_RealmanRealtimeTelemetryClient = Array.zeroCreate<byte> 24
    let rb_RealmanRealtimeTelemetryClient = Array.zeroCreate<byte> 32
    if bad_RealmanRealtimeTelemetryClient.Validate() || bad_RealmanRealtimeTelemetryClient.Encode(w24_RealmanRealtimeTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_RealmanRealtimeTelemetryClient, _) = sub_RealmanRealtimeTelemetryClient.DecodeJointErrorAndState(bad_RealmanRealtimeTelemetryClient, rb_RealmanRealtimeTelemetryClient)
    if bst_RealmanRealtimeTelemetryClient <> 22u || sub_RealmanRealtimeTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RealmanRealtimeTelemetryClient.Validate()) || cmd_RealmanRealtimeTelemetryClient.Encode(w24_RealmanRealtimeTelemetryClient) <> 24 then failwith "cmd_enc"
    match RealmanArmTelemetry.Decode(w24_RealmanRealtimeTelemetryClient) with
    | Some d when d.ArmErrCode = cmd_RealmanRealtimeTelemetryClient.ArmErrCode -> ()
    | _ -> failwith "cmd_dec"
    if (RealmanArmTelemetry.Decode(w24_RealmanRealtimeTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RealmanRealtimeTelemetryClient.[0] <- w24_RealmanRealtimeTelemetryClient.[0] ^^^ 0xffuy
    if (RealmanArmTelemetry.Decode(w24_RealmanRealtimeTelemetryClient)).IsSome then failwith "magic24"
    let (ost_RealmanRealtimeTelemetryClient, _) = sub_RealmanRealtimeTelemetryClient.DecodeJointErrorAndState(cmd_RealmanRealtimeTelemetryClient, rb_RealmanRealtimeTelemetryClient)
    if ost_RealmanRealtimeTelemetryClient = 0u || sub_RealmanRealtimeTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = RealmanMoveJServoCmd.Sample()
    let b3 = RealmanArmTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (RealmanMoveJServoCmd.Decode(reasm.[0 .. 23]), RealmanArmTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.CmdKindCode = b1.CmdKindCode && d3.ArmErrCode = b3.ArmErrCode -> ()
        | _ -> failwith "reasm"
    | _ -> failwith "ap_dec"
    if (decodeAgpPage ap0.[0 .. 22]).IsSome then failwith "agp short"
    ap0.[0] <- 0x42uy
    if (decodeAgpPage ap0).IsSome then failwith "agp magic"
    if mujocoSubmitBytes <> 288 || mujocoResultBytes <> 40 || not (mujocoAdmitTargetMrad 500) || mujocoAdmitTargetMrad 2000 then failwith "mj_meta"
    if mujocoComputePdMilli 500 100 200 <> 780 || mujocoComputePdMilli -500 100 200 <> -1000 then failwith "mj_pd"
    let mjBuf = Array.zeroCreate<byte> 288
    if mujocoEncodeDriverSubmit 7UL 1000000UL 2000 mjBuf >= 0 then failwith "mj_rej"
    if mujocoEncodeDriverSubmit 7UL 1000000UL 500 mjBuf <> 288 || mjBuf.[262] <> 0xe0uy || mjBuf.[263] <> 0x3fuy then failwith "mj_enc"
    let mjR40 = Array.zeroCreate<byte> 40
    mjR40.[8] <- 16uy; mjR40.[16] <- 7uy
    match mujocoDecodeDriverResult mjR40 with
    | Some r when r.RemoteStatus = 0UL && r.BodyLen = 16UL && r.EchoedSeq = 7UL -> ()
    | _ -> failwith "mj_dec"
    if (mujocoDecodeDriverResult mjR40.[0 .. 22]).IsSome then failwith "mj_short"
    0
