// Complete ros2 F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Sec <> expected.Sec then failwith "Sec"
        if actual.Nanosec <> expected.Nanosec then failwith "Nanosec"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xffuy; 0xffuy; 0xffuy; 0xfeuy; 0x11uy; 0xe1uy; 0xa3uy; 0x00uy |]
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
    let gbuf = Array.zeroCreate<byte> 72
    let wbuf = Array.zeroCreate<byte> 76
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 8 || domainControlHz <> 500 || ROS2_LC_UNCONFIGURED <> 1 then failwith "dom_meta"
    if wireTypeCount <> 6 || officialRecordCount <> 21 || routeCount <> 17 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "builtin_interfaces/Duration") then failwith "rec"
    if not (hasRoute "/ros2/read") then failwith "route"
    if not (hasNativeMethod "rclcpp::Node::create_publisher") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "rclcpp") then failwith "ng"
    let sub_Ros2LifecycleNodeClient = Ros2LifecycleNodeClient(client)
    let cmd_Ros2LifecycleNodeClient = Ros2LifecycleTransitionCmd.Sample()
    let bad_Ros2LifecycleNodeClient = { cmd_Ros2LifecycleNodeClient with TransitionId = 99 }
    let w24_Ros2LifecycleNodeClient = Array.zeroCreate<byte> 24
    let rb_Ros2LifecycleNodeClient = Array.zeroCreate<byte> 32
    if bad_Ros2LifecycleNodeClient.Validate() || bad_Ros2LifecycleNodeClient.Encode(w24_Ros2LifecycleNodeClient) >= 0 then failwith "bad_val"
    let (bst_Ros2LifecycleNodeClient, _) = sub_Ros2LifecycleNodeClient.TriggerLifecycleTransition(bad_Ros2LifecycleNodeClient, rb_Ros2LifecycleNodeClient)
    if bst_Ros2LifecycleNodeClient <> 22u || sub_Ros2LifecycleNodeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros2LifecycleNodeClient.Validate()) || cmd_Ros2LifecycleNodeClient.Encode(w24_Ros2LifecycleNodeClient) <> 24 then failwith "cmd_enc"
    match Ros2LifecycleTransitionCmd.Decode(w24_Ros2LifecycleNodeClient) with
    | Some d when d.TransitionId = cmd_Ros2LifecycleNodeClient.TransitionId -> ()
    | _ -> failwith "cmd_dec"
    if (Ros2LifecycleTransitionCmd.Decode(w24_Ros2LifecycleNodeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros2LifecycleNodeClient.[0] <- w24_Ros2LifecycleNodeClient.[0] ^^^ 0xffuy
    if (Ros2LifecycleTransitionCmd.Decode(w24_Ros2LifecycleNodeClient)).IsSome then failwith "magic24"
    let (ost_Ros2LifecycleNodeClient, _) = sub_Ros2LifecycleNodeClient.TriggerLifecycleTransition(cmd_Ros2LifecycleNodeClient, rb_Ros2LifecycleNodeClient)
    if ost_Ros2LifecycleNodeClient = 0u || sub_Ros2LifecycleNodeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros2QosPublisherClient = Ros2QosPublisherClient(client)
    let cmd_Ros2QosPublisherClient = Ros2QosPublishCmd.Sample()
    let bad_Ros2QosPublisherClient = { cmd_Ros2QosPublisherClient with ReliabilityCode = 19 }
    let w24_Ros2QosPublisherClient = Array.zeroCreate<byte> 24
    let rb_Ros2QosPublisherClient = Array.zeroCreate<byte> 32
    if bad_Ros2QosPublisherClient.Validate() || bad_Ros2QosPublisherClient.Encode(w24_Ros2QosPublisherClient) >= 0 then failwith "bad_val"
    let (bst_Ros2QosPublisherClient, _) = sub_Ros2QosPublisherClient.PublishWithQosProfile(bad_Ros2QosPublisherClient, rb_Ros2QosPublisherClient)
    if bst_Ros2QosPublisherClient <> 22u || sub_Ros2QosPublisherClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros2QosPublisherClient.Validate()) || cmd_Ros2QosPublisherClient.Encode(w24_Ros2QosPublisherClient) <> 24 then failwith "cmd_enc"
    match Ros2QosPublishCmd.Decode(w24_Ros2QosPublisherClient) with
    | Some d when d.ReliabilityCode = cmd_Ros2QosPublisherClient.ReliabilityCode -> ()
    | _ -> failwith "cmd_dec"
    if (Ros2QosPublishCmd.Decode(w24_Ros2QosPublisherClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros2QosPublisherClient.[0] <- w24_Ros2QosPublisherClient.[0] ^^^ 0xffuy
    if (Ros2QosPublishCmd.Decode(w24_Ros2QosPublisherClient)).IsSome then failwith "magic24"
    let (ost_Ros2QosPublisherClient, _) = sub_Ros2QosPublisherClient.PublishWithQosProfile(cmd_Ros2QosPublisherClient, rb_Ros2QosPublisherClient)
    if ost_Ros2QosPublisherClient = 0u || sub_Ros2QosPublisherClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros2ActionServiceClient = Ros2ActionServiceClient(client)
    let cmd_Ros2ActionServiceClient = Ros2ActionGoalCmd.Sample()
    let bad_Ros2ActionServiceClient = { cmd_Ros2ActionServiceClient with GoalOpCode = 28 }
    let w24_Ros2ActionServiceClient = Array.zeroCreate<byte> 24
    let rb_Ros2ActionServiceClient = Array.zeroCreate<byte> 32
    if bad_Ros2ActionServiceClient.Validate() || bad_Ros2ActionServiceClient.Encode(w24_Ros2ActionServiceClient) >= 0 then failwith "bad_val"
    let (bst_Ros2ActionServiceClient, _) = sub_Ros2ActionServiceClient.SendGoalOrCancelAction(bad_Ros2ActionServiceClient, rb_Ros2ActionServiceClient)
    if bst_Ros2ActionServiceClient <> 22u || sub_Ros2ActionServiceClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros2ActionServiceClient.Validate()) || cmd_Ros2ActionServiceClient.Encode(w24_Ros2ActionServiceClient) <> 24 then failwith "cmd_enc"
    match Ros2ActionGoalCmd.Decode(w24_Ros2ActionServiceClient) with
    | Some d when d.GoalOpCode = cmd_Ros2ActionServiceClient.GoalOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (Ros2ActionGoalCmd.Decode(w24_Ros2ActionServiceClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros2ActionServiceClient.[0] <- w24_Ros2ActionServiceClient.[0] ^^^ 0xffuy
    if (Ros2ActionGoalCmd.Decode(w24_Ros2ActionServiceClient)).IsSome then failwith "magic24"
    let (ost_Ros2ActionServiceClient, _) = sub_Ros2ActionServiceClient.SendGoalOrCancelAction(cmd_Ros2ActionServiceClient, rb_Ros2ActionServiceClient)
    if ost_Ros2ActionServiceClient = 0u || sub_Ros2ActionServiceClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros2ExecutorTelemetryClient = Ros2ExecutorTelemetryClient(client)
    let cmd_Ros2ExecutorTelemetryClient = Ros2ExecutorTelemetry.Sample()
    let bad_Ros2ExecutorTelemetryClient = { cmd_Ros2ExecutorTelemetryClient with LifecycleStateId = 77 }
    let w24_Ros2ExecutorTelemetryClient = Array.zeroCreate<byte> 24
    let rb_Ros2ExecutorTelemetryClient = Array.zeroCreate<byte> 32
    if bad_Ros2ExecutorTelemetryClient.Validate() || bad_Ros2ExecutorTelemetryClient.Encode(w24_Ros2ExecutorTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_Ros2ExecutorTelemetryClient, _) = sub_Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics(bad_Ros2ExecutorTelemetryClient, rb_Ros2ExecutorTelemetryClient)
    if bst_Ros2ExecutorTelemetryClient <> 22u || sub_Ros2ExecutorTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros2ExecutorTelemetryClient.Validate()) || cmd_Ros2ExecutorTelemetryClient.Encode(w24_Ros2ExecutorTelemetryClient) <> 24 then failwith "cmd_enc"
    match Ros2ExecutorTelemetry.Decode(w24_Ros2ExecutorTelemetryClient) with
    | Some d when d.LifecycleStateId = cmd_Ros2ExecutorTelemetryClient.LifecycleStateId -> ()
    | _ -> failwith "cmd_dec"
    if (Ros2ExecutorTelemetry.Decode(w24_Ros2ExecutorTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros2ExecutorTelemetryClient.[0] <- w24_Ros2ExecutorTelemetryClient.[0] ^^^ 0xffuy
    if (Ros2ExecutorTelemetry.Decode(w24_Ros2ExecutorTelemetryClient)).IsSome then failwith "magic24"
    let (ost_Ros2ExecutorTelemetryClient, _) = sub_Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics(cmd_Ros2ExecutorTelemetryClient, rb_Ros2ExecutorTelemetryClient)
    if ost_Ros2ExecutorTelemetryClient = 0u || sub_Ros2ExecutorTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = Ros2QosPublishCmd.Sample()
    let b3 = Ros2ExecutorTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (Ros2QosPublishCmd.Decode(reasm.[0 .. 23]), Ros2ExecutorTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ReliabilityCode = b1.ReliabilityCode && d3.LifecycleStateId = b3.LifecycleStateId -> ()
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
