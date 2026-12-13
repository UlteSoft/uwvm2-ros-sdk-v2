// Complete doosan F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Level <> expected.Level then failwith "Level"
        if actual.Group <> expected.Group then failwith "Group"
        if actual.Index <> expected.Index then failwith "Index"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 42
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
    let gbuf = Array.zeroCreate<byte> 70
    let wbuf = Array.zeroCreate<byte> 76
    let (st1, gw) = client.DecodeWire(5509679u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(5509679u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(5509679u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 1000 || DR_STATE_INITIALIZING <> 0 then failwith "dom_meta"
    if wireTypeCount <> 356 || officialRecordCount <> 356 || routeCount <> 3854 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/dsr_joint_position_controller/command") then failwith "route"
    if not (hasNativeMethod "c/CheckNewFlange") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "drfl") then failwith "ng"
    let sub_DoosanAccessControlClient = DoosanAccessControlClient(client)
    let cmd_DoosanAccessControlClient = DoosanAccessModeCmd.Sample()
    let bad_DoosanAccessControlClient = { cmd_DoosanAccessControlClient with AccessCtrlCode = 20 }
    let w24_DoosanAccessControlClient = Array.zeroCreate<byte> 24
    let rb_DoosanAccessControlClient = Array.zeroCreate<byte> 32
    if bad_DoosanAccessControlClient.Validate() || bad_DoosanAccessControlClient.Encode(w24_DoosanAccessControlClient) >= 0 then failwith "bad_val"
    let (bst_DoosanAccessControlClient, _) = sub_DoosanAccessControlClient.RequestAccessAndMode(bad_DoosanAccessControlClient, rb_DoosanAccessControlClient)
    if bst_DoosanAccessControlClient <> 22u || sub_DoosanAccessControlClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DoosanAccessControlClient.Validate()) || cmd_DoosanAccessControlClient.Encode(w24_DoosanAccessControlClient) <> 24 then failwith "cmd_enc"
    match DoosanAccessModeCmd.Decode(w24_DoosanAccessControlClient) with
    | Some d when d.AccessCtrlCode = cmd_DoosanAccessControlClient.AccessCtrlCode -> ()
    | _ -> failwith "cmd_dec"
    if (DoosanAccessModeCmd.Decode(w24_DoosanAccessControlClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DoosanAccessControlClient.[0] <- w24_DoosanAccessControlClient.[0] ^^^ 0xffuy
    if (DoosanAccessModeCmd.Decode(w24_DoosanAccessControlClient)).IsSome then failwith "magic24"
    let (ost_DoosanAccessControlClient, _) = sub_DoosanAccessControlClient.RequestAccessAndMode(cmd_DoosanAccessControlClient, rb_DoosanAccessControlClient)
    if ost_DoosanAccessControlClient = 0u || sub_DoosanAccessControlClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DoosanRtMotionClient = DoosanRtMotionClient(client)
    let cmd_DoosanRtMotionClient = DoosanMoveJRtCmd.Sample()
    let bad_DoosanRtMotionClient = { cmd_DoosanRtMotionClient with TrajCoordMode = 18 }
    let w24_DoosanRtMotionClient = Array.zeroCreate<byte> 24
    let rb_DoosanRtMotionClient = Array.zeroCreate<byte> 32
    if bad_DoosanRtMotionClient.Validate() || bad_DoosanRtMotionClient.Encode(w24_DoosanRtMotionClient) >= 0 then failwith "bad_val"
    let (bst_DoosanRtMotionClient, _) = sub_DoosanRtMotionClient.SendRtServoJoint(bad_DoosanRtMotionClient, rb_DoosanRtMotionClient)
    if bst_DoosanRtMotionClient <> 22u || sub_DoosanRtMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DoosanRtMotionClient.Validate()) || cmd_DoosanRtMotionClient.Encode(w24_DoosanRtMotionClient) <> 24 then failwith "cmd_enc"
    match DoosanMoveJRtCmd.Decode(w24_DoosanRtMotionClient) with
    | Some d when d.TrajCoordMode = cmd_DoosanRtMotionClient.TrajCoordMode -> ()
    | _ -> failwith "cmd_dec"
    if (DoosanMoveJRtCmd.Decode(w24_DoosanRtMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DoosanRtMotionClient.[0] <- w24_DoosanRtMotionClient.[0] ^^^ 0xffuy
    if (DoosanMoveJRtCmd.Decode(w24_DoosanRtMotionClient)).IsSome then failwith "magic24"
    let (ost_DoosanRtMotionClient, _) = sub_DoosanRtMotionClient.SendRtServoJoint(cmd_DoosanRtMotionClient, rb_DoosanRtMotionClient)
    if ost_DoosanRtMotionClient = 0u || sub_DoosanRtMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DoosanForceComplianceClient = DoosanForceComplianceClient(client)
    let cmd_DoosanForceComplianceClient = DoosanForceControlCmd.Sample()
    let bad_DoosanForceComplianceClient = { cmd_DoosanForceComplianceClient with ComplianceEnable = 5 }
    let w24_DoosanForceComplianceClient = Array.zeroCreate<byte> 24
    let rb_DoosanForceComplianceClient = Array.zeroCreate<byte> 32
    if bad_DoosanForceComplianceClient.Validate() || bad_DoosanForceComplianceClient.Encode(w24_DoosanForceComplianceClient) >= 0 then failwith "bad_val"
    let (bst_DoosanForceComplianceClient, _) = sub_DoosanForceComplianceClient.ConfigureTaskCompliance(bad_DoosanForceComplianceClient, rb_DoosanForceComplianceClient)
    if bst_DoosanForceComplianceClient <> 22u || sub_DoosanForceComplianceClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DoosanForceComplianceClient.Validate()) || cmd_DoosanForceComplianceClient.Encode(w24_DoosanForceComplianceClient) <> 24 then failwith "cmd_enc"
    match DoosanForceControlCmd.Decode(w24_DoosanForceComplianceClient) with
    | Some d when d.ComplianceEnable = cmd_DoosanForceComplianceClient.ComplianceEnable -> ()
    | _ -> failwith "cmd_dec"
    if (DoosanForceControlCmd.Decode(w24_DoosanForceComplianceClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DoosanForceComplianceClient.[0] <- w24_DoosanForceComplianceClient.[0] ^^^ 0xffuy
    if (DoosanForceControlCmd.Decode(w24_DoosanForceComplianceClient)).IsSome then failwith "magic24"
    let (ost_DoosanForceComplianceClient, _) = sub_DoosanForceComplianceClient.ConfigureTaskCompliance(cmd_DoosanForceComplianceClient, rb_DoosanForceComplianceClient)
    if ost_DoosanForceComplianceClient = 0u || sub_DoosanForceComplianceClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DoosanMonitoringTelemetryClient = DoosanMonitoringTelemetryClient(client)
    let cmd_DoosanMonitoringTelemetryClient = DoosanMonitoringTelemetry.Sample()
    let bad_DoosanMonitoringTelemetryClient = { cmd_DoosanMonitoringTelemetryClient with RobotStateCode = 99 }
    let w24_DoosanMonitoringTelemetryClient = Array.zeroCreate<byte> 24
    let rb_DoosanMonitoringTelemetryClient = Array.zeroCreate<byte> 32
    if bad_DoosanMonitoringTelemetryClient.Validate() || bad_DoosanMonitoringTelemetryClient.Encode(w24_DoosanMonitoringTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_DoosanMonitoringTelemetryClient, _) = sub_DoosanMonitoringTelemetryClient.PollMonitoringAndAlarm(bad_DoosanMonitoringTelemetryClient, rb_DoosanMonitoringTelemetryClient)
    if bst_DoosanMonitoringTelemetryClient <> 22u || sub_DoosanMonitoringTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DoosanMonitoringTelemetryClient.Validate()) || cmd_DoosanMonitoringTelemetryClient.Encode(w24_DoosanMonitoringTelemetryClient) <> 24 then failwith "cmd_enc"
    match DoosanMonitoringTelemetry.Decode(w24_DoosanMonitoringTelemetryClient) with
    | Some d when d.RobotStateCode = cmd_DoosanMonitoringTelemetryClient.RobotStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (DoosanMonitoringTelemetry.Decode(w24_DoosanMonitoringTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DoosanMonitoringTelemetryClient.[0] <- w24_DoosanMonitoringTelemetryClient.[0] ^^^ 0xffuy
    if (DoosanMonitoringTelemetry.Decode(w24_DoosanMonitoringTelemetryClient)).IsSome then failwith "magic24"
    let (ost_DoosanMonitoringTelemetryClient, _) = sub_DoosanMonitoringTelemetryClient.PollMonitoringAndAlarm(cmd_DoosanMonitoringTelemetryClient, rb_DoosanMonitoringTelemetryClient)
    if ost_DoosanMonitoringTelemetryClient = 0u || sub_DoosanMonitoringTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = DoosanMoveJRtCmd.Sample()
    let b3 = DoosanMonitoringTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (DoosanMoveJRtCmd.Decode(reasm.[0 .. 23]), DoosanMonitoringTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.TrajCoordMode = b1.TrajCoordMode && d3.RobotStateCode = b3.RobotStateCode -> ()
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
