// Complete kuka F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.CycleTime <> expected.CycleTime then failwith "CycleTime"
        if actual.DrivesPowered <> expected.DrivesPowered then failwith "DrivesPowered"
        if actual.GuardStop <> expected.GuardStop then failwith "GuardStop"
        if actual.OperationMode <> expected.OperationMode then failwith "OperationMode"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy |]
    let reenc = Array.zeroCreate<byte> 13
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
    let gbuf = Array.zeroCreate<byte> 79
    let wbuf = Array.zeroCreate<byte> 83
    let (st1, gw) = client.DecodeWire(10692987u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(10692987u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(10692987u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 7 || domainControlHz <> 1000 || KUKA_FRI_SESSION_IDLE <> 1 then failwith "dom_meta"
    if wireTypeCount <> 67 || officialRecordCount <> 67 || routeCount <> 3575 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/eac/MotionStateExternal") then failwith "route"
    if not (hasNativeMethod "kuka.fri.CartesianVector") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "vendor_native") then failwith "ng"
    let sub_KukaFriSessionClient = KukaFriSessionClient(client)
    let cmd_KukaFriSessionClient = KukaFriSessionModeCmd.Sample()
    let bad_KukaFriSessionClient = { cmd_KukaFriSessionClient with SessionStateReq = 88 }
    let w24_KukaFriSessionClient = Array.zeroCreate<byte> 24
    let rb_KukaFriSessionClient = Array.zeroCreate<byte> 32
    if bad_KukaFriSessionClient.Validate() || bad_KukaFriSessionClient.Encode(w24_KukaFriSessionClient) >= 0 then failwith "bad_val"
    let (bst_KukaFriSessionClient, _) = sub_KukaFriSessionClient.ConfigureFriSessionMode(bad_KukaFriSessionClient, rb_KukaFriSessionClient)
    if bst_KukaFriSessionClient <> 22u || sub_KukaFriSessionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KukaFriSessionClient.Validate()) || cmd_KukaFriSessionClient.Encode(w24_KukaFriSessionClient) <> 24 then failwith "cmd_enc"
    match KukaFriSessionModeCmd.Decode(w24_KukaFriSessionClient) with
    | Some d when d.SessionStateReq = cmd_KukaFriSessionClient.SessionStateReq -> ()
    | _ -> failwith "cmd_dec"
    if (KukaFriSessionModeCmd.Decode(w24_KukaFriSessionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KukaFriSessionClient.[0] <- w24_KukaFriSessionClient.[0] ^^^ 0xffuy
    if (KukaFriSessionModeCmd.Decode(w24_KukaFriSessionClient)).IsSome then failwith "magic24"
    let (ost_KukaFriSessionClient, _) = sub_KukaFriSessionClient.ConfigureFriSessionMode(cmd_KukaFriSessionClient, rb_KukaFriSessionClient)
    if ost_KukaFriSessionClient = 0u || sub_KukaFriSessionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KukaFriJointOverlayClient = KukaFriJointOverlayClient(client)
    let cmd_KukaFriJointOverlayClient = KukaFriJointTorqueCmd.Sample()
    let bad_KukaFriJointOverlayClient = { cmd_KukaFriJointOverlayClient with AxisIndex = 18 }
    let w24_KukaFriJointOverlayClient = Array.zeroCreate<byte> 24
    let rb_KukaFriJointOverlayClient = Array.zeroCreate<byte> 32
    if bad_KukaFriJointOverlayClient.Validate() || bad_KukaFriJointOverlayClient.Encode(w24_KukaFriJointOverlayClient) >= 0 then failwith "bad_val"
    let (bst_KukaFriJointOverlayClient, _) = sub_KukaFriJointOverlayClient.SendFriJointImpedanceCmd(bad_KukaFriJointOverlayClient, rb_KukaFriJointOverlayClient)
    if bst_KukaFriJointOverlayClient <> 22u || sub_KukaFriJointOverlayClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KukaFriJointOverlayClient.Validate()) || cmd_KukaFriJointOverlayClient.Encode(w24_KukaFriJointOverlayClient) <> 24 then failwith "cmd_enc"
    match KukaFriJointTorqueCmd.Decode(w24_KukaFriJointOverlayClient) with
    | Some d when d.AxisIndex = cmd_KukaFriJointOverlayClient.AxisIndex -> ()
    | _ -> failwith "cmd_dec"
    if (KukaFriJointTorqueCmd.Decode(w24_KukaFriJointOverlayClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KukaFriJointOverlayClient.[0] <- w24_KukaFriJointOverlayClient.[0] ^^^ 0xffuy
    if (KukaFriJointTorqueCmd.Decode(w24_KukaFriJointOverlayClient)).IsSome then failwith "magic24"
    let (ost_KukaFriJointOverlayClient, _) = sub_KukaFriJointOverlayClient.SendFriJointImpedanceCmd(cmd_KukaFriJointOverlayClient, rb_KukaFriJointOverlayClient)
    if ost_KukaFriJointOverlayClient = 0u || sub_KukaFriJointOverlayClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KukaRsiCartesianIoClient = KukaRsiCartesianIoClient(client)
    let cmd_KukaRsiCartesianIoClient = KukaRsiCartesianCmd.Sample()
    let bad_KukaRsiCartesianIoClient = { cmd_KukaRsiCartesianIoClient with RsiFrameId = -3 }
    let w24_KukaRsiCartesianIoClient = Array.zeroCreate<byte> 24
    let rb_KukaRsiCartesianIoClient = Array.zeroCreate<byte> 32
    if bad_KukaRsiCartesianIoClient.Validate() || bad_KukaRsiCartesianIoClient.Encode(w24_KukaRsiCartesianIoClient) >= 0 then failwith "bad_val"
    let (bst_KukaRsiCartesianIoClient, _) = sub_KukaRsiCartesianIoClient.SendRsiCartesianCorr(bad_KukaRsiCartesianIoClient, rb_KukaRsiCartesianIoClient)
    if bst_KukaRsiCartesianIoClient <> 22u || sub_KukaRsiCartesianIoClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KukaRsiCartesianIoClient.Validate()) || cmd_KukaRsiCartesianIoClient.Encode(w24_KukaRsiCartesianIoClient) <> 24 then failwith "cmd_enc"
    match KukaRsiCartesianCmd.Decode(w24_KukaRsiCartesianIoClient) with
    | Some d when d.RsiFrameId = cmd_KukaRsiCartesianIoClient.RsiFrameId -> ()
    | _ -> failwith "cmd_dec"
    if (KukaRsiCartesianCmd.Decode(w24_KukaRsiCartesianIoClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KukaRsiCartesianIoClient.[0] <- w24_KukaRsiCartesianIoClient.[0] ^^^ 0xffuy
    if (KukaRsiCartesianCmd.Decode(w24_KukaRsiCartesianIoClient)).IsSome then failwith "magic24"
    let (ost_KukaRsiCartesianIoClient, _) = sub_KukaRsiCartesianIoClient.SendRsiCartesianCorr(cmd_KukaRsiCartesianIoClient, rb_KukaRsiCartesianIoClient)
    if ost_KukaRsiCartesianIoClient = 0u || sub_KukaRsiCartesianIoClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KukaFriMonitorClient = KukaFriMonitorClient(client)
    let cmd_KukaFriMonitorClient = KukaFriMonitorTelemetry.Sample()
    let bad_KukaFriMonitorClient = { cmd_KukaFriMonitorClient with SessionStateCode = 77 }
    let w24_KukaFriMonitorClient = Array.zeroCreate<byte> 24
    let rb_KukaFriMonitorClient = Array.zeroCreate<byte> 32
    if bad_KukaFriMonitorClient.Validate() || bad_KukaFriMonitorClient.Encode(w24_KukaFriMonitorClient) >= 0 then failwith "bad_val"
    let (bst_KukaFriMonitorClient, _) = sub_KukaFriMonitorClient.ReadKssAndFriTelemetry(bad_KukaFriMonitorClient, rb_KukaFriMonitorClient)
    if bst_KukaFriMonitorClient <> 22u || sub_KukaFriMonitorClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KukaFriMonitorClient.Validate()) || cmd_KukaFriMonitorClient.Encode(w24_KukaFriMonitorClient) <> 24 then failwith "cmd_enc"
    match KukaFriMonitorTelemetry.Decode(w24_KukaFriMonitorClient) with
    | Some d when d.SessionStateCode = cmd_KukaFriMonitorClient.SessionStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (KukaFriMonitorTelemetry.Decode(w24_KukaFriMonitorClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KukaFriMonitorClient.[0] <- w24_KukaFriMonitorClient.[0] ^^^ 0xffuy
    if (KukaFriMonitorTelemetry.Decode(w24_KukaFriMonitorClient)).IsSome then failwith "magic24"
    let (ost_KukaFriMonitorClient, _) = sub_KukaFriMonitorClient.ReadKssAndFriTelemetry(cmd_KukaFriMonitorClient, rb_KukaFriMonitorClient)
    if ost_KukaFriMonitorClient = 0u || sub_KukaFriMonitorClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = KukaFriJointTorqueCmd.Sample()
    let b3 = KukaFriMonitorTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (KukaFriJointTorqueCmd.Decode(reasm.[0 .. 23]), KukaFriMonitorTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.AxisIndex = b1.AxisIndex && d3.SessionStateCode = b3.SessionStateCode -> ()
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
