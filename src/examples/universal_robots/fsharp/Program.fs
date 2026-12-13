// Complete universal_robots F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x03uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x03uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Status <> expected.Status then failwith "Status"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy |]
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
    let gbuf = Array.zeroCreate<byte> 65
    let wbuf = Array.zeroCreate<byte> 69
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 500 || UR_MODE_POWER_OFF <> 3 then failwith "dom_meta"
    if wireTypeCount <> 3 || officialRecordCount <> 96 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "ur_dashboard_msgs/msg/OperationalMode") then failwith "rec"
    if not (hasRoute "/universal_robots/read") then failwith "route"
    if not (hasNativeMethod "RTDEControlInterface::moveJ") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "ur_dashboard_msgs") then failwith "ng"
    let sub_UrDashboardClient = UrDashboardClient(client)
    let cmd_UrDashboardClient = UrDashboardModeCmd.Sample()
    let bad_UrDashboardClient = { cmd_UrDashboardClient with DashboardOpCode = 77 }
    let w24_UrDashboardClient = Array.zeroCreate<byte> 24
    let rb_UrDashboardClient = Array.zeroCreate<byte> 32
    if bad_UrDashboardClient.Validate() || bad_UrDashboardClient.Encode(w24_UrDashboardClient) >= 0 then failwith "bad_val"
    let (bst_UrDashboardClient, _) = sub_UrDashboardClient.PowerOnAndReleaseBrakes(bad_UrDashboardClient, rb_UrDashboardClient)
    if bst_UrDashboardClient <> 22u || sub_UrDashboardClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UrDashboardClient.Validate()) || cmd_UrDashboardClient.Encode(w24_UrDashboardClient) <> 24 then failwith "cmd_enc"
    match UrDashboardModeCmd.Decode(w24_UrDashboardClient) with
    | Some d when d.DashboardOpCode = cmd_UrDashboardClient.DashboardOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (UrDashboardModeCmd.Decode(w24_UrDashboardClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UrDashboardClient.[0] <- w24_UrDashboardClient.[0] ^^^ 0xffuy
    if (UrDashboardModeCmd.Decode(w24_UrDashboardClient)).IsSome then failwith "magic24"
    let (ost_UrDashboardClient, _) = sub_UrDashboardClient.PowerOnAndReleaseBrakes(cmd_UrDashboardClient, rb_UrDashboardClient)
    if ost_UrDashboardClient = 0u || sub_UrDashboardClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UrRtdeControlClient = UrRtdeControlClient(client)
    let cmd_UrRtdeControlClient = UrRtdeServoJCmd.Sample()
    let bad_UrRtdeControlClient = { cmd_UrRtdeControlClient with AxisIndex = 12 }
    let w24_UrRtdeControlClient = Array.zeroCreate<byte> 24
    let rb_UrRtdeControlClient = Array.zeroCreate<byte> 32
    if bad_UrRtdeControlClient.Validate() || bad_UrRtdeControlClient.Encode(w24_UrRtdeControlClient) >= 0 then failwith "bad_val"
    let (bst_UrRtdeControlClient, _) = sub_UrRtdeControlClient.SendRtdeServoJ(bad_UrRtdeControlClient, rb_UrRtdeControlClient)
    if bst_UrRtdeControlClient <> 22u || sub_UrRtdeControlClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UrRtdeControlClient.Validate()) || cmd_UrRtdeControlClient.Encode(w24_UrRtdeControlClient) <> 24 then failwith "cmd_enc"
    match UrRtdeServoJCmd.Decode(w24_UrRtdeControlClient) with
    | Some d when d.AxisIndex = cmd_UrRtdeControlClient.AxisIndex -> ()
    | _ -> failwith "cmd_dec"
    if (UrRtdeServoJCmd.Decode(w24_UrRtdeControlClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UrRtdeControlClient.[0] <- w24_UrRtdeControlClient.[0] ^^^ 0xffuy
    if (UrRtdeServoJCmd.Decode(w24_UrRtdeControlClient)).IsSome then failwith "magic24"
    let (ost_UrRtdeControlClient, _) = sub_UrRtdeControlClient.SendRtdeServoJ(cmd_UrRtdeControlClient, rb_UrRtdeControlClient)
    if ost_UrRtdeControlClient = 0u || sub_UrRtdeControlClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UrToolIoClient = UrToolIoClient(client)
    let cmd_UrToolIoClient = UrToolIoPayloadCmd.Sample()
    let bad_UrToolIoClient = { cmd_UrToolIoClient with ToolVoltageV = 60 }
    let w24_UrToolIoClient = Array.zeroCreate<byte> 24
    let rb_UrToolIoClient = Array.zeroCreate<byte> 32
    if bad_UrToolIoClient.Validate() || bad_UrToolIoClient.Encode(w24_UrToolIoClient) >= 0 then failwith "bad_val"
    let (bst_UrToolIoClient, _) = sub_UrToolIoClient.SetToolVoltageAndPayload(bad_UrToolIoClient, rb_UrToolIoClient)
    if bst_UrToolIoClient <> 22u || sub_UrToolIoClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UrToolIoClient.Validate()) || cmd_UrToolIoClient.Encode(w24_UrToolIoClient) <> 24 then failwith "cmd_enc"
    match UrToolIoPayloadCmd.Decode(w24_UrToolIoClient) with
    | Some d when d.ToolVoltageV = cmd_UrToolIoClient.ToolVoltageV -> ()
    | _ -> failwith "cmd_dec"
    if (UrToolIoPayloadCmd.Decode(w24_UrToolIoClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UrToolIoClient.[0] <- w24_UrToolIoClient.[0] ^^^ 0xffuy
    if (UrToolIoPayloadCmd.Decode(w24_UrToolIoClient)).IsSome then failwith "magic24"
    let (ost_UrToolIoClient, _) = sub_UrToolIoClient.SetToolVoltageAndPayload(cmd_UrToolIoClient, rb_UrToolIoClient)
    if ost_UrToolIoClient = 0u || sub_UrToolIoClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_UrRtdeReceiveClient = UrRtdeReceiveClient(client)
    let cmd_UrRtdeReceiveClient = UrRtdeReceiveTelemetry.Sample()
    let bad_UrRtdeReceiveClient = { cmd_UrRtdeReceiveClient with RobotModeCode = 99 }
    let w24_UrRtdeReceiveClient = Array.zeroCreate<byte> 24
    let rb_UrRtdeReceiveClient = Array.zeroCreate<byte> 32
    if bad_UrRtdeReceiveClient.Validate() || bad_UrRtdeReceiveClient.Encode(w24_UrRtdeReceiveClient) >= 0 then failwith "bad_val"
    let (bst_UrRtdeReceiveClient, _) = sub_UrRtdeReceiveClient.ReadRtdeAndSafetyStatus(bad_UrRtdeReceiveClient, rb_UrRtdeReceiveClient)
    if bst_UrRtdeReceiveClient <> 22u || sub_UrRtdeReceiveClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_UrRtdeReceiveClient.Validate()) || cmd_UrRtdeReceiveClient.Encode(w24_UrRtdeReceiveClient) <> 24 then failwith "cmd_enc"
    match UrRtdeReceiveTelemetry.Decode(w24_UrRtdeReceiveClient) with
    | Some d when d.RobotModeCode = cmd_UrRtdeReceiveClient.RobotModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (UrRtdeReceiveTelemetry.Decode(w24_UrRtdeReceiveClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_UrRtdeReceiveClient.[0] <- w24_UrRtdeReceiveClient.[0] ^^^ 0xffuy
    if (UrRtdeReceiveTelemetry.Decode(w24_UrRtdeReceiveClient)).IsSome then failwith "magic24"
    let (ost_UrRtdeReceiveClient, _) = sub_UrRtdeReceiveClient.ReadRtdeAndSafetyStatus(cmd_UrRtdeReceiveClient, rb_UrRtdeReceiveClient)
    if ost_UrRtdeReceiveClient = 0u || sub_UrRtdeReceiveClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = UrRtdeServoJCmd.Sample()
    let b3 = UrRtdeReceiveTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (UrRtdeServoJCmd.Decode(reasm.[0 .. 23]), UrRtdeReceiveTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.AxisIndex = b1.AxisIndex && d3.RobotModeCode = b3.RobotModeCode -> ()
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
