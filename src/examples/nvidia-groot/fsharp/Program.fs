// Complete nvidia-groot F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Eef9d <> expected.Eef9d then failwith "Eef9d"
        if actual.GripperPosition <> expected.GripperPosition then failwith "GripperPosition"
        if actual.JointPosition <> expected.JointPosition then failwith "JointPosition"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 68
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
    let gbuf = Array.zeroCreate<byte> 132
    let wbuf = Array.zeroCreate<byte> 132
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 16 || domainControlHz <> 100 || GROOT_POLICY_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "DROID observation.state") then failwith "rec"
    if not (hasRoute "/nvidia_groot/read") then failwith "route"
    if not (hasNativeMethod "Gr00tPolicy::load_from_pretrained") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "gr00t.model.policy") then failwith "ng"
    let sub_GrootPolicyLifecycleClient = GrootPolicyLifecycleClient(client)
    let cmd_GrootPolicyLifecycleClient = GrootPolicyConfigCmd.Sample()
    let bad_GrootPolicyLifecycleClient = { cmd_GrootPolicyLifecycleClient with PolicyModeCode = 77 }
    let w24_GrootPolicyLifecycleClient = Array.zeroCreate<byte> 24
    let rb_GrootPolicyLifecycleClient = Array.zeroCreate<byte> 32
    if bad_GrootPolicyLifecycleClient.Validate() || bad_GrootPolicyLifecycleClient.Encode(w24_GrootPolicyLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_GrootPolicyLifecycleClient, _) = sub_GrootPolicyLifecycleClient.LoadAndWarmupPolicy(bad_GrootPolicyLifecycleClient, rb_GrootPolicyLifecycleClient)
    if bst_GrootPolicyLifecycleClient <> 22u || sub_GrootPolicyLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_GrootPolicyLifecycleClient.Validate()) || cmd_GrootPolicyLifecycleClient.Encode(w24_GrootPolicyLifecycleClient) <> 24 then failwith "cmd_enc"
    match GrootPolicyConfigCmd.Decode(w24_GrootPolicyLifecycleClient) with
    | Some d when d.PolicyModeCode = cmd_GrootPolicyLifecycleClient.PolicyModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (GrootPolicyConfigCmd.Decode(w24_GrootPolicyLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_GrootPolicyLifecycleClient.[0] <- w24_GrootPolicyLifecycleClient.[0] ^^^ 0xffuy
    if (GrootPolicyConfigCmd.Decode(w24_GrootPolicyLifecycleClient)).IsSome then failwith "magic24"
    let (ost_GrootPolicyLifecycleClient, _) = sub_GrootPolicyLifecycleClient.LoadAndWarmupPolicy(cmd_GrootPolicyLifecycleClient, rb_GrootPolicyLifecycleClient)
    if ost_GrootPolicyLifecycleClient = 0u || sub_GrootPolicyLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_GrootActionChunkClient = GrootActionChunkClient(client)
    let cmd_GrootActionChunkClient = GrootActionChunkCmd.Sample()
    let bad_GrootActionChunkClient = { cmd_GrootActionChunkClient with HorizonStepIdx = 64 }
    let w24_GrootActionChunkClient = Array.zeroCreate<byte> 24
    let rb_GrootActionChunkClient = Array.zeroCreate<byte> 32
    if bad_GrootActionChunkClient.Validate() || bad_GrootActionChunkClient.Encode(w24_GrootActionChunkClient) >= 0 then failwith "bad_val"
    let (bst_GrootActionChunkClient, _) = sub_GrootActionChunkClient.ValidateAndDispatchActionChunk(bad_GrootActionChunkClient, rb_GrootActionChunkClient)
    if bst_GrootActionChunkClient <> 22u || sub_GrootActionChunkClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_GrootActionChunkClient.Validate()) || cmd_GrootActionChunkClient.Encode(w24_GrootActionChunkClient) <> 24 then failwith "cmd_enc"
    match GrootActionChunkCmd.Decode(w24_GrootActionChunkClient) with
    | Some d when d.HorizonStepIdx = cmd_GrootActionChunkClient.HorizonStepIdx -> ()
    | _ -> failwith "cmd_dec"
    if (GrootActionChunkCmd.Decode(w24_GrootActionChunkClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_GrootActionChunkClient.[0] <- w24_GrootActionChunkClient.[0] ^^^ 0xffuy
    if (GrootActionChunkCmd.Decode(w24_GrootActionChunkClient)).IsSome then failwith "magic24"
    let (ost_GrootActionChunkClient, _) = sub_GrootActionChunkClient.ValidateAndDispatchActionChunk(cmd_GrootActionChunkClient, rb_GrootActionChunkClient)
    if ost_GrootActionChunkClient = 0u || sub_GrootActionChunkClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_GrootObservationTokenClient = GrootObservationTokenClient(client)
    let cmd_GrootObservationTokenClient = GrootObservationTokenCmd.Sample()
    let bad_GrootObservationTokenClient = { cmd_GrootObservationTokenClient with CameraRigMask = 128 }
    let w24_GrootObservationTokenClient = Array.zeroCreate<byte> 24
    let rb_GrootObservationTokenClient = Array.zeroCreate<byte> 32
    if bad_GrootObservationTokenClient.Validate() || bad_GrootObservationTokenClient.Encode(w24_GrootObservationTokenClient) >= 0 then failwith "bad_val"
    let (bst_GrootObservationTokenClient, _) = sub_GrootObservationTokenClient.EncodeMultiModalObservation(bad_GrootObservationTokenClient, rb_GrootObservationTokenClient)
    if bst_GrootObservationTokenClient <> 22u || sub_GrootObservationTokenClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_GrootObservationTokenClient.Validate()) || cmd_GrootObservationTokenClient.Encode(w24_GrootObservationTokenClient) <> 24 then failwith "cmd_enc"
    match GrootObservationTokenCmd.Decode(w24_GrootObservationTokenClient) with
    | Some d when d.CameraRigMask = cmd_GrootObservationTokenClient.CameraRigMask -> ()
    | _ -> failwith "cmd_dec"
    if (GrootObservationTokenCmd.Decode(w24_GrootObservationTokenClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_GrootObservationTokenClient.[0] <- w24_GrootObservationTokenClient.[0] ^^^ 0xffuy
    if (GrootObservationTokenCmd.Decode(w24_GrootObservationTokenClient)).IsSome then failwith "magic24"
    let (ost_GrootObservationTokenClient, _) = sub_GrootObservationTokenClient.EncodeMultiModalObservation(cmd_GrootObservationTokenClient, rb_GrootObservationTokenClient)
    if ost_GrootObservationTokenClient = 0u || sub_GrootObservationTokenClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_GrootInferenceTelemetryClient = GrootInferenceTelemetryClient(client)
    let cmd_GrootInferenceTelemetryClient = GrootInferenceTelemetry.Sample()
    let bad_GrootInferenceTelemetryClient = { cmd_GrootInferenceTelemetryClient with PolicyStateCode = 66 }
    let w24_GrootInferenceTelemetryClient = Array.zeroCreate<byte> 24
    let rb_GrootInferenceTelemetryClient = Array.zeroCreate<byte> 32
    if bad_GrootInferenceTelemetryClient.Validate() || bad_GrootInferenceTelemetryClient.Encode(w24_GrootInferenceTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_GrootInferenceTelemetryClient, _) = sub_GrootInferenceTelemetryClient.MonitorPolicyLatency(bad_GrootInferenceTelemetryClient, rb_GrootInferenceTelemetryClient)
    if bst_GrootInferenceTelemetryClient <> 22u || sub_GrootInferenceTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_GrootInferenceTelemetryClient.Validate()) || cmd_GrootInferenceTelemetryClient.Encode(w24_GrootInferenceTelemetryClient) <> 24 then failwith "cmd_enc"
    match GrootInferenceTelemetry.Decode(w24_GrootInferenceTelemetryClient) with
    | Some d when d.PolicyStateCode = cmd_GrootInferenceTelemetryClient.PolicyStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (GrootInferenceTelemetry.Decode(w24_GrootInferenceTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_GrootInferenceTelemetryClient.[0] <- w24_GrootInferenceTelemetryClient.[0] ^^^ 0xffuy
    if (GrootInferenceTelemetry.Decode(w24_GrootInferenceTelemetryClient)).IsSome then failwith "magic24"
    let (ost_GrootInferenceTelemetryClient, _) = sub_GrootInferenceTelemetryClient.MonitorPolicyLatency(cmd_GrootInferenceTelemetryClient, rb_GrootInferenceTelemetryClient)
    if ost_GrootInferenceTelemetryClient = 0u || sub_GrootInferenceTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = GrootActionChunkCmd.Sample()
    let b3 = GrootInferenceTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (GrootActionChunkCmd.Decode(reasm.[0 .. 23]), GrootInferenceTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.HorizonStepIdx = b1.HorizonStepIdx && d3.PolicyStateCode = b3.PolicyStateCode -> ()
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
