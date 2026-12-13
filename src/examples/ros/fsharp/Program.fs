// Complete ros F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.X <> expected.X then failwith "X"
        if actual.Y <> expected.Y then failwith "Y"
        if actual.Z <> expected.Z then failwith "Z"
        if actual.W <> expected.W then failwith "W"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 36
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
    let gbuf = Array.zeroCreate<byte> 96
    let wbuf = Array.zeroCreate<byte> 100
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 8 || domainControlHz <> 200 || ROS_BRIDGE_INACTIVE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 16 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "geometry_msgs/Quaternion") then failwith "rec"
    if not (hasRoute "/ros/read") then failwith "route"
    if not (hasNativeMethod "BridgeFactory::create_bridge") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "geometry_msgs") then failwith "ng"
    let sub_RosBridgeLifecycleClient = RosBridgeLifecycleClient(client)
    let cmd_RosBridgeLifecycleClient = RosBridgeRouteModeCmd.Sample()
    let bad_RosBridgeLifecycleClient = { cmd_RosBridgeLifecycleClient with BridgeDirCode = 25 }
    let w24_RosBridgeLifecycleClient = Array.zeroCreate<byte> 24
    let rb_RosBridgeLifecycleClient = Array.zeroCreate<byte> 32
    if bad_RosBridgeLifecycleClient.Validate() || bad_RosBridgeLifecycleClient.Encode(w24_RosBridgeLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_RosBridgeLifecycleClient, _) = sub_RosBridgeLifecycleClient.ConfigureBridgeDirection(bad_RosBridgeLifecycleClient, rb_RosBridgeLifecycleClient)
    if bst_RosBridgeLifecycleClient <> 22u || sub_RosBridgeLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RosBridgeLifecycleClient.Validate()) || cmd_RosBridgeLifecycleClient.Encode(w24_RosBridgeLifecycleClient) <> 24 then failwith "cmd_enc"
    match RosBridgeRouteModeCmd.Decode(w24_RosBridgeLifecycleClient) with
    | Some d when d.BridgeDirCode = cmd_RosBridgeLifecycleClient.BridgeDirCode -> ()
    | _ -> failwith "cmd_dec"
    if (RosBridgeRouteModeCmd.Decode(w24_RosBridgeLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RosBridgeLifecycleClient.[0] <- w24_RosBridgeLifecycleClient.[0] ^^^ 0xffuy
    if (RosBridgeRouteModeCmd.Decode(w24_RosBridgeLifecycleClient)).IsSome then failwith "magic24"
    let (ost_RosBridgeLifecycleClient, _) = sub_RosBridgeLifecycleClient.ConfigureBridgeDirection(cmd_RosBridgeLifecycleClient, rb_RosBridgeLifecycleClient)
    if ost_RosBridgeLifecycleClient = 0u || sub_RosBridgeLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RosTf2TransformClient = RosTf2TransformClient(client)
    let cmd_RosTf2TransformClient = RosTf2TransformFrameCmd.Sample()
    let bad_RosTf2TransformClient = { cmd_RosTf2TransformClient with TfStaticBit = 9 }
    let w24_RosTf2TransformClient = Array.zeroCreate<byte> 24
    let rb_RosTf2TransformClient = Array.zeroCreate<byte> 32
    if bad_RosTf2TransformClient.Validate() || bad_RosTf2TransformClient.Encode(w24_RosTf2TransformClient) >= 0 then failwith "bad_val"
    let (bst_RosTf2TransformClient, _) = sub_RosTf2TransformClient.BroadcastTransformQuaternion(bad_RosTf2TransformClient, rb_RosTf2TransformClient)
    if bst_RosTf2TransformClient <> 22u || sub_RosTf2TransformClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RosTf2TransformClient.Validate()) || cmd_RosTf2TransformClient.Encode(w24_RosTf2TransformClient) <> 24 then failwith "cmd_enc"
    match RosTf2TransformFrameCmd.Decode(w24_RosTf2TransformClient) with
    | Some d when d.TfStaticBit = cmd_RosTf2TransformClient.TfStaticBit -> ()
    | _ -> failwith "cmd_dec"
    if (RosTf2TransformFrameCmd.Decode(w24_RosTf2TransformClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RosTf2TransformClient.[0] <- w24_RosTf2TransformClient.[0] ^^^ 0xffuy
    if (RosTf2TransformFrameCmd.Decode(w24_RosTf2TransformClient)).IsSome then failwith "magic24"
    let (ost_RosTf2TransformClient, _) = sub_RosTf2TransformClient.BroadcastTransformQuaternion(cmd_RosTf2TransformClient, rb_RosTf2TransformClient)
    if ost_RosTf2TransformClient = 0u || sub_RosTf2TransformClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RosRelayChannelClient = RosRelayChannelClient(client)
    let cmd_RosRelayChannelClient = RosRelayTopicCmd.Sample()
    let bad_RosRelayChannelClient = { cmd_RosRelayChannelClient with TopicHashMod = -5 }
    let w24_RosRelayChannelClient = Array.zeroCreate<byte> 24
    let rb_RosRelayChannelClient = Array.zeroCreate<byte> 32
    if bad_RosRelayChannelClient.Validate() || bad_RosRelayChannelClient.Encode(w24_RosRelayChannelClient) >= 0 then failwith "bad_val"
    let (bst_RosRelayChannelClient, _) = sub_RosRelayChannelClient.TranscodeAndRelayTopic(bad_RosRelayChannelClient, rb_RosRelayChannelClient)
    if bst_RosRelayChannelClient <> 22u || sub_RosRelayChannelClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RosRelayChannelClient.Validate()) || cmd_RosRelayChannelClient.Encode(w24_RosRelayChannelClient) <> 24 then failwith "cmd_enc"
    match RosRelayTopicCmd.Decode(w24_RosRelayChannelClient) with
    | Some d when d.TopicHashMod = cmd_RosRelayChannelClient.TopicHashMod -> ()
    | _ -> failwith "cmd_dec"
    if (RosRelayTopicCmd.Decode(w24_RosRelayChannelClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RosRelayChannelClient.[0] <- w24_RosRelayChannelClient.[0] ^^^ 0xffuy
    if (RosRelayTopicCmd.Decode(w24_RosRelayChannelClient)).IsSome then failwith "magic24"
    let (ost_RosRelayChannelClient, _) = sub_RosRelayChannelClient.TranscodeAndRelayTopic(cmd_RosRelayChannelClient, rb_RosRelayChannelClient)
    if ost_RosRelayChannelClient = 0u || sub_RosRelayChannelClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_RosBridgeTelemetryClient = RosBridgeTelemetryClient(client)
    let cmd_RosBridgeTelemetryClient = RosBridgeTelemetry.Sample()
    let bad_RosBridgeTelemetryClient = { cmd_RosBridgeTelemetryClient with BridgeDirCode = 44 }
    let w24_RosBridgeTelemetryClient = Array.zeroCreate<byte> 24
    let rb_RosBridgeTelemetryClient = Array.zeroCreate<byte> 32
    if bad_RosBridgeTelemetryClient.Validate() || bad_RosBridgeTelemetryClient.Encode(w24_RosBridgeTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_RosBridgeTelemetryClient, _) = sub_RosBridgeTelemetryClient.DecodeBridgeHealth(bad_RosBridgeTelemetryClient, rb_RosBridgeTelemetryClient)
    if bst_RosBridgeTelemetryClient <> 22u || sub_RosBridgeTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_RosBridgeTelemetryClient.Validate()) || cmd_RosBridgeTelemetryClient.Encode(w24_RosBridgeTelemetryClient) <> 24 then failwith "cmd_enc"
    match RosBridgeTelemetry.Decode(w24_RosBridgeTelemetryClient) with
    | Some d when d.BridgeDirCode = cmd_RosBridgeTelemetryClient.BridgeDirCode -> ()
    | _ -> failwith "cmd_dec"
    if (RosBridgeTelemetry.Decode(w24_RosBridgeTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_RosBridgeTelemetryClient.[0] <- w24_RosBridgeTelemetryClient.[0] ^^^ 0xffuy
    if (RosBridgeTelemetry.Decode(w24_RosBridgeTelemetryClient)).IsSome then failwith "magic24"
    let (ost_RosBridgeTelemetryClient, _) = sub_RosBridgeTelemetryClient.DecodeBridgeHealth(cmd_RosBridgeTelemetryClient, rb_RosBridgeTelemetryClient)
    if ost_RosBridgeTelemetryClient = 0u || sub_RosBridgeTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = RosTf2TransformFrameCmd.Sample()
    let b3 = RosBridgeTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (RosTf2TransformFrameCmd.Decode(reasm.[0 .. 23]), RosBridgeTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.TfStaticBit = b1.TfStaticBit && d3.BridgeDirCode = b3.BridgeDirCode -> ()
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
