// Complete pal F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.ChargeState <> expected.ChargeState then failwith "ChargeState"
        if actual.BatteryPercentage <> expected.BatteryPercentage then failwith "BatteryPercentage"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 5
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
    let gbuf = Array.zeroCreate<byte> 69
    let wbuf = Array.zeroCreate<byte> 69
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 14 || domainControlHz <> 200 || PAL_CHARGE_FULL <> 5 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "pal_device_msgs/BatteryState") then failwith "rec"
    if not (hasRoute "/pal/read") then failwith "route"
    if not (hasNativeMethod "PlayMotionClient::sendGoal") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "pal_device_msgs") then failwith "ng"
    let sub_PalMotionManagerClient = PalMotionManagerClient(client)
    let cmd_PalMotionManagerClient = PalPlayMotionModeCmd.Sample()
    let bad_PalMotionManagerClient = { cmd_PalMotionManagerClient with MotionPresetCode = 99 }
    let w24_PalMotionManagerClient = Array.zeroCreate<byte> 24
    let rb_PalMotionManagerClient = Array.zeroCreate<byte> 32
    if bad_PalMotionManagerClient.Validate() || bad_PalMotionManagerClient.Encode(w24_PalMotionManagerClient) >= 0 then failwith "bad_val"
    let (bst_PalMotionManagerClient, _) = sub_PalMotionManagerClient.ExecutePlayMotionPreset(bad_PalMotionManagerClient, rb_PalMotionManagerClient)
    if bst_PalMotionManagerClient <> 22u || sub_PalMotionManagerClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_PalMotionManagerClient.Validate()) || cmd_PalMotionManagerClient.Encode(w24_PalMotionManagerClient) <> 24 then failwith "cmd_enc"
    match PalPlayMotionModeCmd.Decode(w24_PalMotionManagerClient) with
    | Some d when d.MotionPresetCode = cmd_PalMotionManagerClient.MotionPresetCode -> ()
    | _ -> failwith "cmd_dec"
    if (PalPlayMotionModeCmd.Decode(w24_PalMotionManagerClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_PalMotionManagerClient.[0] <- w24_PalMotionManagerClient.[0] ^^^ 0xffuy
    if (PalPlayMotionModeCmd.Decode(w24_PalMotionManagerClient)).IsSome then failwith "magic24"
    let (ost_PalMotionManagerClient, _) = sub_PalMotionManagerClient.ExecutePlayMotionPreset(cmd_PalMotionManagerClient, rb_PalMotionManagerClient)
    if ost_PalMotionManagerClient = 0u || sub_PalMotionManagerClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_PalWholeBodyTrajClient = PalWholeBodyTrajClient(client)
    let cmd_PalWholeBodyTrajClient = PalWholeBodyJointCmd.Sample()
    let bad_PalWholeBodyTrajClient = { cmd_PalWholeBodyTrajClient with GroupIdx = 12 }
    let w24_PalWholeBodyTrajClient = Array.zeroCreate<byte> 24
    let rb_PalWholeBodyTrajClient = Array.zeroCreate<byte> 32
    if bad_PalWholeBodyTrajClient.Validate() || bad_PalWholeBodyTrajClient.Encode(w24_PalWholeBodyTrajClient) >= 0 then failwith "bad_val"
    let (bst_PalWholeBodyTrajClient, _) = sub_PalWholeBodyTrajClient.SendTorsoAndArmGoal(bad_PalWholeBodyTrajClient, rb_PalWholeBodyTrajClient)
    if bst_PalWholeBodyTrajClient <> 22u || sub_PalWholeBodyTrajClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_PalWholeBodyTrajClient.Validate()) || cmd_PalWholeBodyTrajClient.Encode(w24_PalWholeBodyTrajClient) <> 24 then failwith "cmd_enc"
    match PalWholeBodyJointCmd.Decode(w24_PalWholeBodyTrajClient) with
    | Some d when d.GroupIdx = cmd_PalWholeBodyTrajClient.GroupIdx -> ()
    | _ -> failwith "cmd_dec"
    if (PalWholeBodyJointCmd.Decode(w24_PalWholeBodyTrajClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_PalWholeBodyTrajClient.[0] <- w24_PalWholeBodyTrajClient.[0] ^^^ 0xffuy
    if (PalWholeBodyJointCmd.Decode(w24_PalWholeBodyTrajClient)).IsSome then failwith "magic24"
    let (ost_PalWholeBodyTrajClient, _) = sub_PalWholeBodyTrajClient.SendTorsoAndArmGoal(cmd_PalWholeBodyTrajClient, rb_PalWholeBodyTrajClient)
    if ost_PalWholeBodyTrajClient = 0u || sub_PalWholeBodyTrajClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_PalGripperTtsClient = PalGripperTtsClient(client)
    let cmd_PalGripperTtsClient = PalGripperSpeechCmd.Sample()
    let bad_PalGripperTtsClient = { cmd_PalGripperTtsClient with GripperOpCode = 19 }
    let w24_PalGripperTtsClient = Array.zeroCreate<byte> 24
    let rb_PalGripperTtsClient = Array.zeroCreate<byte> 32
    if bad_PalGripperTtsClient.Validate() || bad_PalGripperTtsClient.Encode(w24_PalGripperTtsClient) >= 0 then failwith "bad_val"
    let (bst_PalGripperTtsClient, _) = sub_PalGripperTtsClient.CommandGripperAndTts(bad_PalGripperTtsClient, rb_PalGripperTtsClient)
    if bst_PalGripperTtsClient <> 22u || sub_PalGripperTtsClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_PalGripperTtsClient.Validate()) || cmd_PalGripperTtsClient.Encode(w24_PalGripperTtsClient) <> 24 then failwith "cmd_enc"
    match PalGripperSpeechCmd.Decode(w24_PalGripperTtsClient) with
    | Some d when d.GripperOpCode = cmd_PalGripperTtsClient.GripperOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (PalGripperSpeechCmd.Decode(w24_PalGripperTtsClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_PalGripperTtsClient.[0] <- w24_PalGripperTtsClient.[0] ^^^ 0xffuy
    if (PalGripperSpeechCmd.Decode(w24_PalGripperTtsClient)).IsSome then failwith "magic24"
    let (ost_PalGripperTtsClient, _) = sub_PalGripperTtsClient.CommandGripperAndTts(cmd_PalGripperTtsClient, rb_PalGripperTtsClient)
    if ost_PalGripperTtsClient = 0u || sub_PalGripperTtsClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_PalDiagnosticsClient = PalDiagnosticsClient(client)
    let cmd_PalDiagnosticsClient = PalControllerTelemetry.Sample()
    let bad_PalDiagnosticsClient = { cmd_PalDiagnosticsClient with ChargeLevelCode = 88 }
    let w24_PalDiagnosticsClient = Array.zeroCreate<byte> 24
    let rb_PalDiagnosticsClient = Array.zeroCreate<byte> 32
    if bad_PalDiagnosticsClient.Validate() || bad_PalDiagnosticsClient.Encode(w24_PalDiagnosticsClient) >= 0 then failwith "bad_val"
    let (bst_PalDiagnosticsClient, _) = sub_PalDiagnosticsClient.ReadBatteryAndDiagnostics(bad_PalDiagnosticsClient, rb_PalDiagnosticsClient)
    if bst_PalDiagnosticsClient <> 22u || sub_PalDiagnosticsClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_PalDiagnosticsClient.Validate()) || cmd_PalDiagnosticsClient.Encode(w24_PalDiagnosticsClient) <> 24 then failwith "cmd_enc"
    match PalControllerTelemetry.Decode(w24_PalDiagnosticsClient) with
    | Some d when d.ChargeLevelCode = cmd_PalDiagnosticsClient.ChargeLevelCode -> ()
    | _ -> failwith "cmd_dec"
    if (PalControllerTelemetry.Decode(w24_PalDiagnosticsClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_PalDiagnosticsClient.[0] <- w24_PalDiagnosticsClient.[0] ^^^ 0xffuy
    if (PalControllerTelemetry.Decode(w24_PalDiagnosticsClient)).IsSome then failwith "magic24"
    let (ost_PalDiagnosticsClient, _) = sub_PalDiagnosticsClient.ReadBatteryAndDiagnostics(cmd_PalDiagnosticsClient, rb_PalDiagnosticsClient)
    if ost_PalDiagnosticsClient = 0u || sub_PalDiagnosticsClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = PalWholeBodyJointCmd.Sample()
    let b3 = PalControllerTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (PalWholeBodyJointCmd.Decode(reasm.[0 .. 23]), PalControllerTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.GroupIdx = b1.GroupIdx && d3.ChargeLevelCode = b3.ChargeLevelCode -> ()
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
