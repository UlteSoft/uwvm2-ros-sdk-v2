// Complete nvidia F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.LeftTicks <> expected.LeftTicks then failwith "LeftTicks"
        if actual.RightTicks <> expected.RightTicks then failwith "RightTicks"
        if actual.EncoderTimestamp <> expected.EncoderTimestamp then failwith "EncoderTimestamp"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x12uy; 0x34uy; 0x56uy; 0x78uy; 0x00uy; 0x74uy; 0xcbuy; 0xb1uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy |]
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
    let gbuf = Array.zeroCreate<byte> 97
    let wbuf = Array.zeroCreate<byte> 108
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 4 || domainControlHz <> 100 || NOVA_STATE_UNCONFIGURED <> 1 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 19 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "isaac_ros_nova_interfaces/EncoderTicks") then failwith "rec"
    if not (hasRoute "/nvidia/read") then failwith "route"
    if not (hasNativeMethod "NovaNode::OnConfigure") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "isaac_ros_nova_interfaces") then failwith "ng"
    let sub_NovaSystemLifecycleClient = NovaSystemLifecycleClient(client)
    let cmd_NovaSystemLifecycleClient = NovaLifecycleModeCmd.Sample()
    let bad_NovaSystemLifecycleClient = { cmd_NovaSystemLifecycleClient with LifecycleReqCode = 99 }
    let w24_NovaSystemLifecycleClient = Array.zeroCreate<byte> 24
    let rb_NovaSystemLifecycleClient = Array.zeroCreate<byte> 32
    if bad_NovaSystemLifecycleClient.Validate() || bad_NovaSystemLifecycleClient.Encode(w24_NovaSystemLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_NovaSystemLifecycleClient, _) = sub_NovaSystemLifecycleClient.ActivateNovaManager(bad_NovaSystemLifecycleClient, rb_NovaSystemLifecycleClient)
    if bst_NovaSystemLifecycleClient <> 22u || sub_NovaSystemLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NovaSystemLifecycleClient.Validate()) || cmd_NovaSystemLifecycleClient.Encode(w24_NovaSystemLifecycleClient) <> 24 then failwith "cmd_enc"
    match NovaLifecycleModeCmd.Decode(w24_NovaSystemLifecycleClient) with
    | Some d when d.LifecycleReqCode = cmd_NovaSystemLifecycleClient.LifecycleReqCode -> ()
    | _ -> failwith "cmd_dec"
    if (NovaLifecycleModeCmd.Decode(w24_NovaSystemLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NovaSystemLifecycleClient.[0] <- w24_NovaSystemLifecycleClient.[0] ^^^ 0xffuy
    if (NovaLifecycleModeCmd.Decode(w24_NovaSystemLifecycleClient)).IsSome then failwith "magic24"
    let (ost_NovaSystemLifecycleClient, _) = sub_NovaSystemLifecycleClient.ActivateNovaManager(cmd_NovaSystemLifecycleClient, rb_NovaSystemLifecycleClient)
    if ost_NovaSystemLifecycleClient = 0u || sub_NovaSystemLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_NovaOdometryNavClient = NovaOdometryNavClient(client)
    let cmd_NovaOdometryNavClient = NovaChassisNavCmd.Sample()
    let bad_NovaOdometryNavClient = { cmd_NovaOdometryNavClient with CmdPriorityCode = 32 }
    let w24_NovaOdometryNavClient = Array.zeroCreate<byte> 24
    let rb_NovaOdometryNavClient = Array.zeroCreate<byte> 32
    if bad_NovaOdometryNavClient.Validate() || bad_NovaOdometryNavClient.Encode(w24_NovaOdometryNavClient) >= 0 then failwith "bad_val"
    let (bst_NovaOdometryNavClient, _) = sub_NovaOdometryNavClient.SendCarterTwistCommand(bad_NovaOdometryNavClient, rb_NovaOdometryNavClient)
    if bst_NovaOdometryNavClient <> 22u || sub_NovaOdometryNavClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NovaOdometryNavClient.Validate()) || cmd_NovaOdometryNavClient.Encode(w24_NovaOdometryNavClient) <> 24 then failwith "cmd_enc"
    match NovaChassisNavCmd.Decode(w24_NovaOdometryNavClient) with
    | Some d when d.CmdPriorityCode = cmd_NovaOdometryNavClient.CmdPriorityCode -> ()
    | _ -> failwith "cmd_dec"
    if (NovaChassisNavCmd.Decode(w24_NovaOdometryNavClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NovaOdometryNavClient.[0] <- w24_NovaOdometryNavClient.[0] ^^^ 0xffuy
    if (NovaChassisNavCmd.Decode(w24_NovaOdometryNavClient)).IsSome then failwith "magic24"
    let (ost_NovaOdometryNavClient, _) = sub_NovaOdometryNavClient.SendCarterTwistCommand(cmd_NovaOdometryNavClient, rb_NovaOdometryNavClient)
    if ost_NovaOdometryNavClient = 0u || sub_NovaOdometryNavClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_NovaHawkSensorSyncClient = NovaHawkSensorSyncClient(client)
    let cmd_NovaHawkSensorSyncClient = NovaSensorSyncCmd.Sample()
    let bad_NovaHawkSensorSyncClient = { cmd_NovaHawkSensorSyncClient with SyncEnableBit = 8 }
    let w24_NovaHawkSensorSyncClient = Array.zeroCreate<byte> 24
    let rb_NovaHawkSensorSyncClient = Array.zeroCreate<byte> 32
    if bad_NovaHawkSensorSyncClient.Validate() || bad_NovaHawkSensorSyncClient.Encode(w24_NovaHawkSensorSyncClient) >= 0 then failwith "bad_val"
    let (bst_NovaHawkSensorSyncClient, _) = sub_NovaHawkSensorSyncClient.ConfigureHawkPtpSync(bad_NovaHawkSensorSyncClient, rb_NovaHawkSensorSyncClient)
    if bst_NovaHawkSensorSyncClient <> 22u || sub_NovaHawkSensorSyncClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NovaHawkSensorSyncClient.Validate()) || cmd_NovaHawkSensorSyncClient.Encode(w24_NovaHawkSensorSyncClient) <> 24 then failwith "cmd_enc"
    match NovaSensorSyncCmd.Decode(w24_NovaHawkSensorSyncClient) with
    | Some d when d.SyncEnableBit = cmd_NovaHawkSensorSyncClient.SyncEnableBit -> ()
    | _ -> failwith "cmd_dec"
    if (NovaSensorSyncCmd.Decode(w24_NovaHawkSensorSyncClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NovaHawkSensorSyncClient.[0] <- w24_NovaHawkSensorSyncClient.[0] ^^^ 0xffuy
    if (NovaSensorSyncCmd.Decode(w24_NovaHawkSensorSyncClient)).IsSome then failwith "magic24"
    let (ost_NovaHawkSensorSyncClient, _) = sub_NovaHawkSensorSyncClient.ConfigureHawkPtpSync(cmd_NovaHawkSensorSyncClient, rb_NovaHawkSensorSyncClient)
    if ost_NovaHawkSensorSyncClient = 0u || sub_NovaHawkSensorSyncClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_NovaHealthTelemetryClient = NovaHealthTelemetryClient(client)
    let cmd_NovaHealthTelemetryClient = NovaHealthTelemetry.Sample()
    let bad_NovaHealthTelemetryClient = { cmd_NovaHealthTelemetryClient with PlatformStateCode = 88 }
    let w24_NovaHealthTelemetryClient = Array.zeroCreate<byte> 24
    let rb_NovaHealthTelemetryClient = Array.zeroCreate<byte> 32
    if bad_NovaHealthTelemetryClient.Validate() || bad_NovaHealthTelemetryClient.Encode(w24_NovaHealthTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_NovaHealthTelemetryClient, _) = sub_NovaHealthTelemetryClient.DecodeEncoderTicks(bad_NovaHealthTelemetryClient, rb_NovaHealthTelemetryClient)
    if bst_NovaHealthTelemetryClient <> 22u || sub_NovaHealthTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NovaHealthTelemetryClient.Validate()) || cmd_NovaHealthTelemetryClient.Encode(w24_NovaHealthTelemetryClient) <> 24 then failwith "cmd_enc"
    match NovaHealthTelemetry.Decode(w24_NovaHealthTelemetryClient) with
    | Some d when d.PlatformStateCode = cmd_NovaHealthTelemetryClient.PlatformStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (NovaHealthTelemetry.Decode(w24_NovaHealthTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NovaHealthTelemetryClient.[0] <- w24_NovaHealthTelemetryClient.[0] ^^^ 0xffuy
    if (NovaHealthTelemetry.Decode(w24_NovaHealthTelemetryClient)).IsSome then failwith "magic24"
    let (ost_NovaHealthTelemetryClient, _) = sub_NovaHealthTelemetryClient.DecodeEncoderTicks(cmd_NovaHealthTelemetryClient, rb_NovaHealthTelemetryClient)
    if ost_NovaHealthTelemetryClient = 0u || sub_NovaHealthTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = NovaChassisNavCmd.Sample()
    let b3 = NovaHealthTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (NovaChassisNavCmd.Decode(reasm.[0 .. 23]), NovaHealthTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.CmdPriorityCode = b1.CmdPriorityCode && d3.PlatformStateCode = b3.PlatformStateCode -> ()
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
