// Complete abb F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.X <> expected.X then failwith "X"
        if actual.Y <> expected.Y then failwith "Y"
        if actual.Z <> expected.Z then failwith "Z"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 12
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
    let wbuf = Array.zeroCreate<byte> 76
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 250 || ABB_RWS_OPMODE_INIT <> 0 then failwith "dom_meta"
    if wireTypeCount <> 3 || officialRecordCount <> 139 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "std_msgs/Header") then failwith "rec"
    if not (hasRoute "/abb/read") then failwith "route"
    if not (hasNativeMethod "Channel::getMechanicalUnitGroupName") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "std_msgs") then failwith "ng"
    let sub_AbbRwsStateMachineClient = AbbRwsStateMachineClient(client)
    let cmd_AbbRwsStateMachineClient = AbbRwsStateCmd.Sample()
    let bad_AbbRwsStateMachineClient = { cmd_AbbRwsStateMachineClient with OpModeCode = 99 }
    let w24_AbbRwsStateMachineClient = Array.zeroCreate<byte> 24
    let rb_AbbRwsStateMachineClient = Array.zeroCreate<byte> 32
    if bad_AbbRwsStateMachineClient.Validate() || bad_AbbRwsStateMachineClient.Encode(w24_AbbRwsStateMachineClient) >= 0 then failwith "bad_val"
    let (bst_AbbRwsStateMachineClient, _) = sub_AbbRwsStateMachineClient.SetAutoMotorsAndRapid(bad_AbbRwsStateMachineClient, rb_AbbRwsStateMachineClient)
    if bst_AbbRwsStateMachineClient <> 22u || sub_AbbRwsStateMachineClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AbbRwsStateMachineClient.Validate()) || cmd_AbbRwsStateMachineClient.Encode(w24_AbbRwsStateMachineClient) <> 24 then failwith "cmd_enc"
    match AbbRwsStateCmd.Decode(w24_AbbRwsStateMachineClient) with
    | Some d when d.OpModeCode = cmd_AbbRwsStateMachineClient.OpModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AbbRwsStateCmd.Decode(w24_AbbRwsStateMachineClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AbbRwsStateMachineClient.[0] <- w24_AbbRwsStateMachineClient.[0] ^^^ 0xffuy
    if (AbbRwsStateCmd.Decode(w24_AbbRwsStateMachineClient)).IsSome then failwith "magic24"
    let (ost_AbbRwsStateMachineClient, _) = sub_AbbRwsStateMachineClient.SetAutoMotorsAndRapid(cmd_AbbRwsStateMachineClient, rb_AbbRwsStateMachineClient)
    if ost_AbbRwsStateMachineClient = 0u || sub_AbbRwsStateMachineClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AbbEgmGuidanceClient = AbbEgmGuidanceClient(client)
    let cmd_AbbEgmGuidanceClient = AbbEgmJointCmd.Sample()
    let bad_AbbEgmGuidanceClient = { cmd_AbbEgmGuidanceClient with EgmChannelIdx = 16 }
    let w24_AbbEgmGuidanceClient = Array.zeroCreate<byte> 24
    let rb_AbbEgmGuidanceClient = Array.zeroCreate<byte> 32
    if bad_AbbEgmGuidanceClient.Validate() || bad_AbbEgmGuidanceClient.Encode(w24_AbbEgmGuidanceClient) >= 0 then failwith "bad_val"
    let (bst_AbbEgmGuidanceClient, _) = sub_AbbEgmGuidanceClient.SendEgmJointReference(bad_AbbEgmGuidanceClient, rb_AbbEgmGuidanceClient)
    if bst_AbbEgmGuidanceClient <> 22u || sub_AbbEgmGuidanceClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AbbEgmGuidanceClient.Validate()) || cmd_AbbEgmGuidanceClient.Encode(w24_AbbEgmGuidanceClient) <> 24 then failwith "cmd_enc"
    match AbbEgmJointCmd.Decode(w24_AbbEgmGuidanceClient) with
    | Some d when d.EgmChannelIdx = cmd_AbbEgmGuidanceClient.EgmChannelIdx -> ()
    | _ -> failwith "cmd_dec"
    if (AbbEgmJointCmd.Decode(w24_AbbEgmGuidanceClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AbbEgmGuidanceClient.[0] <- w24_AbbEgmGuidanceClient.[0] ^^^ 0xffuy
    if (AbbEgmJointCmd.Decode(w24_AbbEgmGuidanceClient)).IsSome then failwith "magic24"
    let (ost_AbbEgmGuidanceClient, _) = sub_AbbEgmGuidanceClient.SendEgmJointReference(cmd_AbbEgmGuidanceClient, rb_AbbEgmGuidanceClient)
    if ost_AbbEgmGuidanceClient = 0u || sub_AbbEgmGuidanceClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AbbRapidIoClient = AbbRapidIoClient(client)
    let cmd_AbbRapidIoClient = AbbRapidIoCmd.Sample()
    let bad_AbbRapidIoClient = { cmd_AbbRapidIoClient with SignalPortIdx = 512 }
    let w24_AbbRapidIoClient = Array.zeroCreate<byte> 24
    let rb_AbbRapidIoClient = Array.zeroCreate<byte> 32
    if bad_AbbRapidIoClient.Validate() || bad_AbbRapidIoClient.Encode(w24_AbbRapidIoClient) >= 0 then failwith "bad_val"
    let (bst_AbbRapidIoClient, _) = sub_AbbRapidIoClient.WriteSignalAndSymbol(bad_AbbRapidIoClient, rb_AbbRapidIoClient)
    if bst_AbbRapidIoClient <> 22u || sub_AbbRapidIoClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AbbRapidIoClient.Validate()) || cmd_AbbRapidIoClient.Encode(w24_AbbRapidIoClient) <> 24 then failwith "cmd_enc"
    match AbbRapidIoCmd.Decode(w24_AbbRapidIoClient) with
    | Some d when d.SignalPortIdx = cmd_AbbRapidIoClient.SignalPortIdx -> ()
    | _ -> failwith "cmd_dec"
    if (AbbRapidIoCmd.Decode(w24_AbbRapidIoClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AbbRapidIoClient.[0] <- w24_AbbRapidIoClient.[0] ^^^ 0xffuy
    if (AbbRapidIoCmd.Decode(w24_AbbRapidIoClient)).IsSome then failwith "magic24"
    let (ost_AbbRapidIoClient, _) = sub_AbbRapidIoClient.WriteSignalAndSymbol(cmd_AbbRapidIoClient, rb_AbbRapidIoClient)
    if ost_AbbRapidIoClient = 0u || sub_AbbRapidIoClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AbbControllerMonitorClient = AbbControllerMonitorClient(client)
    let cmd_AbbControllerMonitorClient = AbbEgmControllerTelemetry.Sample()
    let bad_AbbControllerMonitorClient = { cmd_AbbControllerMonitorClient with CtrlModeCode = 99 }
    let w24_AbbControllerMonitorClient = Array.zeroCreate<byte> 24
    let rb_AbbControllerMonitorClient = Array.zeroCreate<byte> 32
    if bad_AbbControllerMonitorClient.Validate() || bad_AbbControllerMonitorClient.Encode(w24_AbbControllerMonitorClient) >= 0 then failwith "bad_val"
    let (bst_AbbControllerMonitorClient, _) = sub_AbbControllerMonitorClient.MonitorControllerState(bad_AbbControllerMonitorClient, rb_AbbControllerMonitorClient)
    if bst_AbbControllerMonitorClient <> 22u || sub_AbbControllerMonitorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AbbControllerMonitorClient.Validate()) || cmd_AbbControllerMonitorClient.Encode(w24_AbbControllerMonitorClient) <> 24 then failwith "cmd_enc"
    match AbbEgmControllerTelemetry.Decode(w24_AbbControllerMonitorClient) with
    | Some d when d.CtrlModeCode = cmd_AbbControllerMonitorClient.CtrlModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AbbEgmControllerTelemetry.Decode(w24_AbbControllerMonitorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AbbControllerMonitorClient.[0] <- w24_AbbControllerMonitorClient.[0] ^^^ 0xffuy
    if (AbbEgmControllerTelemetry.Decode(w24_AbbControllerMonitorClient)).IsSome then failwith "magic24"
    let (ost_AbbControllerMonitorClient, _) = sub_AbbControllerMonitorClient.MonitorControllerState(cmd_AbbControllerMonitorClient, rb_AbbControllerMonitorClient)
    if ost_AbbControllerMonitorClient = 0u || sub_AbbControllerMonitorClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = AbbEgmJointCmd.Sample()
    let b3 = AbbEgmControllerTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (AbbEgmJointCmd.Decode(reasm.[0 .. 23]), AbbEgmControllerTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.EgmChannelIdx = b1.EgmChannelIdx && d3.CtrlModeCode = b3.CtrlModeCode -> ()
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
