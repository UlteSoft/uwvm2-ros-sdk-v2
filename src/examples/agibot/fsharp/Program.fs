// Complete agibot F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Position <> expected.Position then failwith "Position"
        if actual.Velocity <> expected.Velocity then failwith "Velocity"
        if actual.Effort <> expected.Effort then failwith "Effort"
        if actual.ErrorCode <> expected.ErrorCode then failwith "ErrorCode"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xfcuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x01uy |]
    let reenc = Array.zeroCreate<byte> 46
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
    if client.Profile() <> 0u then failwith "profile"
    let gbuf = Array.zeroCreate<byte> 89
    let wbuf = Array.zeroCreate<byte> 96
    let (st1, gw) = client.DecodeWire(29535449u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(29535449u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(29535449u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 32 || domainControlHz <> 500 || AIMDK_ACTION_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 133 || officialRecordCount <> 133 || routeCount <> 358 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "aimdk_msgs/msg/AgentProperties") then failwith "rec"
    if not (hasRoute "/agent/process_audio_output") then failwith "route"
    if not (hasNativeMethod "AimdkClient::GetMcAction") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "aimdk_msgs") then failwith "ng"
    let sub_AimdkLifecycleClient = AimdkLifecycleClient(client)
    let cmd_AimdkLifecycleClient = AimdkLifecycleCmd.Sample()
    let bad_AimdkLifecycleClient = { cmd_AimdkLifecycleClient with ActionModeCode = 99 }
    let w24_AimdkLifecycleClient = Array.zeroCreate<byte> 24
    let rb_AimdkLifecycleClient = Array.zeroCreate<byte> 32
    if bad_AimdkLifecycleClient.Validate() || bad_AimdkLifecycleClient.Encode(w24_AimdkLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_AimdkLifecycleClient, _) = sub_AimdkLifecycleClient.TransitionMcAction(bad_AimdkLifecycleClient, rb_AimdkLifecycleClient)
    if bst_AimdkLifecycleClient <> 22u || sub_AimdkLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AimdkLifecycleClient.Validate()) || cmd_AimdkLifecycleClient.Encode(w24_AimdkLifecycleClient) <> 24 then failwith "cmd_enc"
    match AimdkLifecycleCmd.Decode(w24_AimdkLifecycleClient) with
    | Some d when d.ActionModeCode = cmd_AimdkLifecycleClient.ActionModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (AimdkLifecycleCmd.Decode(w24_AimdkLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AimdkLifecycleClient.[0] <- w24_AimdkLifecycleClient.[0] ^^^ 0xffuy
    if (AimdkLifecycleCmd.Decode(w24_AimdkLifecycleClient)).IsSome then failwith "magic24"
    let (ost_AimdkLifecycleClient, _) = sub_AimdkLifecycleClient.TransitionMcAction(cmd_AimdkLifecycleClient, rb_AimdkLifecycleClient)
    if ost_AimdkLifecycleClient = 0u || sub_AimdkLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AimdkWholeBodyMotionClient = AimdkWholeBodyMotionClient(client)
    let cmd_AimdkWholeBodyMotionClient = AimdkWholeBodyJointCmd.Sample()
    let bad_AimdkWholeBodyMotionClient = { cmd_AimdkWholeBodyMotionClient with LimbGroupIdx = 20 }
    let w24_AimdkWholeBodyMotionClient = Array.zeroCreate<byte> 24
    let rb_AimdkWholeBodyMotionClient = Array.zeroCreate<byte> 32
    if bad_AimdkWholeBodyMotionClient.Validate() || bad_AimdkWholeBodyMotionClient.Encode(w24_AimdkWholeBodyMotionClient) >= 0 then failwith "bad_val"
    let (bst_AimdkWholeBodyMotionClient, _) = sub_AimdkWholeBodyMotionClient.PublishWholeBodyJoints(bad_AimdkWholeBodyMotionClient, rb_AimdkWholeBodyMotionClient)
    if bst_AimdkWholeBodyMotionClient <> 22u || sub_AimdkWholeBodyMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AimdkWholeBodyMotionClient.Validate()) || cmd_AimdkWholeBodyMotionClient.Encode(w24_AimdkWholeBodyMotionClient) <> 24 then failwith "cmd_enc"
    match AimdkWholeBodyJointCmd.Decode(w24_AimdkWholeBodyMotionClient) with
    | Some d when d.LimbGroupIdx = cmd_AimdkWholeBodyMotionClient.LimbGroupIdx -> ()
    | _ -> failwith "cmd_dec"
    if (AimdkWholeBodyJointCmd.Decode(w24_AimdkWholeBodyMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AimdkWholeBodyMotionClient.[0] <- w24_AimdkWholeBodyMotionClient.[0] ^^^ 0xffuy
    if (AimdkWholeBodyJointCmd.Decode(w24_AimdkWholeBodyMotionClient)).IsSome then failwith "magic24"
    let (ost_AimdkWholeBodyMotionClient, _) = sub_AimdkWholeBodyMotionClient.PublishWholeBodyJoints(cmd_AimdkWholeBodyMotionClient, rb_AimdkWholeBodyMotionClient)
    if ost_AimdkWholeBodyMotionClient = 0u || sub_AimdkWholeBodyMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AimdkDexHandEffectorClient = AimdkDexHandEffectorClient(client)
    let cmd_AimdkDexHandEffectorClient = AimdkDexHandCmd.Sample()
    let bad_AimdkDexHandEffectorClient = { cmd_AimdkDexHandEffectorClient with HandSideCode = 7 }
    let w24_AimdkDexHandEffectorClient = Array.zeroCreate<byte> 24
    let rb_AimdkDexHandEffectorClient = Array.zeroCreate<byte> 32
    if bad_AimdkDexHandEffectorClient.Validate() || bad_AimdkDexHandEffectorClient.Encode(w24_AimdkDexHandEffectorClient) >= 0 then failwith "bad_val"
    let (bst_AimdkDexHandEffectorClient, _) = sub_AimdkDexHandEffectorClient.SetDexHandGrasp(bad_AimdkDexHandEffectorClient, rb_AimdkDexHandEffectorClient)
    if bst_AimdkDexHandEffectorClient <> 22u || sub_AimdkDexHandEffectorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AimdkDexHandEffectorClient.Validate()) || cmd_AimdkDexHandEffectorClient.Encode(w24_AimdkDexHandEffectorClient) <> 24 then failwith "cmd_enc"
    match AimdkDexHandCmd.Decode(w24_AimdkDexHandEffectorClient) with
    | Some d when d.HandSideCode = cmd_AimdkDexHandEffectorClient.HandSideCode -> ()
    | _ -> failwith "cmd_dec"
    if (AimdkDexHandCmd.Decode(w24_AimdkDexHandEffectorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AimdkDexHandEffectorClient.[0] <- w24_AimdkDexHandEffectorClient.[0] ^^^ 0xffuy
    if (AimdkDexHandCmd.Decode(w24_AimdkDexHandEffectorClient)).IsSome then failwith "magic24"
    let (ost_AimdkDexHandEffectorClient, _) = sub_AimdkDexHandEffectorClient.SetDexHandGrasp(cmd_AimdkDexHandEffectorClient, rb_AimdkDexHandEffectorClient)
    if ost_AimdkDexHandEffectorClient = 0u || sub_AimdkDexHandEffectorClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_AimdkSystemTelemetryClient = AimdkSystemTelemetryClient(client)
    let cmd_AimdkSystemTelemetryClient = AimdkSystemTelemetry.Sample()
    let bad_AimdkSystemTelemetryClient = { cmd_AimdkSystemTelemetryClient with SystemStateCode = 77 }
    let w24_AimdkSystemTelemetryClient = Array.zeroCreate<byte> 24
    let rb_AimdkSystemTelemetryClient = Array.zeroCreate<byte> 32
    if bad_AimdkSystemTelemetryClient.Validate() || bad_AimdkSystemTelemetryClient.Encode(w24_AimdkSystemTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_AimdkSystemTelemetryClient, _) = sub_AimdkSystemTelemetryClient.DecodeSystemTelemetry(bad_AimdkSystemTelemetryClient, rb_AimdkSystemTelemetryClient)
    if bst_AimdkSystemTelemetryClient <> 22u || sub_AimdkSystemTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_AimdkSystemTelemetryClient.Validate()) || cmd_AimdkSystemTelemetryClient.Encode(w24_AimdkSystemTelemetryClient) <> 24 then failwith "cmd_enc"
    match AimdkSystemTelemetry.Decode(w24_AimdkSystemTelemetryClient) with
    | Some d when d.SystemStateCode = cmd_AimdkSystemTelemetryClient.SystemStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (AimdkSystemTelemetry.Decode(w24_AimdkSystemTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_AimdkSystemTelemetryClient.[0] <- w24_AimdkSystemTelemetryClient.[0] ^^^ 0xffuy
    if (AimdkSystemTelemetry.Decode(w24_AimdkSystemTelemetryClient)).IsSome then failwith "magic24"
    let (ost_AimdkSystemTelemetryClient, _) = sub_AimdkSystemTelemetryClient.DecodeSystemTelemetry(cmd_AimdkSystemTelemetryClient, rb_AimdkSystemTelemetryClient)
    if ost_AimdkSystemTelemetryClient = 0u || sub_AimdkSystemTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = AimdkWholeBodyJointCmd.Sample()
    let b3 = AimdkSystemTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (AimdkWholeBodyJointCmd.Decode(reasm.[0 .. 23]), AimdkSystemTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.LimbGroupIdx = b1.LimbGroupIdx && d3.SystemStateCode = b3.SystemStateCode -> ()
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
