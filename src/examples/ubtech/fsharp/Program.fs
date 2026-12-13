// Complete ubtech F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x61uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x62uy; 0x6auy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x61uy; 0x72uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x75uy; 0x70uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x61uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x62uy; 0x6auy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x61uy; 0x72uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x75uy; 0x70uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x61uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x62uy; 0x6auy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x61uy; 0x72uy; 0x6duy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x63uy; 0x75uy; 0x70uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Confidence <> expected.Confidence then failwith "Confidence"
        if actual.PosePosePositionZ <> expected.PosePosePositionZ then failwith "PosePosePositionZ"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0x40uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 126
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
    let gbuf = Array.zeroCreate<byte> 172
    let wbuf = Array.zeroCreate<byte> 176
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 32 || domainControlHz <> 500 || WALKER_GAIT_STAND <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "grab_demo_msgs/GraspCandidate") then failwith "rec"
    if not (hasRoute "/ubtech/read") then failwith "route"
    if not (hasNativeMethod "WalkerSdk::Connect") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "grab_demo_msgs") then failwith "ng"
    let sub_WalkerGaitLifecycleClient = WalkerGaitLifecycleClient(client)
    let cmd_WalkerGaitLifecycleClient = WalkerGaitModeCmd.Sample()
    let bad_WalkerGaitLifecycleClient = { cmd_WalkerGaitLifecycleClient with GaitModeCode = 77 }
    let w24_WalkerGaitLifecycleClient = Array.zeroCreate<byte> 24
    let rb_WalkerGaitLifecycleClient = Array.zeroCreate<byte> 32
    if bad_WalkerGaitLifecycleClient.Validate() || bad_WalkerGaitLifecycleClient.Encode(w24_WalkerGaitLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_WalkerGaitLifecycleClient, _) = sub_WalkerGaitLifecycleClient.SwitchWalkerGaitMode(bad_WalkerGaitLifecycleClient, rb_WalkerGaitLifecycleClient)
    if bst_WalkerGaitLifecycleClient <> 22u || sub_WalkerGaitLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WalkerGaitLifecycleClient.Validate()) || cmd_WalkerGaitLifecycleClient.Encode(w24_WalkerGaitLifecycleClient) <> 24 then failwith "cmd_enc"
    match WalkerGaitModeCmd.Decode(w24_WalkerGaitLifecycleClient) with
    | Some d when d.GaitModeCode = cmd_WalkerGaitLifecycleClient.GaitModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (WalkerGaitModeCmd.Decode(w24_WalkerGaitLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WalkerGaitLifecycleClient.[0] <- w24_WalkerGaitLifecycleClient.[0] ^^^ 0xffuy
    if (WalkerGaitModeCmd.Decode(w24_WalkerGaitLifecycleClient)).IsSome then failwith "magic24"
    let (ost_WalkerGaitLifecycleClient, _) = sub_WalkerGaitLifecycleClient.SwitchWalkerGaitMode(cmd_WalkerGaitLifecycleClient, rb_WalkerGaitLifecycleClient)
    if ost_WalkerGaitLifecycleClient = 0u || sub_WalkerGaitLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WalkerLimbMotionClient = WalkerLimbMotionClient(client)
    let cmd_WalkerLimbMotionClient = WalkerLimbJointCmd.Sample()
    let bad_WalkerLimbMotionClient = { cmd_WalkerLimbMotionClient with LimbGroupCode = 16 }
    let w24_WalkerLimbMotionClient = Array.zeroCreate<byte> 24
    let rb_WalkerLimbMotionClient = Array.zeroCreate<byte> 32
    if bad_WalkerLimbMotionClient.Validate() || bad_WalkerLimbMotionClient.Encode(w24_WalkerLimbMotionClient) >= 0 then failwith "bad_val"
    let (bst_WalkerLimbMotionClient, _) = sub_WalkerLimbMotionClient.PublishLimbJointTarget(bad_WalkerLimbMotionClient, rb_WalkerLimbMotionClient)
    if bst_WalkerLimbMotionClient <> 22u || sub_WalkerLimbMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WalkerLimbMotionClient.Validate()) || cmd_WalkerLimbMotionClient.Encode(w24_WalkerLimbMotionClient) <> 24 then failwith "cmd_enc"
    match WalkerLimbJointCmd.Decode(w24_WalkerLimbMotionClient) with
    | Some d when d.LimbGroupCode = cmd_WalkerLimbMotionClient.LimbGroupCode -> ()
    | _ -> failwith "cmd_dec"
    if (WalkerLimbJointCmd.Decode(w24_WalkerLimbMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WalkerLimbMotionClient.[0] <- w24_WalkerLimbMotionClient.[0] ^^^ 0xffuy
    if (WalkerLimbJointCmd.Decode(w24_WalkerLimbMotionClient)).IsSome then failwith "magic24"
    let (ost_WalkerLimbMotionClient, _) = sub_WalkerLimbMotionClient.PublishLimbJointTarget(cmd_WalkerLimbMotionClient, rb_WalkerLimbMotionClient)
    if ost_WalkerLimbMotionClient = 0u || sub_WalkerLimbMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WalkerHandGraspClient = WalkerHandGraspClient(client)
    let cmd_WalkerHandGraspClient = WalkerHandGraspCmd.Sample()
    let bad_WalkerHandGraspClient = { cmd_WalkerHandGraspClient with HandSideCode = 7 }
    let w24_WalkerHandGraspClient = Array.zeroCreate<byte> 24
    let rb_WalkerHandGraspClient = Array.zeroCreate<byte> 32
    if bad_WalkerHandGraspClient.Validate() || bad_WalkerHandGraspClient.Encode(w24_WalkerHandGraspClient) >= 0 then failwith "bad_val"
    let (bst_WalkerHandGraspClient, _) = sub_WalkerHandGraspClient.ExecuteGraspCandidate(bad_WalkerHandGraspClient, rb_WalkerHandGraspClient)
    if bst_WalkerHandGraspClient <> 22u || sub_WalkerHandGraspClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WalkerHandGraspClient.Validate()) || cmd_WalkerHandGraspClient.Encode(w24_WalkerHandGraspClient) <> 24 then failwith "cmd_enc"
    match WalkerHandGraspCmd.Decode(w24_WalkerHandGraspClient) with
    | Some d when d.HandSideCode = cmd_WalkerHandGraspClient.HandSideCode -> ()
    | _ -> failwith "cmd_dec"
    if (WalkerHandGraspCmd.Decode(w24_WalkerHandGraspClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WalkerHandGraspClient.[0] <- w24_WalkerHandGraspClient.[0] ^^^ 0xffuy
    if (WalkerHandGraspCmd.Decode(w24_WalkerHandGraspClient)).IsSome then failwith "magic24"
    let (ost_WalkerHandGraspClient, _) = sub_WalkerHandGraspClient.ExecuteGraspCandidate(cmd_WalkerHandGraspClient, rb_WalkerHandGraspClient)
    if ost_WalkerHandGraspClient = 0u || sub_WalkerHandGraspClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WalkerHumanoidTelemetryClient = WalkerHumanoidTelemetryClient(client)
    let cmd_WalkerHumanoidTelemetryClient = WalkerHumanoidTelemetry.Sample()
    let bad_WalkerHumanoidTelemetryClient = { cmd_WalkerHumanoidTelemetryClient with GaitModeCode = 99 }
    let w24_WalkerHumanoidTelemetryClient = Array.zeroCreate<byte> 24
    let rb_WalkerHumanoidTelemetryClient = Array.zeroCreate<byte> 32
    if bad_WalkerHumanoidTelemetryClient.Validate() || bad_WalkerHumanoidTelemetryClient.Encode(w24_WalkerHumanoidTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_WalkerHumanoidTelemetryClient, _) = sub_WalkerHumanoidTelemetryClient.DecodeWalkerTelemetry(bad_WalkerHumanoidTelemetryClient, rb_WalkerHumanoidTelemetryClient)
    if bst_WalkerHumanoidTelemetryClient <> 22u || sub_WalkerHumanoidTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WalkerHumanoidTelemetryClient.Validate()) || cmd_WalkerHumanoidTelemetryClient.Encode(w24_WalkerHumanoidTelemetryClient) <> 24 then failwith "cmd_enc"
    match WalkerHumanoidTelemetry.Decode(w24_WalkerHumanoidTelemetryClient) with
    | Some d when d.GaitModeCode = cmd_WalkerHumanoidTelemetryClient.GaitModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (WalkerHumanoidTelemetry.Decode(w24_WalkerHumanoidTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WalkerHumanoidTelemetryClient.[0] <- w24_WalkerHumanoidTelemetryClient.[0] ^^^ 0xffuy
    if (WalkerHumanoidTelemetry.Decode(w24_WalkerHumanoidTelemetryClient)).IsSome then failwith "magic24"
    let (ost_WalkerHumanoidTelemetryClient, _) = sub_WalkerHumanoidTelemetryClient.DecodeWalkerTelemetry(cmd_WalkerHumanoidTelemetryClient, rb_WalkerHumanoidTelemetryClient)
    if ost_WalkerHumanoidTelemetryClient = 0u || sub_WalkerHumanoidTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = WalkerLimbJointCmd.Sample()
    let b3 = WalkerHumanoidTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (WalkerLimbJointCmd.Decode(reasm.[0 .. 23]), WalkerHumanoidTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.LimbGroupCode = b1.LimbGroupCode && d3.GaitModeCode = b3.GaitModeCode -> ()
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
