// Complete franka F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Position <> expected.Position then failwith "Position"
        if actual.DesiredPosition <> expected.DesiredPosition then failwith "DesiredPosition"
        if actual.CommandedPosition <> expected.CommandedPosition then failwith "CommandedPosition"
        if actual.CommandedVelocity <> expected.CommandedVelocity then failwith "CommandedVelocity"
        if actual.CommandedAcceleration <> expected.CommandedAcceleration then failwith "CommandedAcceleration"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xf2uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xe8uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xa0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xb0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 84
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
    let gbuf = Array.zeroCreate<byte> 81
    let wbuf = Array.zeroCreate<byte> 85
    let (st1, gw) = client.DecodeWire(26861737u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(26861737u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(26861737u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    let (st4, _) = client.RtValidate(26861737UL, wsWire, gbuf)
    if st4 <> 0u then failwith "rtValidate"
    ignore (client.RtCompute(26861737UL, wsWire.[0 .. min wsWire.Length 168 - 1], gbuf))
    if domainDof <> 7 || domainControlHz <> 1000 || FRANKA_MODE_OTHER <> 0 then failwith "dom_meta"
    if wireTypeCount <> 172 || officialRecordCount <> 200 || routeCount <> 13431 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "unique_identifier_msgs/msg/UUID") then failwith "rec"
    if not (hasRoute "/libfranka/Gripper/readOnce_2f7ea1253d54") then failwith "route"
    if not (hasNativeMethod "franka::Torques::Torques") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "franka::ControllerMode") then failwith "ng"
    let sub_FrankaModeRecoveryClient = FrankaModeRecoveryClient(client)
    let cmd_FrankaModeRecoveryClient = FrankaModeCmd.Sample()
    let bad_FrankaModeRecoveryClient = { cmd_FrankaModeRecoveryClient with RobotModeReq = 99 }
    let w24_FrankaModeRecoveryClient = Array.zeroCreate<byte> 24
    let rb_FrankaModeRecoveryClient = Array.zeroCreate<byte> 32
    if bad_FrankaModeRecoveryClient.Validate() || bad_FrankaModeRecoveryClient.Encode(w24_FrankaModeRecoveryClient) >= 0 then failwith "bad_val"
    let (bst_FrankaModeRecoveryClient, _) = sub_FrankaModeRecoveryClient.RecoverAndSetCollision(bad_FrankaModeRecoveryClient, rb_FrankaModeRecoveryClient)
    if bst_FrankaModeRecoveryClient <> 22u || sub_FrankaModeRecoveryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FrankaModeRecoveryClient.Validate()) || cmd_FrankaModeRecoveryClient.Encode(w24_FrankaModeRecoveryClient) <> 24 then failwith "cmd_enc"
    match FrankaModeCmd.Decode(w24_FrankaModeRecoveryClient) with
    | Some d when d.RobotModeReq = cmd_FrankaModeRecoveryClient.RobotModeReq -> ()
    | _ -> failwith "cmd_dec"
    if (FrankaModeCmd.Decode(w24_FrankaModeRecoveryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FrankaModeRecoveryClient.[0] <- w24_FrankaModeRecoveryClient.[0] ^^^ 0xffuy
    if (FrankaModeCmd.Decode(w24_FrankaModeRecoveryClient)).IsSome then failwith "magic24"
    let (ost_FrankaModeRecoveryClient, _) = sub_FrankaModeRecoveryClient.RecoverAndSetCollision(cmd_FrankaModeRecoveryClient, rb_FrankaModeRecoveryClient)
    if ost_FrankaModeRecoveryClient = 0u || sub_FrankaModeRecoveryClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FrankaArmMotionClient = FrankaArmMotionClient(client)
    let cmd_FrankaArmMotionClient = FrankaJointMotionCmd.Sample()
    let bad_FrankaArmMotionClient = { cmd_FrankaArmMotionClient with MotionTypeCode = 25 }
    let w24_FrankaArmMotionClient = Array.zeroCreate<byte> 24
    let rb_FrankaArmMotionClient = Array.zeroCreate<byte> 32
    if bad_FrankaArmMotionClient.Validate() || bad_FrankaArmMotionClient.Encode(w24_FrankaArmMotionClient) >= 0 then failwith "bad_val"
    let (bst_FrankaArmMotionClient, _) = sub_FrankaArmMotionClient.SendRtJointCommand(bad_FrankaArmMotionClient, rb_FrankaArmMotionClient)
    if bst_FrankaArmMotionClient <> 22u || sub_FrankaArmMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FrankaArmMotionClient.Validate()) || cmd_FrankaArmMotionClient.Encode(w24_FrankaArmMotionClient) <> 24 then failwith "cmd_enc"
    match FrankaJointMotionCmd.Decode(w24_FrankaArmMotionClient) with
    | Some d when d.MotionTypeCode = cmd_FrankaArmMotionClient.MotionTypeCode -> ()
    | _ -> failwith "cmd_dec"
    if (FrankaJointMotionCmd.Decode(w24_FrankaArmMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FrankaArmMotionClient.[0] <- w24_FrankaArmMotionClient.[0] ^^^ 0xffuy
    if (FrankaJointMotionCmd.Decode(w24_FrankaArmMotionClient)).IsSome then failwith "magic24"
    let (ost_FrankaArmMotionClient, _) = sub_FrankaArmMotionClient.SendRtJointCommand(cmd_FrankaArmMotionClient, rb_FrankaArmMotionClient)
    if ost_FrankaArmMotionClient = 0u || sub_FrankaArmMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FrankaGripperClient = FrankaGripperClient(client)
    let cmd_FrankaGripperClient = FrankaGripperGraspCmd.Sample()
    let bad_FrankaGripperClient = { cmd_FrankaGripperClient with GripperOpCode = 16 }
    let w24_FrankaGripperClient = Array.zeroCreate<byte> 24
    let rb_FrankaGripperClient = Array.zeroCreate<byte> 32
    if bad_FrankaGripperClient.Validate() || bad_FrankaGripperClient.Encode(w24_FrankaGripperClient) >= 0 then failwith "bad_val"
    let (bst_FrankaGripperClient, _) = sub_FrankaGripperClient.ExecuteGraspAction(bad_FrankaGripperClient, rb_FrankaGripperClient)
    if bst_FrankaGripperClient <> 22u || sub_FrankaGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FrankaGripperClient.Validate()) || cmd_FrankaGripperClient.Encode(w24_FrankaGripperClient) <> 24 then failwith "cmd_enc"
    match FrankaGripperGraspCmd.Decode(w24_FrankaGripperClient) with
    | Some d when d.GripperOpCode = cmd_FrankaGripperClient.GripperOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (FrankaGripperGraspCmd.Decode(w24_FrankaGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FrankaGripperClient.[0] <- w24_FrankaGripperClient.[0] ^^^ 0xffuy
    if (FrankaGripperGraspCmd.Decode(w24_FrankaGripperClient)).IsSome then failwith "magic24"
    let (ost_FrankaGripperClient, _) = sub_FrankaGripperClient.ExecuteGraspAction(cmd_FrankaGripperClient, rb_FrankaGripperClient)
    if ost_FrankaGripperClient = 0u || sub_FrankaGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FrankaModelTelemetryClient = FrankaModelTelemetryClient(client)
    let cmd_FrankaModelTelemetryClient = FrankaModelTelemetry.Sample()
    let bad_FrankaModelTelemetryClient = { cmd_FrankaModelTelemetryClient with RobotModeState = 99 }
    let w24_FrankaModelTelemetryClient = Array.zeroCreate<byte> 24
    let rb_FrankaModelTelemetryClient = Array.zeroCreate<byte> 32
    if bad_FrankaModelTelemetryClient.Validate() || bad_FrankaModelTelemetryClient.Encode(w24_FrankaModelTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_FrankaModelTelemetryClient, _) = sub_FrankaModelTelemetryClient.DecodeRobotStateAndElbow(bad_FrankaModelTelemetryClient, rb_FrankaModelTelemetryClient)
    if bst_FrankaModelTelemetryClient <> 22u || sub_FrankaModelTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FrankaModelTelemetryClient.Validate()) || cmd_FrankaModelTelemetryClient.Encode(w24_FrankaModelTelemetryClient) <> 24 then failwith "cmd_enc"
    match FrankaModelTelemetry.Decode(w24_FrankaModelTelemetryClient) with
    | Some d when d.RobotModeState = cmd_FrankaModelTelemetryClient.RobotModeState -> ()
    | _ -> failwith "cmd_dec"
    if (FrankaModelTelemetry.Decode(w24_FrankaModelTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FrankaModelTelemetryClient.[0] <- w24_FrankaModelTelemetryClient.[0] ^^^ 0xffuy
    if (FrankaModelTelemetry.Decode(w24_FrankaModelTelemetryClient)).IsSome then failwith "magic24"
    let (ost_FrankaModelTelemetryClient, _) = sub_FrankaModelTelemetryClient.DecodeRobotStateAndElbow(cmd_FrankaModelTelemetryClient, rb_FrankaModelTelemetryClient)
    if ost_FrankaModelTelemetryClient = 0u || sub_FrankaModelTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = FrankaJointMotionCmd.Sample()
    let b3 = FrankaModelTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (FrankaJointMotionCmd.Decode(reasm.[0 .. 23]), FrankaModelTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.MotionTypeCode = b1.MotionTypeCode && d3.RobotModeState = b3.RobotModeState -> ()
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
