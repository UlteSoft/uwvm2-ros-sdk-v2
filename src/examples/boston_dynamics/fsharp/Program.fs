// Complete boston_dynamics F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x0auy; 0x00uy |]
let wsWire = [| 0x0auy; 0x00uy |]
let wsBad = [| 0x80uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.X <> expected.X then failwith "X"
        if actual.Y <> expected.Y then failwith "Y"
        if actual.Z <> expected.Z then failwith "Z"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 24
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
    let gbuf = Array.zeroCreate<byte> 66
    let wbuf = Array.zeroCreate<byte> 66
    let (st1, gw) = client.DecodeWire(4709267u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(4709267u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(4709267u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 12 || domainControlHz <> 100 || SPOT_LEASE_BODY <> 1 then failwith "dom_meta"
    if wireTypeCount <> 1319 || officialRecordCount <> 1319 || routeCount <> 599 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "bosdyn.api.AcquireDataRequest") then failwith "rec"
    if not (hasRoute "/body_pose/feedback") then failwith "route"
    if not (hasNativeMethod "LeaseClient::AcquireLease") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "bosdyn.api") then failwith "ng"
    let sub_SpotLeasePowerClient = SpotLeasePowerClient(client)
    let cmd_SpotLeasePowerClient = SpotLeasePowerCmd.Sample()
    let bad_SpotLeasePowerClient = { cmd_SpotLeasePowerClient with LeaseResourceCode = 99 }
    let w24_SpotLeasePowerClient = Array.zeroCreate<byte> 24
    let rb_SpotLeasePowerClient = Array.zeroCreate<byte> 32
    if bad_SpotLeasePowerClient.Validate() || bad_SpotLeasePowerClient.Encode(w24_SpotLeasePowerClient) >= 0 then failwith "bad_val"
    let (bst_SpotLeasePowerClient, _) = sub_SpotLeasePowerClient.AcquireLeaseAndPowerOn(bad_SpotLeasePowerClient, rb_SpotLeasePowerClient)
    if bst_SpotLeasePowerClient <> 22u || sub_SpotLeasePowerClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_SpotLeasePowerClient.Validate()) || cmd_SpotLeasePowerClient.Encode(w24_SpotLeasePowerClient) <> 24 then failwith "cmd_enc"
    match SpotLeasePowerCmd.Decode(w24_SpotLeasePowerClient) with
    | Some d when d.LeaseResourceCode = cmd_SpotLeasePowerClient.LeaseResourceCode -> ()
    | _ -> failwith "cmd_dec"
    if (SpotLeasePowerCmd.Decode(w24_SpotLeasePowerClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_SpotLeasePowerClient.[0] <- w24_SpotLeasePowerClient.[0] ^^^ 0xffuy
    if (SpotLeasePowerCmd.Decode(w24_SpotLeasePowerClient)).IsSome then failwith "magic24"
    let (ost_SpotLeasePowerClient, _) = sub_SpotLeasePowerClient.AcquireLeaseAndPowerOn(cmd_SpotLeasePowerClient, rb_SpotLeasePowerClient)
    if ost_SpotLeasePowerClient = 0u || sub_SpotLeasePowerClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_SpotMobilityCommandClient = SpotMobilityCommandClient(client)
    let cmd_SpotMobilityCommandClient = SpotSe2VelocityCmd.Sample()
    let bad_SpotMobilityCommandClient = { cmd_SpotMobilityCommandClient with GaitModeCode = 55 }
    let w24_SpotMobilityCommandClient = Array.zeroCreate<byte> 24
    let rb_SpotMobilityCommandClient = Array.zeroCreate<byte> 32
    if bad_SpotMobilityCommandClient.Validate() || bad_SpotMobilityCommandClient.Encode(w24_SpotMobilityCommandClient) >= 0 then failwith "bad_val"
    let (bst_SpotMobilityCommandClient, _) = sub_SpotMobilityCommandClient.SendSe2VelocityCommand(bad_SpotMobilityCommandClient, rb_SpotMobilityCommandClient)
    if bst_SpotMobilityCommandClient <> 22u || sub_SpotMobilityCommandClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_SpotMobilityCommandClient.Validate()) || cmd_SpotMobilityCommandClient.Encode(w24_SpotMobilityCommandClient) <> 24 then failwith "cmd_enc"
    match SpotSe2VelocityCmd.Decode(w24_SpotMobilityCommandClient) with
    | Some d when d.GaitModeCode = cmd_SpotMobilityCommandClient.GaitModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (SpotSe2VelocityCmd.Decode(w24_SpotMobilityCommandClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_SpotMobilityCommandClient.[0] <- w24_SpotMobilityCommandClient.[0] ^^^ 0xffuy
    if (SpotSe2VelocityCmd.Decode(w24_SpotMobilityCommandClient)).IsSome then failwith "magic24"
    let (ost_SpotMobilityCommandClient, _) = sub_SpotMobilityCommandClient.SendSe2VelocityCommand(cmd_SpotMobilityCommandClient, rb_SpotMobilityCommandClient)
    if ost_SpotMobilityCommandClient = 0u || sub_SpotMobilityCommandClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_SpotArmGripperClient = SpotArmGripperClient(client)
    let cmd_SpotArmGripperClient = SpotArmClawCmd.Sample()
    let bad_SpotArmGripperClient = { cmd_SpotArmGripperClient with ArmStowMode = 20 }
    let w24_SpotArmGripperClient = Array.zeroCreate<byte> 24
    let rb_SpotArmGripperClient = Array.zeroCreate<byte> 32
    if bad_SpotArmGripperClient.Validate() || bad_SpotArmGripperClient.Encode(w24_SpotArmGripperClient) >= 0 then failwith "bad_val"
    let (bst_SpotArmGripperClient, _) = sub_SpotArmGripperClient.CommandArmClawGripper(bad_SpotArmGripperClient, rb_SpotArmGripperClient)
    if bst_SpotArmGripperClient <> 22u || sub_SpotArmGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_SpotArmGripperClient.Validate()) || cmd_SpotArmGripperClient.Encode(w24_SpotArmGripperClient) <> 24 then failwith "cmd_enc"
    match SpotArmClawCmd.Decode(w24_SpotArmGripperClient) with
    | Some d when d.ArmStowMode = cmd_SpotArmGripperClient.ArmStowMode -> ()
    | _ -> failwith "cmd_dec"
    if (SpotArmClawCmd.Decode(w24_SpotArmGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_SpotArmGripperClient.[0] <- w24_SpotArmGripperClient.[0] ^^^ 0xffuy
    if (SpotArmClawCmd.Decode(w24_SpotArmGripperClient)).IsSome then failwith "magic24"
    let (ost_SpotArmGripperClient, _) = sub_SpotArmGripperClient.CommandArmClawGripper(cmd_SpotArmGripperClient, rb_SpotArmGripperClient)
    if ost_SpotArmGripperClient = 0u || sub_SpotArmGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_SpotStateMetricsClient = SpotStateMetricsClient(client)
    let cmd_SpotStateMetricsClient = SpotMetricsTelemetry.Sample()
    let bad_SpotStateMetricsClient = { cmd_SpotStateMetricsClient with PowerStateCode = 44 }
    let w24_SpotStateMetricsClient = Array.zeroCreate<byte> 24
    let rb_SpotStateMetricsClient = Array.zeroCreate<byte> 32
    if bad_SpotStateMetricsClient.Validate() || bad_SpotStateMetricsClient.Encode(w24_SpotStateMetricsClient) >= 0 then failwith "bad_val"
    let (bst_SpotStateMetricsClient, _) = sub_SpotStateMetricsClient.PollRobotStateAndCloud(bad_SpotStateMetricsClient, rb_SpotStateMetricsClient)
    if bst_SpotStateMetricsClient <> 22u || sub_SpotStateMetricsClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_SpotStateMetricsClient.Validate()) || cmd_SpotStateMetricsClient.Encode(w24_SpotStateMetricsClient) <> 24 then failwith "cmd_enc"
    match SpotMetricsTelemetry.Decode(w24_SpotStateMetricsClient) with
    | Some d when d.PowerStateCode = cmd_SpotStateMetricsClient.PowerStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (SpotMetricsTelemetry.Decode(w24_SpotStateMetricsClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_SpotStateMetricsClient.[0] <- w24_SpotStateMetricsClient.[0] ^^^ 0xffuy
    if (SpotMetricsTelemetry.Decode(w24_SpotStateMetricsClient)).IsSome then failwith "magic24"
    let (ost_SpotStateMetricsClient, _) = sub_SpotStateMetricsClient.PollRobotStateAndCloud(cmd_SpotStateMetricsClient, rb_SpotStateMetricsClient)
    if ost_SpotStateMetricsClient = 0u || sub_SpotStateMetricsClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = SpotSe2VelocityCmd.Sample()
    let b3 = SpotMetricsTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (SpotSe2VelocityCmd.Decode(reasm.[0 .. 23]), SpotMetricsTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.GaitModeCode = b1.GaitModeCode && d3.PowerStateCode = b3.PowerStateCode -> ()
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
