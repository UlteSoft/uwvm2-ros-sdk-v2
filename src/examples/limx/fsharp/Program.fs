// Complete limx F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6duy; 0x61uy; 0x70uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6duy; 0x61uy; 0x70uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6duy; 0x61uy; 0x70uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.EstimateHeight <> expected.EstimateHeight then failwith "EstimateHeight"
        if actual.HeaderSeq <> expected.HeaderSeq then failwith "HeaderSeq"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 38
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
    let gbuf = Array.zeroCreate<byte> 97
    let wbuf = Array.zeroCreate<byte> 97
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 12 || domainControlHz <> 1000 || LIMX_MODE_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "limxsdk::msg::perception_msgs::HeightEstimateResult") then failwith "rec"
    if not (hasRoute "/limx/read") then failwith "route"
    if not (hasNativeMethod "PointFoot::getInstance") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "limxsdk") then failwith "ng"
    let sub_LimxStandLifecycleClient = LimxStandLifecycleClient(client)
    let cmd_LimxStandLifecycleClient = LimxLocomotionModeCmd.Sample()
    let bad_LimxStandLifecycleClient = { cmd_LimxStandLifecycleClient with LocoModeCode = 88 }
    let w24_LimxStandLifecycleClient = Array.zeroCreate<byte> 24
    let rb_LimxStandLifecycleClient = Array.zeroCreate<byte> 32
    if bad_LimxStandLifecycleClient.Validate() || bad_LimxStandLifecycleClient.Encode(w24_LimxStandLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_LimxStandLifecycleClient, _) = sub_LimxStandLifecycleClient.SwitchLocomotionMode(bad_LimxStandLifecycleClient, rb_LimxStandLifecycleClient)
    if bst_LimxStandLifecycleClient <> 22u || sub_LimxStandLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_LimxStandLifecycleClient.Validate()) || cmd_LimxStandLifecycleClient.Encode(w24_LimxStandLifecycleClient) <> 24 then failwith "cmd_enc"
    match LimxLocomotionModeCmd.Decode(w24_LimxStandLifecycleClient) with
    | Some d when d.LocoModeCode = cmd_LimxStandLifecycleClient.LocoModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (LimxLocomotionModeCmd.Decode(w24_LimxStandLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_LimxStandLifecycleClient.[0] <- w24_LimxStandLifecycleClient.[0] ^^^ 0xffuy
    if (LimxLocomotionModeCmd.Decode(w24_LimxStandLifecycleClient)).IsSome then failwith "magic24"
    let (ost_LimxStandLifecycleClient, _) = sub_LimxStandLifecycleClient.SwitchLocomotionMode(cmd_LimxStandLifecycleClient, rb_LimxStandLifecycleClient)
    if ost_LimxStandLifecycleClient = 0u || sub_LimxStandLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_LimxLowLevelMotorClient = LimxLowLevelMotorClient(client)
    let cmd_LimxLowLevelMotorClient = LimxPointFootMotorCmd.Sample()
    let bad_LimxLowLevelMotorClient = { cmd_LimxLowLevelMotorClient with LegSlotIdx = 8 }
    let w24_LimxLowLevelMotorClient = Array.zeroCreate<byte> 24
    let rb_LimxLowLevelMotorClient = Array.zeroCreate<byte> 32
    if bad_LimxLowLevelMotorClient.Validate() || bad_LimxLowLevelMotorClient.Encode(w24_LimxLowLevelMotorClient) >= 0 then failwith "bad_val"
    let (bst_LimxLowLevelMotorClient, _) = sub_LimxLowLevelMotorClient.PublishRobotCmd(bad_LimxLowLevelMotorClient, rb_LimxLowLevelMotorClient)
    if bst_LimxLowLevelMotorClient <> 22u || sub_LimxLowLevelMotorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_LimxLowLevelMotorClient.Validate()) || cmd_LimxLowLevelMotorClient.Encode(w24_LimxLowLevelMotorClient) <> 24 then failwith "cmd_enc"
    match LimxPointFootMotorCmd.Decode(w24_LimxLowLevelMotorClient) with
    | Some d when d.LegSlotIdx = cmd_LimxLowLevelMotorClient.LegSlotIdx -> ()
    | _ -> failwith "cmd_dec"
    if (LimxPointFootMotorCmd.Decode(w24_LimxLowLevelMotorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_LimxLowLevelMotorClient.[0] <- w24_LimxLowLevelMotorClient.[0] ^^^ 0xffuy
    if (LimxPointFootMotorCmd.Decode(w24_LimxLowLevelMotorClient)).IsSome then failwith "magic24"
    let (ost_LimxLowLevelMotorClient, _) = sub_LimxLowLevelMotorClient.PublishRobotCmd(cmd_LimxLowLevelMotorClient, rb_LimxLowLevelMotorClient)
    if ost_LimxLowLevelMotorClient = 0u || sub_LimxLowLevelMotorClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_LimxImuCalibrationClient = LimxImuCalibrationClient(client)
    let cmd_LimxImuCalibrationClient = LimxSensorCalibCmd.Sample()
    let bad_LimxImuCalibrationClient = { cmd_LimxImuCalibrationClient with CalibActionCode = 25 }
    let w24_LimxImuCalibrationClient = Array.zeroCreate<byte> 24
    let rb_LimxImuCalibrationClient = Array.zeroCreate<byte> 32
    if bad_LimxImuCalibrationClient.Validate() || bad_LimxImuCalibrationClient.Encode(w24_LimxImuCalibrationClient) >= 0 then failwith "bad_val"
    let (bst_LimxImuCalibrationClient, _) = sub_LimxImuCalibrationClient.TriggerPerceptionAndCalib(bad_LimxImuCalibrationClient, rb_LimxImuCalibrationClient)
    if bst_LimxImuCalibrationClient <> 22u || sub_LimxImuCalibrationClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_LimxImuCalibrationClient.Validate()) || cmd_LimxImuCalibrationClient.Encode(w24_LimxImuCalibrationClient) <> 24 then failwith "cmd_enc"
    match LimxSensorCalibCmd.Decode(w24_LimxImuCalibrationClient) with
    | Some d when d.CalibActionCode = cmd_LimxImuCalibrationClient.CalibActionCode -> ()
    | _ -> failwith "cmd_dec"
    if (LimxSensorCalibCmd.Decode(w24_LimxImuCalibrationClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_LimxImuCalibrationClient.[0] <- w24_LimxImuCalibrationClient.[0] ^^^ 0xffuy
    if (LimxSensorCalibCmd.Decode(w24_LimxImuCalibrationClient)).IsSome then failwith "magic24"
    let (ost_LimxImuCalibrationClient, _) = sub_LimxImuCalibrationClient.TriggerPerceptionAndCalib(cmd_LimxImuCalibrationClient, rb_LimxImuCalibrationClient)
    if ost_LimxImuCalibrationClient = 0u || sub_LimxImuCalibrationClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_LimxDiagnosticTelemetryClient = LimxDiagnosticTelemetryClient(client)
    let cmd_LimxDiagnosticTelemetryClient = LimxDiagnosticTelemetry.Sample()
    let bad_LimxDiagnosticTelemetryClient = { cmd_LimxDiagnosticTelemetryClient with LocoModeCode = 77 }
    let w24_LimxDiagnosticTelemetryClient = Array.zeroCreate<byte> 24
    let rb_LimxDiagnosticTelemetryClient = Array.zeroCreate<byte> 32
    if bad_LimxDiagnosticTelemetryClient.Validate() || bad_LimxDiagnosticTelemetryClient.Encode(w24_LimxDiagnosticTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_LimxDiagnosticTelemetryClient, _) = sub_LimxDiagnosticTelemetryClient.DecodeHeightAndDiag(bad_LimxDiagnosticTelemetryClient, rb_LimxDiagnosticTelemetryClient)
    if bst_LimxDiagnosticTelemetryClient <> 22u || sub_LimxDiagnosticTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_LimxDiagnosticTelemetryClient.Validate()) || cmd_LimxDiagnosticTelemetryClient.Encode(w24_LimxDiagnosticTelemetryClient) <> 24 then failwith "cmd_enc"
    match LimxDiagnosticTelemetry.Decode(w24_LimxDiagnosticTelemetryClient) with
    | Some d when d.LocoModeCode = cmd_LimxDiagnosticTelemetryClient.LocoModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (LimxDiagnosticTelemetry.Decode(w24_LimxDiagnosticTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_LimxDiagnosticTelemetryClient.[0] <- w24_LimxDiagnosticTelemetryClient.[0] ^^^ 0xffuy
    if (LimxDiagnosticTelemetry.Decode(w24_LimxDiagnosticTelemetryClient)).IsSome then failwith "magic24"
    let (ost_LimxDiagnosticTelemetryClient, _) = sub_LimxDiagnosticTelemetryClient.DecodeHeightAndDiag(cmd_LimxDiagnosticTelemetryClient, rb_LimxDiagnosticTelemetryClient)
    if ost_LimxDiagnosticTelemetryClient = 0u || sub_LimxDiagnosticTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = LimxPointFootMotorCmd.Sample()
    let b3 = LimxDiagnosticTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (LimxPointFootMotorCmd.Decode(reasm.[0 .. 23]), LimxDiagnosticTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.LegSlotIdx = b1.LegSlotIdx && d3.LocoModeCode = b3.LocoModeCode -> ()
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
