// Complete hello_robot F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Ax <> expected.Ax then failwith "Ax"
        if actual.Az <> expected.Az then failwith "Az"
        if actual.A0 <> expected.A0 then failwith "A0"
        if actual.SingleTapCount <> expected.SingleTapCount then failwith "SingleTapCount"
        if actual.Timestamp <> expected.Timestamp then failwith "Timestamp"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 34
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
    let gbuf = Array.zeroCreate<byte> 95
    let wbuf = Array.zeroCreate<byte> 100
    let (st1, gw) = client.DecodeWire(27731427u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(27731427u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(27731427u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 5 || domainControlHz <> 100 || STRETCH_RUNSTOP_OFF <> 0 then failwith "dom_meta"
    if wireTypeCount <> 120 || officialRecordCount <> 120 || routeCount <> 9280 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/aruco/axes") then failwith "route"
    if not (hasNativeMethod "AbstractRobotClient.at_goal") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "vendor_native") then failwith "ng"
    let sub_StretchHomingModeClient = StretchHomingModeClient(client)
    let cmd_StretchHomingModeClient = StretchRunstopModeCmd.Sample()
    let bad_StretchHomingModeClient = { cmd_StretchHomingModeClient with CtrlModeCode = 32 }
    let w24_StretchHomingModeClient = Array.zeroCreate<byte> 24
    let rb_StretchHomingModeClient = Array.zeroCreate<byte> 32
    if bad_StretchHomingModeClient.Validate() || bad_StretchHomingModeClient.Encode(w24_StretchHomingModeClient) >= 0 then failwith "bad_val"
    let (bst_StretchHomingModeClient, _) = sub_StretchHomingModeClient.HomeAndSetRunstop(bad_StretchHomingModeClient, rb_StretchHomingModeClient)
    if bst_StretchHomingModeClient <> 22u || sub_StretchHomingModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_StretchHomingModeClient.Validate()) || cmd_StretchHomingModeClient.Encode(w24_StretchHomingModeClient) <> 24 then failwith "cmd_enc"
    match StretchRunstopModeCmd.Decode(w24_StretchHomingModeClient) with
    | Some d when d.CtrlModeCode = cmd_StretchHomingModeClient.CtrlModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (StretchRunstopModeCmd.Decode(w24_StretchHomingModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_StretchHomingModeClient.[0] <- w24_StretchHomingModeClient.[0] ^^^ 0xffuy
    if (StretchRunstopModeCmd.Decode(w24_StretchHomingModeClient)).IsSome then failwith "magic24"
    let (ost_StretchHomingModeClient, _) = sub_StretchHomingModeClient.HomeAndSetRunstop(cmd_StretchHomingModeClient, rb_StretchHomingModeClient)
    if ost_StretchHomingModeClient = 0u || sub_StretchHomingModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_StretchBaseLiftArmClient = StretchBaseLiftArmClient(client)
    let cmd_StretchBaseLiftArmClient = StretchMobileArmCmd.Sample()
    let bad_StretchBaseLiftArmClient = { cmd_StretchBaseLiftArmClient with AxisGroupCode = 15 }
    let w24_StretchBaseLiftArmClient = Array.zeroCreate<byte> 24
    let rb_StretchBaseLiftArmClient = Array.zeroCreate<byte> 32
    if bad_StretchBaseLiftArmClient.Validate() || bad_StretchBaseLiftArmClient.Encode(w24_StretchBaseLiftArmClient) >= 0 then failwith "bad_val"
    let (bst_StretchBaseLiftArmClient, _) = sub_StretchBaseLiftArmClient.MoveBaseLiftAndArm(bad_StretchBaseLiftArmClient, rb_StretchBaseLiftArmClient)
    if bst_StretchBaseLiftArmClient <> 22u || sub_StretchBaseLiftArmClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_StretchBaseLiftArmClient.Validate()) || cmd_StretchBaseLiftArmClient.Encode(w24_StretchBaseLiftArmClient) <> 24 then failwith "cmd_enc"
    match StretchMobileArmCmd.Decode(w24_StretchBaseLiftArmClient) with
    | Some d when d.AxisGroupCode = cmd_StretchBaseLiftArmClient.AxisGroupCode -> ()
    | _ -> failwith "cmd_dec"
    if (StretchMobileArmCmd.Decode(w24_StretchBaseLiftArmClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_StretchBaseLiftArmClient.[0] <- w24_StretchBaseLiftArmClient.[0] ^^^ 0xffuy
    if (StretchMobileArmCmd.Decode(w24_StretchBaseLiftArmClient)).IsSome then failwith "magic24"
    let (ost_StretchBaseLiftArmClient, _) = sub_StretchBaseLiftArmClient.MoveBaseLiftAndArm(cmd_StretchBaseLiftArmClient, rb_StretchBaseLiftArmClient)
    if ost_StretchBaseLiftArmClient = 0u || sub_StretchBaseLiftArmClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_StretchWristGripperHeadClient = StretchWristGripperHeadClient(client)
    let cmd_StretchWristGripperHeadClient = StretchDexWristGripperCmd.Sample()
    let bad_StretchWristGripperHeadClient = { cmd_StretchWristGripperHeadClient with WristYawMrad = 9000 }
    let w24_StretchWristGripperHeadClient = Array.zeroCreate<byte> 24
    let rb_StretchWristGripperHeadClient = Array.zeroCreate<byte> 32
    if bad_StretchWristGripperHeadClient.Validate() || bad_StretchWristGripperHeadClient.Encode(w24_StretchWristGripperHeadClient) >= 0 then failwith "bad_val"
    let (bst_StretchWristGripperHeadClient, _) = sub_StretchWristGripperHeadClient.SetDexWristAndGripper(bad_StretchWristGripperHeadClient, rb_StretchWristGripperHeadClient)
    if bst_StretchWristGripperHeadClient <> 22u || sub_StretchWristGripperHeadClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_StretchWristGripperHeadClient.Validate()) || cmd_StretchWristGripperHeadClient.Encode(w24_StretchWristGripperHeadClient) <> 24 then failwith "cmd_enc"
    match StretchDexWristGripperCmd.Decode(w24_StretchWristGripperHeadClient) with
    | Some d when d.WristYawMrad = cmd_StretchWristGripperHeadClient.WristYawMrad -> ()
    | _ -> failwith "cmd_dec"
    if (StretchDexWristGripperCmd.Decode(w24_StretchWristGripperHeadClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_StretchWristGripperHeadClient.[0] <- w24_StretchWristGripperHeadClient.[0] ^^^ 0xffuy
    if (StretchDexWristGripperCmd.Decode(w24_StretchWristGripperHeadClient)).IsSome then failwith "magic24"
    let (ost_StretchWristGripperHeadClient, _) = sub_StretchWristGripperHeadClient.SetDexWristAndGripper(cmd_StretchWristGripperHeadClient, rb_StretchWristGripperHeadClient)
    if ost_StretchWristGripperHeadClient = 0u || sub_StretchWristGripperHeadClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_StretchTelemetryClient = StretchTelemetryClient(client)
    let cmd_StretchTelemetryClient = StretchRobotTelemetry.Sample()
    let bad_StretchTelemetryClient = { cmd_StretchTelemetryClient with RunstopActiveBit = 8 }
    let w24_StretchTelemetryClient = Array.zeroCreate<byte> 24
    let rb_StretchTelemetryClient = Array.zeroCreate<byte> 32
    if bad_StretchTelemetryClient.Validate() || bad_StretchTelemetryClient.Encode(w24_StretchTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_StretchTelemetryClient, _) = sub_StretchTelemetryClient.UnpackWaccStatus(bad_StretchTelemetryClient, rb_StretchTelemetryClient)
    if bst_StretchTelemetryClient <> 22u || sub_StretchTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_StretchTelemetryClient.Validate()) || cmd_StretchTelemetryClient.Encode(w24_StretchTelemetryClient) <> 24 then failwith "cmd_enc"
    match StretchRobotTelemetry.Decode(w24_StretchTelemetryClient) with
    | Some d when d.RunstopActiveBit = cmd_StretchTelemetryClient.RunstopActiveBit -> ()
    | _ -> failwith "cmd_dec"
    if (StretchRobotTelemetry.Decode(w24_StretchTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_StretchTelemetryClient.[0] <- w24_StretchTelemetryClient.[0] ^^^ 0xffuy
    if (StretchRobotTelemetry.Decode(w24_StretchTelemetryClient)).IsSome then failwith "magic24"
    let (ost_StretchTelemetryClient, _) = sub_StretchTelemetryClient.UnpackWaccStatus(cmd_StretchTelemetryClient, rb_StretchTelemetryClient)
    if ost_StretchTelemetryClient = 0u || sub_StretchTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = StretchMobileArmCmd.Sample()
    let b3 = StretchRobotTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (StretchMobileArmCmd.Decode(reasm.[0 .. 23]), StretchRobotTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.AxisGroupCode = b1.AxisGroupCode && d3.RunstopActiveBit = b3.RunstopActiveBit -> ()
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
