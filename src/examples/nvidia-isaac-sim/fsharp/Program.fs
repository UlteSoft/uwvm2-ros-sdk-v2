// Complete nvidia-isaac-sim F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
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
        if actual.ClockSec <> expected.ClockSec then failwith "ClockSec"
        if actual.ClockNanosec <> expected.ClockNanosec then failwith "ClockNanosec"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x03uy; 0xb9uy; 0xacuy; 0xa0uy |]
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
    if domainDof <> 8 || domainControlHz <> 240 || ISAAC_SIM_TIMELINE_STOP <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 19 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "rosgraph_msgs/Clock") then failwith "rec"
    if not (hasRoute "/nvidia_isaac_sim/read") then failwith "route"
    if not (hasNativeMethod "SimulationContext::play") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "simulation_interfaces") then failwith "ng"
    let sub_IsaacSimTimelineClient = IsaacSimTimelineClient(client)
    let cmd_IsaacSimTimelineClient = IsaacSimStepModeCmd.Sample()
    let bad_IsaacSimTimelineClient = { cmd_IsaacSimTimelineClient with TimelineStateCode = 44 }
    let w24_IsaacSimTimelineClient = Array.zeroCreate<byte> 24
    let rb_IsaacSimTimelineClient = Array.zeroCreate<byte> 32
    if bad_IsaacSimTimelineClient.Validate() || bad_IsaacSimTimelineClient.Encode(w24_IsaacSimTimelineClient) >= 0 then failwith "bad_val"
    let (bst_IsaacSimTimelineClient, _) = sub_IsaacSimTimelineClient.SetSimulationTimeline(bad_IsaacSimTimelineClient, rb_IsaacSimTimelineClient)
    if bst_IsaacSimTimelineClient <> 22u || sub_IsaacSimTimelineClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_IsaacSimTimelineClient.Validate()) || cmd_IsaacSimTimelineClient.Encode(w24_IsaacSimTimelineClient) <> 24 then failwith "cmd_enc"
    match IsaacSimStepModeCmd.Decode(w24_IsaacSimTimelineClient) with
    | Some d when d.TimelineStateCode = cmd_IsaacSimTimelineClient.TimelineStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (IsaacSimStepModeCmd.Decode(w24_IsaacSimTimelineClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_IsaacSimTimelineClient.[0] <- w24_IsaacSimTimelineClient.[0] ^^^ 0xffuy
    if (IsaacSimStepModeCmd.Decode(w24_IsaacSimTimelineClient)).IsSome then failwith "magic24"
    let (ost_IsaacSimTimelineClient, _) = sub_IsaacSimTimelineClient.SetSimulationTimeline(cmd_IsaacSimTimelineClient, rb_IsaacSimTimelineClient)
    if ost_IsaacSimTimelineClient = 0u || sub_IsaacSimTimelineClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_IsaacSimArticulationClient = IsaacSimArticulationClient(client)
    let cmd_IsaacSimArticulationClient = IsaacSimArticulationCmd.Sample()
    let bad_IsaacSimArticulationClient = { cmd_IsaacSimArticulationClient with DriveModeCode = 22 }
    let w24_IsaacSimArticulationClient = Array.zeroCreate<byte> 24
    let rb_IsaacSimArticulationClient = Array.zeroCreate<byte> 32
    if bad_IsaacSimArticulationClient.Validate() || bad_IsaacSimArticulationClient.Encode(w24_IsaacSimArticulationClient) >= 0 then failwith "bad_val"
    let (bst_IsaacSimArticulationClient, _) = sub_IsaacSimArticulationClient.CommandArticulationJoints(bad_IsaacSimArticulationClient, rb_IsaacSimArticulationClient)
    if bst_IsaacSimArticulationClient <> 22u || sub_IsaacSimArticulationClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_IsaacSimArticulationClient.Validate()) || cmd_IsaacSimArticulationClient.Encode(w24_IsaacSimArticulationClient) <> 24 then failwith "cmd_enc"
    match IsaacSimArticulationCmd.Decode(w24_IsaacSimArticulationClient) with
    | Some d when d.DriveModeCode = cmd_IsaacSimArticulationClient.DriveModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (IsaacSimArticulationCmd.Decode(w24_IsaacSimArticulationClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_IsaacSimArticulationClient.[0] <- w24_IsaacSimArticulationClient.[0] ^^^ 0xffuy
    if (IsaacSimArticulationCmd.Decode(w24_IsaacSimArticulationClient)).IsSome then failwith "magic24"
    let (ost_IsaacSimArticulationClient, _) = sub_IsaacSimArticulationClient.CommandArticulationJoints(cmd_IsaacSimArticulationClient, rb_IsaacSimArticulationClient)
    if ost_IsaacSimArticulationClient = 0u || sub_IsaacSimArticulationClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_IsaacSimSensorCaptureClient = IsaacSimSensorCaptureClient(client)
    let cmd_IsaacSimSensorCaptureClient = IsaacSimSensorRigCmd.Sample()
    let bad_IsaacSimSensorCaptureClient = { cmd_IsaacSimSensorCaptureClient with RtxLidarEnable = 7 }
    let w24_IsaacSimSensorCaptureClient = Array.zeroCreate<byte> 24
    let rb_IsaacSimSensorCaptureClient = Array.zeroCreate<byte> 32
    if bad_IsaacSimSensorCaptureClient.Validate() || bad_IsaacSimSensorCaptureClient.Encode(w24_IsaacSimSensorCaptureClient) >= 0 then failwith "bad_val"
    let (bst_IsaacSimSensorCaptureClient, _) = sub_IsaacSimSensorCaptureClient.ConfigureRtxSensorRig(bad_IsaacSimSensorCaptureClient, rb_IsaacSimSensorCaptureClient)
    if bst_IsaacSimSensorCaptureClient <> 22u || sub_IsaacSimSensorCaptureClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_IsaacSimSensorCaptureClient.Validate()) || cmd_IsaacSimSensorCaptureClient.Encode(w24_IsaacSimSensorCaptureClient) <> 24 then failwith "cmd_enc"
    match IsaacSimSensorRigCmd.Decode(w24_IsaacSimSensorCaptureClient) with
    | Some d when d.RtxLidarEnable = cmd_IsaacSimSensorCaptureClient.RtxLidarEnable -> ()
    | _ -> failwith "cmd_dec"
    if (IsaacSimSensorRigCmd.Decode(w24_IsaacSimSensorCaptureClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_IsaacSimSensorCaptureClient.[0] <- w24_IsaacSimSensorCaptureClient.[0] ^^^ 0xffuy
    if (IsaacSimSensorRigCmd.Decode(w24_IsaacSimSensorCaptureClient)).IsSome then failwith "magic24"
    let (ost_IsaacSimSensorCaptureClient, _) = sub_IsaacSimSensorCaptureClient.ConfigureRtxSensorRig(cmd_IsaacSimSensorCaptureClient, rb_IsaacSimSensorCaptureClient)
    if ost_IsaacSimSensorCaptureClient = 0u || sub_IsaacSimSensorCaptureClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_IsaacSimPhysicsTelemetryClient = IsaacSimPhysicsTelemetryClient(client)
    let cmd_IsaacSimPhysicsTelemetryClient = IsaacSimPhysicsTelemetry.Sample()
    let bad_IsaacSimPhysicsTelemetryClient = { cmd_IsaacSimPhysicsTelemetryClient with TimelineStateCode = 66 }
    let w24_IsaacSimPhysicsTelemetryClient = Array.zeroCreate<byte> 24
    let rb_IsaacSimPhysicsTelemetryClient = Array.zeroCreate<byte> 32
    if bad_IsaacSimPhysicsTelemetryClient.Validate() || bad_IsaacSimPhysicsTelemetryClient.Encode(w24_IsaacSimPhysicsTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_IsaacSimPhysicsTelemetryClient, _) = sub_IsaacSimPhysicsTelemetryClient.DecodeSimClockTelemetry(bad_IsaacSimPhysicsTelemetryClient, rb_IsaacSimPhysicsTelemetryClient)
    if bst_IsaacSimPhysicsTelemetryClient <> 22u || sub_IsaacSimPhysicsTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_IsaacSimPhysicsTelemetryClient.Validate()) || cmd_IsaacSimPhysicsTelemetryClient.Encode(w24_IsaacSimPhysicsTelemetryClient) <> 24 then failwith "cmd_enc"
    match IsaacSimPhysicsTelemetry.Decode(w24_IsaacSimPhysicsTelemetryClient) with
    | Some d when d.TimelineStateCode = cmd_IsaacSimPhysicsTelemetryClient.TimelineStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (IsaacSimPhysicsTelemetry.Decode(w24_IsaacSimPhysicsTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_IsaacSimPhysicsTelemetryClient.[0] <- w24_IsaacSimPhysicsTelemetryClient.[0] ^^^ 0xffuy
    if (IsaacSimPhysicsTelemetry.Decode(w24_IsaacSimPhysicsTelemetryClient)).IsSome then failwith "magic24"
    let (ost_IsaacSimPhysicsTelemetryClient, _) = sub_IsaacSimPhysicsTelemetryClient.DecodeSimClockTelemetry(cmd_IsaacSimPhysicsTelemetryClient, rb_IsaacSimPhysicsTelemetryClient)
    if ost_IsaacSimPhysicsTelemetryClient = 0u || sub_IsaacSimPhysicsTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = IsaacSimArticulationCmd.Sample()
    let b3 = IsaacSimPhysicsTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (IsaacSimArticulationCmd.Decode(reasm.[0 .. 23]), IsaacSimPhysicsTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.DriveModeCode = b1.DriveModeCode && d3.TimelineStateCode = b3.TimelineStateCode -> ()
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
