// Complete ros1 F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.DataSec <> expected.DataSec then failwith "DataSec"
        if actual.DataNsec <> expected.DataNsec then failwith "DataNsec"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 8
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
    let wbuf = Array.zeroCreate<byte> 72
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 8 || domainControlHz <> 200 || ROS1_NODE_STOPPED <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 20 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "std_msgs/Time") then failwith "rec"
    if not (hasRoute "/ros1/read") then failwith "route"
    if not (hasNativeMethod "ros::init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "roscpp") then failwith "ng"
    let sub_Ros1NodeHandleClient = Ros1NodeHandleClient(client)
    let cmd_Ros1NodeHandleClient = Ros1NodeLifecycleCmd.Sample()
    let bad_Ros1NodeHandleClient = { cmd_Ros1NodeHandleClient with SpinModeCode = 18 }
    let w24_Ros1NodeHandleClient = Array.zeroCreate<byte> 24
    let rb_Ros1NodeHandleClient = Array.zeroCreate<byte> 32
    if bad_Ros1NodeHandleClient.Validate() || bad_Ros1NodeHandleClient.Encode(w24_Ros1NodeHandleClient) >= 0 then failwith "bad_val"
    let (bst_Ros1NodeHandleClient, _) = sub_Ros1NodeHandleClient.InitNodeHandleAndRate(bad_Ros1NodeHandleClient, rb_Ros1NodeHandleClient)
    if bst_Ros1NodeHandleClient <> 22u || sub_Ros1NodeHandleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros1NodeHandleClient.Validate()) || cmd_Ros1NodeHandleClient.Encode(w24_Ros1NodeHandleClient) <> 24 then failwith "cmd_enc"
    match Ros1NodeLifecycleCmd.Decode(w24_Ros1NodeHandleClient) with
    | Some d when d.SpinModeCode = cmd_Ros1NodeHandleClient.SpinModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (Ros1NodeLifecycleCmd.Decode(w24_Ros1NodeHandleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros1NodeHandleClient.[0] <- w24_Ros1NodeHandleClient.[0] ^^^ 0xffuy
    if (Ros1NodeLifecycleCmd.Decode(w24_Ros1NodeHandleClient)).IsSome then failwith "magic24"
    let (ost_Ros1NodeHandleClient, _) = sub_Ros1NodeHandleClient.InitNodeHandleAndRate(cmd_Ros1NodeHandleClient, rb_Ros1NodeHandleClient)
    if ost_Ros1NodeHandleClient = 0u || sub_Ros1NodeHandleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros1TopicPublisherClient = Ros1TopicPublisherClient(client)
    let cmd_Ros1TopicPublisherClient = Ros1TopicPublishCmd.Sample()
    let bad_Ros1TopicPublisherClient = { cmd_Ros1TopicPublisherClient with QueueSizeMsgs = 20000 }
    let w24_Ros1TopicPublisherClient = Array.zeroCreate<byte> 24
    let rb_Ros1TopicPublisherClient = Array.zeroCreate<byte> 32
    if bad_Ros1TopicPublisherClient.Validate() || bad_Ros1TopicPublisherClient.Encode(w24_Ros1TopicPublisherClient) >= 0 then failwith "bad_val"
    let (bst_Ros1TopicPublisherClient, _) = sub_Ros1TopicPublisherClient.PublishRos1Message(bad_Ros1TopicPublisherClient, rb_Ros1TopicPublisherClient)
    if bst_Ros1TopicPublisherClient <> 22u || sub_Ros1TopicPublisherClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros1TopicPublisherClient.Validate()) || cmd_Ros1TopicPublisherClient.Encode(w24_Ros1TopicPublisherClient) <> 24 then failwith "cmd_enc"
    match Ros1TopicPublishCmd.Decode(w24_Ros1TopicPublisherClient) with
    | Some d when d.QueueSizeMsgs = cmd_Ros1TopicPublisherClient.QueueSizeMsgs -> ()
    | _ -> failwith "cmd_dec"
    if (Ros1TopicPublishCmd.Decode(w24_Ros1TopicPublisherClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros1TopicPublisherClient.[0] <- w24_Ros1TopicPublisherClient.[0] ^^^ 0xffuy
    if (Ros1TopicPublishCmd.Decode(w24_Ros1TopicPublisherClient)).IsSome then failwith "magic24"
    let (ost_Ros1TopicPublisherClient, _) = sub_Ros1TopicPublisherClient.PublishRos1Message(cmd_Ros1TopicPublisherClient, rb_Ros1TopicPublisherClient)
    if ost_Ros1TopicPublisherClient = 0u || sub_Ros1TopicPublisherClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros1ServiceActionClient = Ros1ServiceActionClient(client)
    let cmd_Ros1ServiceActionClient = Ros1ServiceGoalCmd.Sample()
    let bad_Ros1ServiceActionClient = { cmd_Ros1ServiceActionClient with RpcKindCode = 25 }
    let w24_Ros1ServiceActionClient = Array.zeroCreate<byte> 24
    let rb_Ros1ServiceActionClient = Array.zeroCreate<byte> 32
    if bad_Ros1ServiceActionClient.Validate() || bad_Ros1ServiceActionClient.Encode(w24_Ros1ServiceActionClient) >= 0 then failwith "bad_val"
    let (bst_Ros1ServiceActionClient, _) = sub_Ros1ServiceActionClient.CallServiceOrActionGoal(bad_Ros1ServiceActionClient, rb_Ros1ServiceActionClient)
    if bst_Ros1ServiceActionClient <> 22u || sub_Ros1ServiceActionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros1ServiceActionClient.Validate()) || cmd_Ros1ServiceActionClient.Encode(w24_Ros1ServiceActionClient) <> 24 then failwith "cmd_enc"
    match Ros1ServiceGoalCmd.Decode(w24_Ros1ServiceActionClient) with
    | Some d when d.RpcKindCode = cmd_Ros1ServiceActionClient.RpcKindCode -> ()
    | _ -> failwith "cmd_dec"
    if (Ros1ServiceGoalCmd.Decode(w24_Ros1ServiceActionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros1ServiceActionClient.[0] <- w24_Ros1ServiceActionClient.[0] ^^^ 0xffuy
    if (Ros1ServiceGoalCmd.Decode(w24_Ros1ServiceActionClient)).IsSome then failwith "magic24"
    let (ost_Ros1ServiceActionClient, _) = sub_Ros1ServiceActionClient.CallServiceOrActionGoal(cmd_Ros1ServiceActionClient, rb_Ros1ServiceActionClient)
    if ost_Ros1ServiceActionClient = 0u || sub_Ros1ServiceActionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_Ros1GraphTelemetryClient = Ros1GraphTelemetryClient(client)
    let cmd_Ros1GraphTelemetryClient = Ros1MasterGraphTelemetry.Sample()
    let bad_Ros1GraphTelemetryClient = { cmd_Ros1GraphTelemetryClient with NodeStateCode = 77 }
    let w24_Ros1GraphTelemetryClient = Array.zeroCreate<byte> 24
    let rb_Ros1GraphTelemetryClient = Array.zeroCreate<byte> 32
    if bad_Ros1GraphTelemetryClient.Validate() || bad_Ros1GraphTelemetryClient.Encode(w24_Ros1GraphTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_Ros1GraphTelemetryClient, _) = sub_Ros1GraphTelemetryClient.DecodeRos1TimeAndStats(bad_Ros1GraphTelemetryClient, rb_Ros1GraphTelemetryClient)
    if bst_Ros1GraphTelemetryClient <> 22u || sub_Ros1GraphTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_Ros1GraphTelemetryClient.Validate()) || cmd_Ros1GraphTelemetryClient.Encode(w24_Ros1GraphTelemetryClient) <> 24 then failwith "cmd_enc"
    match Ros1MasterGraphTelemetry.Decode(w24_Ros1GraphTelemetryClient) with
    | Some d when d.NodeStateCode = cmd_Ros1GraphTelemetryClient.NodeStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (Ros1MasterGraphTelemetry.Decode(w24_Ros1GraphTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_Ros1GraphTelemetryClient.[0] <- w24_Ros1GraphTelemetryClient.[0] ^^^ 0xffuy
    if (Ros1MasterGraphTelemetry.Decode(w24_Ros1GraphTelemetryClient)).IsSome then failwith "magic24"
    let (ost_Ros1GraphTelemetryClient, _) = sub_Ros1GraphTelemetryClient.DecodeRos1TimeAndStats(cmd_Ros1GraphTelemetryClient, rb_Ros1GraphTelemetryClient)
    if ost_Ros1GraphTelemetryClient = 0u || sub_Ros1GraphTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = Ros1TopicPublishCmd.Sample()
    let b3 = Ros1MasterGraphTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (Ros1TopicPublishCmd.Decode(reasm.[0 .. 23]), Ros1MasterGraphTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.QueueSizeMsgs = b1.QueueSizeMsgs && d3.NodeStateCode = b3.NodeStateCode -> ()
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
