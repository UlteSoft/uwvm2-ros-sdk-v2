// Complete booster F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Rpy <> expected.Rpy then failwith "Rpy"
        if actual.Gyro <> expected.Gyro then failwith "Gyro"
        if actual.Acc <> expected.Acc then failwith "Acc"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3euy; 0x80uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x41uy; 0x1cuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 40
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
    let gbuf = Array.zeroCreate<byte> 76
    let wbuf = Array.zeroCreate<byte> 80
    let (st1, gw) = client.DecodeWire(133884411u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(133884411u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(133884411u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 23 || domainControlHz <> 500 || BOOSTER_MODE_DAMPING <> 0 then failwith "dom_meta"
    if wireTypeCount <> 44 || officialRecordCount <> 44 || routeCount <> 256 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "booster_interface/msg/BoosterApiReqMsg") then failwith "rec"
    if not (hasRoute "/ai_subtitle") then failwith "route"
    if not (hasNativeMethod "B1LocoClient::Init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "booster_interface") then failwith "ng"
    let sub_BoosterLocoModeClient = BoosterLocoModeClient(client)
    let cmd_BoosterLocoModeClient = BoosterLocoModeCmd.Sample()
    let bad_BoosterLocoModeClient = { cmd_BoosterLocoModeClient with LocoModeCode = 77 }
    let w24_BoosterLocoModeClient = Array.zeroCreate<byte> 24
    let rb_BoosterLocoModeClient = Array.zeroCreate<byte> 32
    if bad_BoosterLocoModeClient.Validate() || bad_BoosterLocoModeClient.Encode(w24_BoosterLocoModeClient) >= 0 then failwith "bad_val"
    let (bst_BoosterLocoModeClient, _) = sub_BoosterLocoModeClient.ChangeLocomotionMode(bad_BoosterLocoModeClient, rb_BoosterLocoModeClient)
    if bst_BoosterLocoModeClient <> 22u || sub_BoosterLocoModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_BoosterLocoModeClient.Validate()) || cmd_BoosterLocoModeClient.Encode(w24_BoosterLocoModeClient) <> 24 then failwith "cmd_enc"
    match BoosterLocoModeCmd.Decode(w24_BoosterLocoModeClient) with
    | Some d when d.LocoModeCode = cmd_BoosterLocoModeClient.LocoModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (BoosterLocoModeCmd.Decode(w24_BoosterLocoModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_BoosterLocoModeClient.[0] <- w24_BoosterLocoModeClient.[0] ^^^ 0xffuy
    if (BoosterLocoModeCmd.Decode(w24_BoosterLocoModeClient)).IsSome then failwith "magic24"
    let (ost_BoosterLocoModeClient, _) = sub_BoosterLocoModeClient.ChangeLocomotionMode(cmd_BoosterLocoModeClient, rb_BoosterLocoModeClient)
    if ost_BoosterLocoModeClient = 0u || sub_BoosterLocoModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_BoosterLowMotorClient = BoosterLowMotorClient(client)
    let cmd_BoosterLowMotorClient = BoosterLowMotorCmd.Sample()
    let bad_BoosterLowMotorClient = { cmd_BoosterLowMotorClient with MotorSlotIdx = 48 }
    let w24_BoosterLowMotorClient = Array.zeroCreate<byte> 24
    let rb_BoosterLowMotorClient = Array.zeroCreate<byte> 32
    if bad_BoosterLowMotorClient.Validate() || bad_BoosterLowMotorClient.Encode(w24_BoosterLowMotorClient) >= 0 then failwith "bad_val"
    let (bst_BoosterLowMotorClient, _) = sub_BoosterLowMotorClient.PublishLowLevelMotorCmd(bad_BoosterLowMotorClient, rb_BoosterLowMotorClient)
    if bst_BoosterLowMotorClient <> 22u || sub_BoosterLowMotorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_BoosterLowMotorClient.Validate()) || cmd_BoosterLowMotorClient.Encode(w24_BoosterLowMotorClient) <> 24 then failwith "cmd_enc"
    match BoosterLowMotorCmd.Decode(w24_BoosterLowMotorClient) with
    | Some d when d.MotorSlotIdx = cmd_BoosterLowMotorClient.MotorSlotIdx -> ()
    | _ -> failwith "cmd_dec"
    if (BoosterLowMotorCmd.Decode(w24_BoosterLowMotorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_BoosterLowMotorClient.[0] <- w24_BoosterLowMotorClient.[0] ^^^ 0xffuy
    if (BoosterLowMotorCmd.Decode(w24_BoosterLowMotorClient)).IsSome then failwith "magic24"
    let (ost_BoosterLowMotorClient, _) = sub_BoosterLowMotorClient.PublishLowLevelMotorCmd(cmd_BoosterLowMotorClient, rb_BoosterLowMotorClient)
    if ost_BoosterLowMotorClient = 0u || sub_BoosterLowMotorClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_BoosterHeadHandAuxClient = BoosterHeadHandAuxClient(client)
    let cmd_BoosterHeadHandAuxClient = BoosterHeadHandAuxCmd.Sample()
    let bad_BoosterHeadHandAuxClient = { cmd_BoosterHeadHandAuxClient with HandSideCode = 4 }
    let w24_BoosterHeadHandAuxClient = Array.zeroCreate<byte> 24
    let rb_BoosterHeadHandAuxClient = Array.zeroCreate<byte> 32
    if bad_BoosterHeadHandAuxClient.Validate() || bad_BoosterHeadHandAuxClient.Encode(w24_BoosterHeadHandAuxClient) >= 0 then failwith "bad_val"
    let (bst_BoosterHeadHandAuxClient, _) = sub_BoosterHeadHandAuxClient.RotateHeadAndControlHand(bad_BoosterHeadHandAuxClient, rb_BoosterHeadHandAuxClient)
    if bst_BoosterHeadHandAuxClient <> 22u || sub_BoosterHeadHandAuxClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_BoosterHeadHandAuxClient.Validate()) || cmd_BoosterHeadHandAuxClient.Encode(w24_BoosterHeadHandAuxClient) <> 24 then failwith "cmd_enc"
    match BoosterHeadHandAuxCmd.Decode(w24_BoosterHeadHandAuxClient) with
    | Some d when d.HandSideCode = cmd_BoosterHeadHandAuxClient.HandSideCode -> ()
    | _ -> failwith "cmd_dec"
    if (BoosterHeadHandAuxCmd.Decode(w24_BoosterHeadHandAuxClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_BoosterHeadHandAuxClient.[0] <- w24_BoosterHeadHandAuxClient.[0] ^^^ 0xffuy
    if (BoosterHeadHandAuxCmd.Decode(w24_BoosterHeadHandAuxClient)).IsSome then failwith "magic24"
    let (ost_BoosterHeadHandAuxClient, _) = sub_BoosterHeadHandAuxClient.RotateHeadAndControlHand(cmd_BoosterHeadHandAuxClient, rb_BoosterHeadHandAuxClient)
    if ost_BoosterHeadHandAuxClient = 0u || sub_BoosterHeadHandAuxClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_BoosterDiagTelemetryClient = BoosterDiagTelemetryClient(client)
    let cmd_BoosterDiagTelemetryClient = BoosterDiagTelemetry.Sample()
    let bad_BoosterDiagTelemetryClient = { cmd_BoosterDiagTelemetryClient with LocoModeCode = 88 }
    let w24_BoosterDiagTelemetryClient = Array.zeroCreate<byte> 24
    let rb_BoosterDiagTelemetryClient = Array.zeroCreate<byte> 32
    if bad_BoosterDiagTelemetryClient.Validate() || bad_BoosterDiagTelemetryClient.Encode(w24_BoosterDiagTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_BoosterDiagTelemetryClient, _) = sub_BoosterDiagTelemetryClient.DecodeImuAndMotorDiag(bad_BoosterDiagTelemetryClient, rb_BoosterDiagTelemetryClient)
    if bst_BoosterDiagTelemetryClient <> 22u || sub_BoosterDiagTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_BoosterDiagTelemetryClient.Validate()) || cmd_BoosterDiagTelemetryClient.Encode(w24_BoosterDiagTelemetryClient) <> 24 then failwith "cmd_enc"
    match BoosterDiagTelemetry.Decode(w24_BoosterDiagTelemetryClient) with
    | Some d when d.LocoModeCode = cmd_BoosterDiagTelemetryClient.LocoModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (BoosterDiagTelemetry.Decode(w24_BoosterDiagTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_BoosterDiagTelemetryClient.[0] <- w24_BoosterDiagTelemetryClient.[0] ^^^ 0xffuy
    if (BoosterDiagTelemetry.Decode(w24_BoosterDiagTelemetryClient)).IsSome then failwith "magic24"
    let (ost_BoosterDiagTelemetryClient, _) = sub_BoosterDiagTelemetryClient.DecodeImuAndMotorDiag(cmd_BoosterDiagTelemetryClient, rb_BoosterDiagTelemetryClient)
    if ost_BoosterDiagTelemetryClient = 0u || sub_BoosterDiagTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = BoosterLowMotorCmd.Sample()
    let b3 = BoosterDiagTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (BoosterLowMotorCmd.Decode(reasm.[0 .. 23]), BoosterDiagTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.MotorSlotIdx = b1.MotorSlotIdx && d3.LocoModeCode = b3.LocoModeCode -> ()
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
