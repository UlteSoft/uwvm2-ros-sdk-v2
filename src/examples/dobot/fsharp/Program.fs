// Complete dobot F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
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
        if actual.IsEnable <> expected.IsEnable then failwith "IsEnable"
        if actual.IsConnected <> expected.IsConnected then failwith "IsConnected"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy |]
    let reenc = Array.zeroCreate<byte> 6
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
    let (st1, gw) = client.DecodeWire(9043073u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(9043073u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(9043073u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 250 || DOBOT_MODE_INIT <> 1 then failwith "dom_meta"
    if wireTypeCount <> 294 || officialRecordCount <> 294 || routeCount <> 1206 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/amr/state") then failwith "route"
    if not (hasNativeMethod "DobotDashboard::EnableRobot") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "dobot_msgs_v4") then failwith "ng"
    let sub_DobotDashboardClient = DobotDashboardClient(client)
    let cmd_DobotDashboardClient = DobotDashboardModeCmd.Sample()
    let bad_DobotDashboardClient = { cmd_DobotDashboardClient with DashboardOpCode = 99 }
    let w24_DobotDashboardClient = Array.zeroCreate<byte> 24
    let rb_DobotDashboardClient = Array.zeroCreate<byte> 32
    if bad_DobotDashboardClient.Validate() || bad_DobotDashboardClient.Encode(w24_DobotDashboardClient) >= 0 then failwith "bad_val"
    let (bst_DobotDashboardClient, _) = sub_DobotDashboardClient.EnableAndClearError(bad_DobotDashboardClient, rb_DobotDashboardClient)
    if bst_DobotDashboardClient <> 22u || sub_DobotDashboardClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DobotDashboardClient.Validate()) || cmd_DobotDashboardClient.Encode(w24_DobotDashboardClient) <> 24 then failwith "cmd_enc"
    match DobotDashboardModeCmd.Decode(w24_DobotDashboardClient) with
    | Some d when d.DashboardOpCode = cmd_DobotDashboardClient.DashboardOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (DobotDashboardModeCmd.Decode(w24_DobotDashboardClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DobotDashboardClient.[0] <- w24_DobotDashboardClient.[0] ^^^ 0xffuy
    if (DobotDashboardModeCmd.Decode(w24_DobotDashboardClient)).IsSome then failwith "magic24"
    let (ost_DobotDashboardClient, _) = sub_DobotDashboardClient.EnableAndClearError(cmd_DobotDashboardClient, rb_DobotDashboardClient)
    if ost_DobotDashboardClient = 0u || sub_DobotDashboardClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DobotMotionMoveClient = DobotMotionMoveClient(client)
    let cmd_DobotMotionMoveClient = DobotMovJServoCmd.Sample()
    let bad_DobotMotionMoveClient = { cmd_DobotMotionMoveClient with MotionCmdCode = 40 }
    let w24_DobotMotionMoveClient = Array.zeroCreate<byte> 24
    let rb_DobotMotionMoveClient = Array.zeroCreate<byte> 32
    if bad_DobotMotionMoveClient.Validate() || bad_DobotMotionMoveClient.Encode(w24_DobotMotionMoveClient) >= 0 then failwith "bad_val"
    let (bst_DobotMotionMoveClient, _) = sub_DobotMotionMoveClient.SendMovJOrServoJ(bad_DobotMotionMoveClient, rb_DobotMotionMoveClient)
    if bst_DobotMotionMoveClient <> 22u || sub_DobotMotionMoveClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DobotMotionMoveClient.Validate()) || cmd_DobotMotionMoveClient.Encode(w24_DobotMotionMoveClient) <> 24 then failwith "cmd_enc"
    match DobotMovJServoCmd.Decode(w24_DobotMotionMoveClient) with
    | Some d when d.MotionCmdCode = cmd_DobotMotionMoveClient.MotionCmdCode -> ()
    | _ -> failwith "cmd_dec"
    if (DobotMovJServoCmd.Decode(w24_DobotMotionMoveClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DobotMotionMoveClient.[0] <- w24_DobotMotionMoveClient.[0] ^^^ 0xffuy
    if (DobotMovJServoCmd.Decode(w24_DobotMotionMoveClient)).IsSome then failwith "magic24"
    let (ost_DobotMotionMoveClient, _) = sub_DobotMotionMoveClient.SendMovJOrServoJ(cmd_DobotMotionMoveClient, rb_DobotMotionMoveClient)
    if ost_DobotMotionMoveClient = 0u || sub_DobotMotionMoveClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DobotToolIoGripperClient = DobotToolIoGripperClient(client)
    let cmd_DobotToolIoGripperClient = DobotToolIoCmd.Sample()
    let bad_DobotToolIoGripperClient = { cmd_DobotToolIoGripperClient with ToolDoIdx = 128 }
    let w24_DobotToolIoGripperClient = Array.zeroCreate<byte> 24
    let rb_DobotToolIoGripperClient = Array.zeroCreate<byte> 32
    if bad_DobotToolIoGripperClient.Validate() || bad_DobotToolIoGripperClient.Encode(w24_DobotToolIoGripperClient) >= 0 then failwith "bad_val"
    let (bst_DobotToolIoGripperClient, _) = sub_DobotToolIoGripperClient.SetToolDigitalOutput(bad_DobotToolIoGripperClient, rb_DobotToolIoGripperClient)
    if bst_DobotToolIoGripperClient <> 22u || sub_DobotToolIoGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DobotToolIoGripperClient.Validate()) || cmd_DobotToolIoGripperClient.Encode(w24_DobotToolIoGripperClient) <> 24 then failwith "cmd_enc"
    match DobotToolIoCmd.Decode(w24_DobotToolIoGripperClient) with
    | Some d when d.ToolDoIdx = cmd_DobotToolIoGripperClient.ToolDoIdx -> ()
    | _ -> failwith "cmd_dec"
    if (DobotToolIoCmd.Decode(w24_DobotToolIoGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DobotToolIoGripperClient.[0] <- w24_DobotToolIoGripperClient.[0] ^^^ 0xffuy
    if (DobotToolIoCmd.Decode(w24_DobotToolIoGripperClient)).IsSome then failwith "magic24"
    let (ost_DobotToolIoGripperClient, _) = sub_DobotToolIoGripperClient.SetToolDigitalOutput(cmd_DobotToolIoGripperClient, rb_DobotToolIoGripperClient)
    if ost_DobotToolIoGripperClient = 0u || sub_DobotToolIoGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DobotRealtimeTelemetryClient = DobotRealtimeTelemetryClient(client)
    let cmd_DobotRealtimeTelemetryClient = DobotRealtimeTelemetry.Sample()
    let bad_DobotRealtimeTelemetryClient = { cmd_DobotRealtimeTelemetryClient with RobotModeCode = 99 }
    let w24_DobotRealtimeTelemetryClient = Array.zeroCreate<byte> 24
    let rb_DobotRealtimeTelemetryClient = Array.zeroCreate<byte> 32
    if bad_DobotRealtimeTelemetryClient.Validate() || bad_DobotRealtimeTelemetryClient.Encode(w24_DobotRealtimeTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_DobotRealtimeTelemetryClient, _) = sub_DobotRealtimeTelemetryClient.ReadRobotStatusPacket(bad_DobotRealtimeTelemetryClient, rb_DobotRealtimeTelemetryClient)
    if bst_DobotRealtimeTelemetryClient <> 22u || sub_DobotRealtimeTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DobotRealtimeTelemetryClient.Validate()) || cmd_DobotRealtimeTelemetryClient.Encode(w24_DobotRealtimeTelemetryClient) <> 24 then failwith "cmd_enc"
    match DobotRealtimeTelemetry.Decode(w24_DobotRealtimeTelemetryClient) with
    | Some d when d.RobotModeCode = cmd_DobotRealtimeTelemetryClient.RobotModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (DobotRealtimeTelemetry.Decode(w24_DobotRealtimeTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DobotRealtimeTelemetryClient.[0] <- w24_DobotRealtimeTelemetryClient.[0] ^^^ 0xffuy
    if (DobotRealtimeTelemetry.Decode(w24_DobotRealtimeTelemetryClient)).IsSome then failwith "magic24"
    let (ost_DobotRealtimeTelemetryClient, _) = sub_DobotRealtimeTelemetryClient.ReadRobotStatusPacket(cmd_DobotRealtimeTelemetryClient, rb_DobotRealtimeTelemetryClient)
    if ost_DobotRealtimeTelemetryClient = 0u || sub_DobotRealtimeTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = DobotMovJServoCmd.Sample()
    let b3 = DobotRealtimeTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (DobotMovJServoCmd.Decode(reasm.[0 .. 23]), DobotRealtimeTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.MotionCmdCode = b1.MotionCmdCode && d3.RobotModeCode = b3.RobotModeCode -> ()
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
