// Complete agilex F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Soc <> expected.Soc then failwith "Soc"
        if actual.BatteryVoltage <> expected.BatteryVoltage then failwith "BatteryVoltage"
        if actual.BatteryCurrent <> expected.BatteryCurrent then failwith "BatteryCurrent"
        if actual.AlarmStatus1 <> expected.AlarmStatus1 then failwith "AlarmStatus1"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 44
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
    let gbuf = Array.zeroCreate<byte> 88
    let wbuf = Array.zeroCreate<byte> 88
    let (st1, gw) = client.DecodeWire(330273489u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(330273489u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(330273489u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 200 || AGILEX_CTRL_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 20 || officialRecordCount <> 20 || routeCount <> 89 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "builtin_interfaces/msg/Time") then failwith "rec"
    if not (hasRoute "/bunker_rc_state") then failwith "route"
    if not (hasNativeMethod "ScoutBase::Connect") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "scout_msgs") then failwith "ng"
    let sub_AgilexChassisModeClient = AgilexChassisModeClient(client)
    let cmd_AgilexChassisModeClient = AgilexChassisModeCmd.Sample()
    let bad_AgilexChassisModeClient = { cmd_AgilexChassisModeClient with CtrlModeCode = 42 }
    let w24_AgilexChassisModeClient = Array.zeroCreate<byte> 24
    let rb_AgilexChassisModeClient = Array.zeroCreate<byte> 32
    if bad_AgilexChassisModeClient.Validate() || bad_AgilexChassisModeClient.Encode(w24_AgilexChassisModeClient) >= 0 then failwith "bad_val"
    let (bst_AgilexChassisModeClient, _) = sub_AgilexChassisModeClient.EnableCanControlMode(bad_AgilexChassisModeClient, rb_AgilexChassisModeClient)
    if bst_AgilexChassisModeClient <> 22u || sub_AgilexChassisModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AgilexChassisModeClient.Validate()) || cmd_AgilexChassisModeClient.Encode(w24_AgilexChassisModeClient) <> 24 then failwith "cmd_enc"
    match AgilexChassisModeCmd.Decode(w24_AgilexChassisModeClient) with
    | Some d when d.CtrlModeCode = cmd_AgilexChassisModeClient.CtrlModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AgilexChassisModeCmd.Decode(w24_AgilexChassisModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AgilexChassisModeClient.[0] <- w24_AgilexChassisModeClient.[0] ^^^ 0xffuy
    if (AgilexChassisModeCmd.Decode(w24_AgilexChassisModeClient)).IsSome then failwith "magic24"
    let (ost_AgilexChassisModeClient, _) = sub_AgilexChassisModeClient.EnableCanControlMode(cmd_AgilexChassisModeClient, rb_AgilexChassisModeClient)
    if ost_AgilexChassisModeClient = 0u || sub_AgilexChassisModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AgilexMobilityArmClient = AgilexMobilityArmClient(client)
    let cmd_AgilexMobilityArmClient = AgilexTwistArmCmd.Sample()
    let bad_AgilexMobilityArmClient = { cmd_AgilexMobilityArmClient with DriveModeCode = 15 }
    let w24_AgilexMobilityArmClient = Array.zeroCreate<byte> 24
    let rb_AgilexMobilityArmClient = Array.zeroCreate<byte> 32
    if bad_AgilexMobilityArmClient.Validate() || bad_AgilexMobilityArmClient.Encode(w24_AgilexMobilityArmClient) >= 0 then failwith "bad_val"
    let (bst_AgilexMobilityArmClient, _) = sub_AgilexMobilityArmClient.SendMotionTwistOrJoint(bad_AgilexMobilityArmClient, rb_AgilexMobilityArmClient)
    if bst_AgilexMobilityArmClient <> 22u || sub_AgilexMobilityArmClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AgilexMobilityArmClient.Validate()) || cmd_AgilexMobilityArmClient.Encode(w24_AgilexMobilityArmClient) <> 24 then failwith "cmd_enc"
    match AgilexTwistArmCmd.Decode(w24_AgilexMobilityArmClient) with
    | Some d when d.DriveModeCode = cmd_AgilexMobilityArmClient.DriveModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AgilexTwistArmCmd.Decode(w24_AgilexMobilityArmClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AgilexMobilityArmClient.[0] <- w24_AgilexMobilityArmClient.[0] ^^^ 0xffuy
    if (AgilexTwistArmCmd.Decode(w24_AgilexMobilityArmClient)).IsSome then failwith "magic24"
    let (ost_AgilexMobilityArmClient, _) = sub_AgilexMobilityArmClient.SendMotionTwistOrJoint(cmd_AgilexMobilityArmClient, rb_AgilexMobilityArmClient)
    if ost_AgilexMobilityArmClient = 0u || sub_AgilexMobilityArmClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AgilexPiperGripperClient = AgilexPiperGripperClient(client)
    let cmd_AgilexPiperGripperClient = AgilexPiperGripperCmd.Sample()
    let bad_AgilexPiperGripperClient = { cmd_AgilexPiperGripperClient with GripperEnableFlag = 5 }
    let w24_AgilexPiperGripperClient = Array.zeroCreate<byte> 24
    let rb_AgilexPiperGripperClient = Array.zeroCreate<byte> 32
    if bad_AgilexPiperGripperClient.Validate() || bad_AgilexPiperGripperClient.Encode(w24_AgilexPiperGripperClient) >= 0 then failwith "bad_val"
    let (bst_AgilexPiperGripperClient, _) = sub_AgilexPiperGripperClient.SetGripperAndLights(bad_AgilexPiperGripperClient, rb_AgilexPiperGripperClient)
    if bst_AgilexPiperGripperClient <> 22u || sub_AgilexPiperGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AgilexPiperGripperClient.Validate()) || cmd_AgilexPiperGripperClient.Encode(w24_AgilexPiperGripperClient) <> 24 then failwith "cmd_enc"
    match AgilexPiperGripperCmd.Decode(w24_AgilexPiperGripperClient) with
    | Some d when d.GripperEnableFlag = cmd_AgilexPiperGripperClient.GripperEnableFlag -> ()
    | _ -> failwith "cmd_dec"
    if (AgilexPiperGripperCmd.Decode(w24_AgilexPiperGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AgilexPiperGripperClient.[0] <- w24_AgilexPiperGripperClient.[0] ^^^ 0xffuy
    if (AgilexPiperGripperCmd.Decode(w24_AgilexPiperGripperClient)).IsSome then failwith "magic24"
    let (ost_AgilexPiperGripperClient, _) = sub_AgilexPiperGripperClient.SetGripperAndLights(cmd_AgilexPiperGripperClient, rb_AgilexPiperGripperClient)
    if ost_AgilexPiperGripperClient = 0u || sub_AgilexPiperGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AgilexPlatformTelemetryClient = AgilexPlatformTelemetryClient(client)
    let cmd_AgilexPlatformTelemetryClient = AgilexPlatformTelemetry.Sample()
    let bad_AgilexPlatformTelemetryClient = { cmd_AgilexPlatformTelemetryClient with CtrlModeCode = 22 }
    let w24_AgilexPlatformTelemetryClient = Array.zeroCreate<byte> 24
    let rb_AgilexPlatformTelemetryClient = Array.zeroCreate<byte> 32
    if bad_AgilexPlatformTelemetryClient.Validate() || bad_AgilexPlatformTelemetryClient.Encode(w24_AgilexPlatformTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_AgilexPlatformTelemetryClient, _) = sub_AgilexPlatformTelemetryClient.DecodeBmsAndMotion(bad_AgilexPlatformTelemetryClient, rb_AgilexPlatformTelemetryClient)
    if bst_AgilexPlatformTelemetryClient <> 22u || sub_AgilexPlatformTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AgilexPlatformTelemetryClient.Validate()) || cmd_AgilexPlatformTelemetryClient.Encode(w24_AgilexPlatformTelemetryClient) <> 24 then failwith "cmd_enc"
    match AgilexPlatformTelemetry.Decode(w24_AgilexPlatformTelemetryClient) with
    | Some d when d.CtrlModeCode = cmd_AgilexPlatformTelemetryClient.CtrlModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AgilexPlatformTelemetry.Decode(w24_AgilexPlatformTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AgilexPlatformTelemetryClient.[0] <- w24_AgilexPlatformTelemetryClient.[0] ^^^ 0xffuy
    if (AgilexPlatformTelemetry.Decode(w24_AgilexPlatformTelemetryClient)).IsSome then failwith "magic24"
    let (ost_AgilexPlatformTelemetryClient, _) = sub_AgilexPlatformTelemetryClient.DecodeBmsAndMotion(cmd_AgilexPlatformTelemetryClient, rb_AgilexPlatformTelemetryClient)
    if ost_AgilexPlatformTelemetryClient = 0u || sub_AgilexPlatformTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = AgilexTwistArmCmd.Sample()
    let b3 = AgilexPlatformTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (AgilexTwistArmCmd.Decode(reasm.[0 .. 23]), AgilexPlatformTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.DriveModeCode = b1.DriveModeCode && d3.CtrlModeCode = b3.CtrlModeCode -> ()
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
