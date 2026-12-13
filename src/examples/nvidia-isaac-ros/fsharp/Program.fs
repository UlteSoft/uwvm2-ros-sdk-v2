// Complete nvidia-isaac-ros F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x02uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0xe0uy; 0x01uy; 0x00uy; 0x00uy; 0x80uy; 0x02uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0xe0uy; 0x01uy; 0x00uy; 0x00uy; 0x80uy; 0x02uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0xe0uy; 0x01uy; 0x00uy; 0x00uy; 0x80uy; 0x02uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Rank <> expected.Rank then failwith "Rank"
        if actual.Dims <> expected.Dims then failwith "Dims"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x80uy |]
    let reenc = Array.zeroCreate<byte> 20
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
    let gbuf = Array.zeroCreate<byte> 77
    let wbuf = Array.zeroCreate<byte> 84
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 8 || domainControlHz <> 120 || NITROS_GRAPH_UNCONFIGURED <> 1 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "isaac_ros_tensor_list_interfaces/TensorShape") then failwith "rec"
    if not (hasRoute "/nvidia_isaac_ros/read") then failwith "route"
    if not (hasNativeMethod "NitrosNode::onConfigure") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "isaac_ros_nitros") then failwith "ng"
    let sub_NitrosGraphLifecycleClient = NitrosGraphLifecycleClient(client)
    let cmd_NitrosGraphLifecycleClient = NitrosGraphConfigCmd.Sample()
    let bad_NitrosGraphLifecycleClient = { cmd_NitrosGraphLifecycleClient with GraphStateReq = 99 }
    let w24_NitrosGraphLifecycleClient = Array.zeroCreate<byte> 24
    let rb_NitrosGraphLifecycleClient = Array.zeroCreate<byte> 32
    if bad_NitrosGraphLifecycleClient.Validate() || bad_NitrosGraphLifecycleClient.Encode(w24_NitrosGraphLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_NitrosGraphLifecycleClient, _) = sub_NitrosGraphLifecycleClient.ActivateNitrosPipeline(bad_NitrosGraphLifecycleClient, rb_NitrosGraphLifecycleClient)
    if bst_NitrosGraphLifecycleClient <> 22u || sub_NitrosGraphLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NitrosGraphLifecycleClient.Validate()) || cmd_NitrosGraphLifecycleClient.Encode(w24_NitrosGraphLifecycleClient) <> 24 then failwith "cmd_enc"
    match NitrosGraphConfigCmd.Decode(w24_NitrosGraphLifecycleClient) with
    | Some d when d.GraphStateReq = cmd_NitrosGraphLifecycleClient.GraphStateReq -> ()
    | _ -> failwith "cmd_dec"
    if (NitrosGraphConfigCmd.Decode(w24_NitrosGraphLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NitrosGraphLifecycleClient.[0] <- w24_NitrosGraphLifecycleClient.[0] ^^^ 0xffuy
    if (NitrosGraphConfigCmd.Decode(w24_NitrosGraphLifecycleClient)).IsSome then failwith "magic24"
    let (ost_NitrosGraphLifecycleClient, _) = sub_NitrosGraphLifecycleClient.ActivateNitrosPipeline(cmd_NitrosGraphLifecycleClient, rb_NitrosGraphLifecycleClient)
    if ost_NitrosGraphLifecycleClient = 0u || sub_NitrosGraphLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_VisualSlamTrackingClient = VisualSlamTrackingClient(client)
    let cmd_VisualSlamTrackingClient = VisualSlamPoseQueryCmd.Sample()
    let bad_VisualSlamTrackingClient = { cmd_VisualSlamTrackingClient with TrackingOpCode = 44 }
    let w24_VisualSlamTrackingClient = Array.zeroCreate<byte> 24
    let rb_VisualSlamTrackingClient = Array.zeroCreate<byte> 32
    if bad_VisualSlamTrackingClient.Validate() || bad_VisualSlamTrackingClient.Encode(w24_VisualSlamTrackingClient) >= 0 then failwith "bad_val"
    let (bst_VisualSlamTrackingClient, _) = sub_VisualSlamTrackingClient.RunVisualSlamReset(bad_VisualSlamTrackingClient, rb_VisualSlamTrackingClient)
    if bst_VisualSlamTrackingClient <> 22u || sub_VisualSlamTrackingClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_VisualSlamTrackingClient.Validate()) || cmd_VisualSlamTrackingClient.Encode(w24_VisualSlamTrackingClient) <> 24 then failwith "cmd_enc"
    match VisualSlamPoseQueryCmd.Decode(w24_VisualSlamTrackingClient) with
    | Some d when d.TrackingOpCode = cmd_VisualSlamTrackingClient.TrackingOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (VisualSlamPoseQueryCmd.Decode(w24_VisualSlamTrackingClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_VisualSlamTrackingClient.[0] <- w24_VisualSlamTrackingClient.[0] ^^^ 0xffuy
    if (VisualSlamPoseQueryCmd.Decode(w24_VisualSlamTrackingClient)).IsSome then failwith "magic24"
    let (ost_VisualSlamTrackingClient, _) = sub_VisualSlamTrackingClient.RunVisualSlamReset(cmd_VisualSlamTrackingClient, rb_VisualSlamTrackingClient)
    if ost_VisualSlamTrackingClient = 0u || sub_VisualSlamTrackingClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_NvbloxReconstructionClient = NvbloxReconstructionClient(client)
    let cmd_NvbloxReconstructionClient = NvbloxMeshSliceCmd.Sample()
    let bad_NvbloxReconstructionClient = { cmd_NvbloxReconstructionClient with EsdfSliceEnable = 6 }
    let w24_NvbloxReconstructionClient = Array.zeroCreate<byte> 24
    let rb_NvbloxReconstructionClient = Array.zeroCreate<byte> 32
    if bad_NvbloxReconstructionClient.Validate() || bad_NvbloxReconstructionClient.Encode(w24_NvbloxReconstructionClient) >= 0 then failwith "bad_val"
    let (bst_NvbloxReconstructionClient, _) = sub_NvbloxReconstructionClient.UpdateNvbloxEsdfSlice(bad_NvbloxReconstructionClient, rb_NvbloxReconstructionClient)
    if bst_NvbloxReconstructionClient <> 22u || sub_NvbloxReconstructionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NvbloxReconstructionClient.Validate()) || cmd_NvbloxReconstructionClient.Encode(w24_NvbloxReconstructionClient) <> 24 then failwith "cmd_enc"
    match NvbloxMeshSliceCmd.Decode(w24_NvbloxReconstructionClient) with
    | Some d when d.EsdfSliceEnable = cmd_NvbloxReconstructionClient.EsdfSliceEnable -> ()
    | _ -> failwith "cmd_dec"
    if (NvbloxMeshSliceCmd.Decode(w24_NvbloxReconstructionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NvbloxReconstructionClient.[0] <- w24_NvbloxReconstructionClient.[0] ^^^ 0xffuy
    if (NvbloxMeshSliceCmd.Decode(w24_NvbloxReconstructionClient)).IsSome then failwith "magic24"
    let (ost_NvbloxReconstructionClient, _) = sub_NvbloxReconstructionClient.UpdateNvbloxEsdfSlice(cmd_NvbloxReconstructionClient, rb_NvbloxReconstructionClient)
    if ost_NvbloxReconstructionClient = 0u || sub_NvbloxReconstructionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_NitrosPerfTelemetryClient = NitrosPerfTelemetryClient(client)
    let cmd_NitrosPerfTelemetryClient = NitrosPerfTelemetry.Sample()
    let bad_NitrosPerfTelemetryClient = { cmd_NitrosPerfTelemetryClient with VslamStateCode = 77 }
    let w24_NitrosPerfTelemetryClient = Array.zeroCreate<byte> 24
    let rb_NitrosPerfTelemetryClient = Array.zeroCreate<byte> 32
    if bad_NitrosPerfTelemetryClient.Validate() || bad_NitrosPerfTelemetryClient.Encode(w24_NitrosPerfTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_NitrosPerfTelemetryClient, _) = sub_NitrosPerfTelemetryClient.DecodeTensorAndSlamMetrics(bad_NitrosPerfTelemetryClient, rb_NitrosPerfTelemetryClient)
    if bst_NitrosPerfTelemetryClient <> 22u || sub_NitrosPerfTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_NitrosPerfTelemetryClient.Validate()) || cmd_NitrosPerfTelemetryClient.Encode(w24_NitrosPerfTelemetryClient) <> 24 then failwith "cmd_enc"
    match NitrosPerfTelemetry.Decode(w24_NitrosPerfTelemetryClient) with
    | Some d when d.VslamStateCode = cmd_NitrosPerfTelemetryClient.VslamStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (NitrosPerfTelemetry.Decode(w24_NitrosPerfTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_NitrosPerfTelemetryClient.[0] <- w24_NitrosPerfTelemetryClient.[0] ^^^ 0xffuy
    if (NitrosPerfTelemetry.Decode(w24_NitrosPerfTelemetryClient)).IsSome then failwith "magic24"
    let (ost_NitrosPerfTelemetryClient, _) = sub_NitrosPerfTelemetryClient.DecodeTensorAndSlamMetrics(cmd_NitrosPerfTelemetryClient, rb_NitrosPerfTelemetryClient)
    if ost_NitrosPerfTelemetryClient = 0u || sub_NitrosPerfTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = VisualSlamPoseQueryCmd.Sample()
    let b3 = NitrosPerfTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (VisualSlamPoseQueryCmd.Decode(reasm.[0 .. 23]), NitrosPerfTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.TrackingOpCode = b1.TrackingOpCode && d3.VslamStateCode = b3.VslamStateCode -> ()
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
