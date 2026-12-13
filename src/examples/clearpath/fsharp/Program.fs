// Complete clearpath F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.State <> expected.State then failwith "State"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 1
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
    let gbuf = Array.zeroCreate<byte> 72
    let wbuf = Array.zeroCreate<byte> 76
    let (st1, gw) = client.DecodeWire(33557060u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(33557060u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(33557060u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 4 || domainControlHz <> 100 || CLEARPATH_DOCK_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 96 || officialRecordCount <> 96 || routeCount <> 1240 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/autonomy_api/v1_3/appliance/pallet_pose") then failwith "route"
    if not (hasNativeMethod "PlatformController::SetStopStatus") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "clearpath_platform_msgs") then failwith "ng"
    let sub_ClearpathPlatformModeClient = ClearpathPlatformModeClient(client)
    let cmd_ClearpathPlatformModeClient = ClearpathPlatformModeCmd.Sample()
    let bad_ClearpathPlatformModeClient = { cmd_ClearpathPlatformModeClient with PlatformModeCode = 44 }
    let w24_ClearpathPlatformModeClient = Array.zeroCreate<byte> 24
    let rb_ClearpathPlatformModeClient = Array.zeroCreate<byte> 32
    if bad_ClearpathPlatformModeClient.Validate() || bad_ClearpathPlatformModeClient.Encode(w24_ClearpathPlatformModeClient) >= 0 then failwith "bad_val"
    let (bst_ClearpathPlatformModeClient, _) = sub_ClearpathPlatformModeClient.ConfigureSafetyAndDriveMode(bad_ClearpathPlatformModeClient, rb_ClearpathPlatformModeClient)
    if bst_ClearpathPlatformModeClient <> 22u || sub_ClearpathPlatformModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_ClearpathPlatformModeClient.Validate()) || cmd_ClearpathPlatformModeClient.Encode(w24_ClearpathPlatformModeClient) <> 24 then failwith "cmd_enc"
    match ClearpathPlatformModeCmd.Decode(w24_ClearpathPlatformModeClient) with
    | Some d when d.PlatformModeCode = cmd_ClearpathPlatformModeClient.PlatformModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (ClearpathPlatformModeCmd.Decode(w24_ClearpathPlatformModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_ClearpathPlatformModeClient.[0] <- w24_ClearpathPlatformModeClient.[0] ^^^ 0xffuy
    if (ClearpathPlatformModeCmd.Decode(w24_ClearpathPlatformModeClient)).IsSome then failwith "magic24"
    let (ost_ClearpathPlatformModeClient, _) = sub_ClearpathPlatformModeClient.ConfigureSafetyAndDriveMode(cmd_ClearpathPlatformModeClient, rb_ClearpathPlatformModeClient)
    if ost_ClearpathPlatformModeClient = 0u || sub_ClearpathPlatformModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_ClearpathDriveMotionClient = ClearpathDriveMotionClient(client)
    let cmd_ClearpathDriveMotionClient = ClearpathCmdVelDriveCmd.Sample()
    let bad_ClearpathDriveMotionClient = { cmd_ClearpathDriveMotionClient with KinematicsMode = 20 }
    let w24_ClearpathDriveMotionClient = Array.zeroCreate<byte> 24
    let rb_ClearpathDriveMotionClient = Array.zeroCreate<byte> 32
    if bad_ClearpathDriveMotionClient.Validate() || bad_ClearpathDriveMotionClient.Encode(w24_ClearpathDriveMotionClient) >= 0 then failwith "bad_val"
    let (bst_ClearpathDriveMotionClient, _) = sub_ClearpathDriveMotionClient.PublishVelocityTwist(bad_ClearpathDriveMotionClient, rb_ClearpathDriveMotionClient)
    if bst_ClearpathDriveMotionClient <> 22u || sub_ClearpathDriveMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_ClearpathDriveMotionClient.Validate()) || cmd_ClearpathDriveMotionClient.Encode(w24_ClearpathDriveMotionClient) <> 24 then failwith "cmd_enc"
    match ClearpathCmdVelDriveCmd.Decode(w24_ClearpathDriveMotionClient) with
    | Some d when d.KinematicsMode = cmd_ClearpathDriveMotionClient.KinematicsMode -> ()
    | _ -> failwith "cmd_dec"
    if (ClearpathCmdVelDriveCmd.Decode(w24_ClearpathDriveMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_ClearpathDriveMotionClient.[0] <- w24_ClearpathDriveMotionClient.[0] ^^^ 0xffuy
    if (ClearpathCmdVelDriveCmd.Decode(w24_ClearpathDriveMotionClient)).IsSome then failwith "magic24"
    let (ost_ClearpathDriveMotionClient, _) = sub_ClearpathDriveMotionClient.PublishVelocityTwist(cmd_ClearpathDriveMotionClient, rb_ClearpathDriveMotionClient)
    if ost_ClearpathDriveMotionClient = 0u || sub_ClearpathDriveMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_ClearpathDockLightingClient = ClearpathDockLightingClient(client)
    let cmd_ClearpathDockLightingClient = ClearpathDockLightCmd.Sample()
    let bad_ClearpathDockLightingClient = { cmd_ClearpathDockLightingClient with DockActionCode = 30 }
    let w24_ClearpathDockLightingClient = Array.zeroCreate<byte> 24
    let rb_ClearpathDockLightingClient = Array.zeroCreate<byte> 32
    if bad_ClearpathDockLightingClient.Validate() || bad_ClearpathDockLightingClient.Encode(w24_ClearpathDockLightingClient) >= 0 then failwith "bad_val"
    let (bst_ClearpathDockLightingClient, _) = sub_ClearpathDockLightingClient.TriggerDockAndLights(bad_ClearpathDockLightingClient, rb_ClearpathDockLightingClient)
    if bst_ClearpathDockLightingClient <> 22u || sub_ClearpathDockLightingClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_ClearpathDockLightingClient.Validate()) || cmd_ClearpathDockLightingClient.Encode(w24_ClearpathDockLightingClient) <> 24 then failwith "cmd_enc"
    match ClearpathDockLightCmd.Decode(w24_ClearpathDockLightingClient) with
    | Some d when d.DockActionCode = cmd_ClearpathDockLightingClient.DockActionCode -> ()
    | _ -> failwith "cmd_dec"
    if (ClearpathDockLightCmd.Decode(w24_ClearpathDockLightingClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_ClearpathDockLightingClient.[0] <- w24_ClearpathDockLightingClient.[0] ^^^ 0xffuy
    if (ClearpathDockLightCmd.Decode(w24_ClearpathDockLightingClient)).IsSome then failwith "magic24"
    let (ost_ClearpathDockLightingClient, _) = sub_ClearpathDockLightingClient.TriggerDockAndLights(cmd_ClearpathDockLightingClient, rb_ClearpathDockLightingClient)
    if ost_ClearpathDockLightingClient = 0u || sub_ClearpathDockLightingClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_ClearpathBmsTelemetryClient = ClearpathBmsTelemetryClient(client)
    let cmd_ClearpathBmsTelemetryClient = ClearpathBmsTelemetry.Sample()
    let bad_ClearpathBmsTelemetryClient = { cmd_ClearpathBmsTelemetryClient with DockStateCode = 77 }
    let w24_ClearpathBmsTelemetryClient = Array.zeroCreate<byte> 24
    let rb_ClearpathBmsTelemetryClient = Array.zeroCreate<byte> 32
    if bad_ClearpathBmsTelemetryClient.Validate() || bad_ClearpathBmsTelemetryClient.Encode(w24_ClearpathBmsTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_ClearpathBmsTelemetryClient, _) = sub_ClearpathBmsTelemetryClient.DecodeDockAndBattery(bad_ClearpathBmsTelemetryClient, rb_ClearpathBmsTelemetryClient)
    if bst_ClearpathBmsTelemetryClient <> 22u || sub_ClearpathBmsTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_ClearpathBmsTelemetryClient.Validate()) || cmd_ClearpathBmsTelemetryClient.Encode(w24_ClearpathBmsTelemetryClient) <> 24 then failwith "cmd_enc"
    match ClearpathBmsTelemetry.Decode(w24_ClearpathBmsTelemetryClient) with
    | Some d when d.DockStateCode = cmd_ClearpathBmsTelemetryClient.DockStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (ClearpathBmsTelemetry.Decode(w24_ClearpathBmsTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_ClearpathBmsTelemetryClient.[0] <- w24_ClearpathBmsTelemetryClient.[0] ^^^ 0xffuy
    if (ClearpathBmsTelemetry.Decode(w24_ClearpathBmsTelemetryClient)).IsSome then failwith "magic24"
    let (ost_ClearpathBmsTelemetryClient, _) = sub_ClearpathBmsTelemetryClient.DecodeDockAndBattery(cmd_ClearpathBmsTelemetryClient, rb_ClearpathBmsTelemetryClient)
    if ost_ClearpathBmsTelemetryClient = 0u || sub_ClearpathBmsTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = ClearpathCmdVelDriveCmd.Sample()
    let b3 = ClearpathBmsTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (ClearpathCmdVelDriveCmd.Decode(reasm.[0 .. 23]), ClearpathBmsTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.KinematicsMode = b1.KinematicsMode && d3.DockStateCode = b3.DockStateCode -> ()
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
