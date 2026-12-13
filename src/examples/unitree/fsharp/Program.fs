// Complete unitree F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Soc <> expected.Soc then failwith "Soc"
        if actual.Current <> expected.Current then failwith "Current"
        if actual.Cycle <> expected.Cycle then failwith "Cycle"
        if actual.CellVol <> expected.CellVol then failwith "CellVol"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x55uy; 0xffuy; 0xffuy; 0xfbuy; 0x1euy; 0x00uy; 0x2auy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x0fuy; 0x8cuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 48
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
    let gbuf = Array.zeroCreate<byte> 108
    let wbuf = Array.zeroCreate<byte> 112
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 20 || domainControlHz <> 1000 || UNITREE_SPORT_DAMP <> 1001 then failwith "dom_meta"
    if wireTypeCount <> 3 || officialRecordCount <> 43 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "unitree_api/msg/Request") then failwith "rec"
    if not (hasRoute "/unitree/read") then failwith "route"
    if not (hasNativeMethod "SportClient::Init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "unitree_api") then failwith "ng"
    let sub_UnitreeSportClient = UnitreeSportClient(client)
    let cmd_UnitreeSportClient = UnitreeSportModeCmd.Sample()
    let bad_UnitreeSportClient = { cmd_UnitreeSportClient with SportApiId = 9999 }
    let w24_UnitreeSportClient = Array.zeroCreate<byte> 24
    let rb_UnitreeSportClient = Array.zeroCreate<byte> 32
    if bad_UnitreeSportClient.Validate() || bad_UnitreeSportClient.Encode(w24_UnitreeSportClient) >= 0 then failwith "bad_val"
    let (bst_UnitreeSportClient, _) = sub_UnitreeSportClient.CallSportApiCommand(bad_UnitreeSportClient, rb_UnitreeSportClient)
    if bst_UnitreeSportClient <> 22u || sub_UnitreeSportClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UnitreeSportClient.Validate()) || cmd_UnitreeSportClient.Encode(w24_UnitreeSportClient) <> 24 then failwith "cmd_enc"
    match UnitreeSportModeCmd.Decode(w24_UnitreeSportClient) with
    | Some d when d.SportApiId = cmd_UnitreeSportClient.SportApiId -> ()
    | _ -> failwith "cmd_dec"
    if (UnitreeSportModeCmd.Decode(w24_UnitreeSportClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UnitreeSportClient.[0] <- w24_UnitreeSportClient.[0] ^^^ 0xffuy
    if (UnitreeSportModeCmd.Decode(w24_UnitreeSportClient)).IsSome then failwith "magic24"
    let (ost_UnitreeSportClient, _) = sub_UnitreeSportClient.CallSportApiCommand(cmd_UnitreeSportClient, rb_UnitreeSportClient)
    if ost_UnitreeSportClient = 0u || sub_UnitreeSportClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UnitreeLowLevelMotorClient = UnitreeLowLevelMotorClient(client)
    let cmd_UnitreeLowLevelMotorClient = UnitreeLowMotorCmd.Sample()
    let bad_UnitreeLowLevelMotorClient = { cmd_UnitreeLowLevelMotorClient with MotorIndex = 48 }
    let w24_UnitreeLowLevelMotorClient = Array.zeroCreate<byte> 24
    let rb_UnitreeLowLevelMotorClient = Array.zeroCreate<byte> 32
    if bad_UnitreeLowLevelMotorClient.Validate() || bad_UnitreeLowLevelMotorClient.Encode(w24_UnitreeLowLevelMotorClient) >= 0 then failwith "bad_val"
    let (bst_UnitreeLowLevelMotorClient, _) = sub_UnitreeLowLevelMotorClient.PublishLowCmdMotor(bad_UnitreeLowLevelMotorClient, rb_UnitreeLowLevelMotorClient)
    if bst_UnitreeLowLevelMotorClient <> 22u || sub_UnitreeLowLevelMotorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UnitreeLowLevelMotorClient.Validate()) || cmd_UnitreeLowLevelMotorClient.Encode(w24_UnitreeLowLevelMotorClient) <> 24 then failwith "cmd_enc"
    match UnitreeLowMotorCmd.Decode(w24_UnitreeLowLevelMotorClient) with
    | Some d when d.MotorIndex = cmd_UnitreeLowLevelMotorClient.MotorIndex -> ()
    | _ -> failwith "cmd_dec"
    if (UnitreeLowMotorCmd.Decode(w24_UnitreeLowLevelMotorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UnitreeLowLevelMotorClient.[0] <- w24_UnitreeLowLevelMotorClient.[0] ^^^ 0xffuy
    if (UnitreeLowMotorCmd.Decode(w24_UnitreeLowLevelMotorClient)).IsSome then failwith "magic24"
    let (ost_UnitreeLowLevelMotorClient, _) = sub_UnitreeLowLevelMotorClient.PublishLowCmdMotor(cmd_UnitreeLowLevelMotorClient, rb_UnitreeLowLevelMotorClient)
    if ost_UnitreeLowLevelMotorClient = 0u || sub_UnitreeLowLevelMotorClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UnitreeVuiObstacleClient = UnitreeVuiObstacleClient(client)
    let cmd_UnitreeVuiObstacleClient = UnitreeVuiAvoidCmd.Sample()
    let bad_UnitreeVuiObstacleClient = { cmd_UnitreeVuiObstacleClient with VuiVolumeLvl = 42 }
    let w24_UnitreeVuiObstacleClient = Array.zeroCreate<byte> 24
    let rb_UnitreeVuiObstacleClient = Array.zeroCreate<byte> 32
    if bad_UnitreeVuiObstacleClient.Validate() || bad_UnitreeVuiObstacleClient.Encode(w24_UnitreeVuiObstacleClient) >= 0 then failwith "bad_val"
    let (bst_UnitreeVuiObstacleClient, _) = sub_UnitreeVuiObstacleClient.ConfigureVuiAndAvoidance(bad_UnitreeVuiObstacleClient, rb_UnitreeVuiObstacleClient)
    if bst_UnitreeVuiObstacleClient <> 22u || sub_UnitreeVuiObstacleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UnitreeVuiObstacleClient.Validate()) || cmd_UnitreeVuiObstacleClient.Encode(w24_UnitreeVuiObstacleClient) <> 24 then failwith "cmd_enc"
    match UnitreeVuiAvoidCmd.Decode(w24_UnitreeVuiObstacleClient) with
    | Some d when d.VuiVolumeLvl = cmd_UnitreeVuiObstacleClient.VuiVolumeLvl -> ()
    | _ -> failwith "cmd_dec"
    if (UnitreeVuiAvoidCmd.Decode(w24_UnitreeVuiObstacleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UnitreeVuiObstacleClient.[0] <- w24_UnitreeVuiObstacleClient.[0] ^^^ 0xffuy
    if (UnitreeVuiAvoidCmd.Decode(w24_UnitreeVuiObstacleClient)).IsSome then failwith "magic24"
    let (ost_UnitreeVuiObstacleClient, _) = sub_UnitreeVuiObstacleClient.ConfigureVuiAndAvoidance(cmd_UnitreeVuiObstacleClient, rb_UnitreeVuiObstacleClient)
    if ost_UnitreeVuiObstacleClient = 0u || sub_UnitreeVuiObstacleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UnitreeBmsTelemetryClient = UnitreeBmsTelemetryClient(client)
    let cmd_UnitreeBmsTelemetryClient = UnitreeBmsSportTelemetry.Sample()
    let bad_UnitreeBmsTelemetryClient = { cmd_UnitreeBmsTelemetryClient with BmsSocPct = 180 }
    let w24_UnitreeBmsTelemetryClient = Array.zeroCreate<byte> 24
    let rb_UnitreeBmsTelemetryClient = Array.zeroCreate<byte> 32
    if bad_UnitreeBmsTelemetryClient.Validate() || bad_UnitreeBmsTelemetryClient.Encode(w24_UnitreeBmsTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_UnitreeBmsTelemetryClient, _) = sub_UnitreeBmsTelemetryClient.DecodeBmsAndSportState(bad_UnitreeBmsTelemetryClient, rb_UnitreeBmsTelemetryClient)
    if bst_UnitreeBmsTelemetryClient <> 22u || sub_UnitreeBmsTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UnitreeBmsTelemetryClient.Validate()) || cmd_UnitreeBmsTelemetryClient.Encode(w24_UnitreeBmsTelemetryClient) <> 24 then failwith "cmd_enc"
    match UnitreeBmsSportTelemetry.Decode(w24_UnitreeBmsTelemetryClient) with
    | Some d when d.BmsSocPct = cmd_UnitreeBmsTelemetryClient.BmsSocPct -> ()
    | _ -> failwith "cmd_dec"
    if (UnitreeBmsSportTelemetry.Decode(w24_UnitreeBmsTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UnitreeBmsTelemetryClient.[0] <- w24_UnitreeBmsTelemetryClient.[0] ^^^ 0xffuy
    if (UnitreeBmsSportTelemetry.Decode(w24_UnitreeBmsTelemetryClient)).IsSome then failwith "magic24"
    let (ost_UnitreeBmsTelemetryClient, _) = sub_UnitreeBmsTelemetryClient.DecodeBmsAndSportState(cmd_UnitreeBmsTelemetryClient, rb_UnitreeBmsTelemetryClient)
    if ost_UnitreeBmsTelemetryClient = 0u || sub_UnitreeBmsTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = UnitreeLowMotorCmd.Sample()
    let b3 = UnitreeBmsSportTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (UnitreeLowMotorCmd.Decode(reasm.[0 .. 23]), UnitreeBmsSportTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.MotorIndex = b1.MotorIndex && d3.BmsSocPct = b3.BmsSocPct -> ()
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
