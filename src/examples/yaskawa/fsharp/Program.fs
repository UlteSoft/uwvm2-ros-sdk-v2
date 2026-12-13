// Complete yaskawa F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x03uy; 0x04uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x03uy; 0x04uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x03uy; 0x04uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Number <> expected.Number then failwith "Number"
        if actual.SubCode <> expected.SubCode then failwith "SubCode"
        if actual.DatetimeSec <> expected.DatetimeSec then failwith "DatetimeSec"
        if actual.DatetimeNanosec <> expected.DatetimeNanosec then failwith "DatetimeNanosec"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0xffuy; 0xffuy; 0xffuy; 0xfeuy; 0xffuy; 0xffuy; 0xffuy; 0xffuy; 0x00uy; 0x00uy; 0x03uy; 0xe8uy |]
    let reenc = Array.zeroCreate<byte> 32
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
    let gbuf = Array.zeroCreate<byte> 87
    let wbuf = Array.zeroCreate<byte> 92
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 250 || MOTOROS2_READY_CODE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 19 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "motoros2_interfaces/ErrorInfo") then failwith "rec"
    if not (hasRoute "/yaskawa/read") then failwith "route"
    if not (hasNativeMethod "MotoRos2::Init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "motoros2_interfaces") then failwith "ng"
    let sub_MotoRos2ServoModeClient = MotoRos2ServoModeClient(client)
    let cmd_MotoRos2ServoModeClient = MotoRos2TrajModeCmd.Sample()
    let bad_MotoRos2ServoModeClient = { cmd_MotoRos2ServoModeClient with TrajModeOp = 25 }
    let w24_MotoRos2ServoModeClient = Array.zeroCreate<byte> 24
    let rb_MotoRos2ServoModeClient = Array.zeroCreate<byte> 32
    if bad_MotoRos2ServoModeClient.Validate() || bad_MotoRos2ServoModeClient.Encode(w24_MotoRos2ServoModeClient) >= 0 then failwith "bad_val"
    let (bst_MotoRos2ServoModeClient, _) = sub_MotoRos2ServoModeClient.StartTrajectoryMode(bad_MotoRos2ServoModeClient, rb_MotoRos2ServoModeClient)
    if bst_MotoRos2ServoModeClient <> 22u || sub_MotoRos2ServoModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MotoRos2ServoModeClient.Validate()) || cmd_MotoRos2ServoModeClient.Encode(w24_MotoRos2ServoModeClient) <> 24 then failwith "cmd_enc"
    match MotoRos2TrajModeCmd.Decode(w24_MotoRos2ServoModeClient) with
    | Some d when d.TrajModeOp = cmd_MotoRos2ServoModeClient.TrajModeOp -> ()
    | _ -> failwith "cmd_dec"
    if (MotoRos2TrajModeCmd.Decode(w24_MotoRos2ServoModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MotoRos2ServoModeClient.[0] <- w24_MotoRos2ServoModeClient.[0] ^^^ 0xffuy
    if (MotoRos2TrajModeCmd.Decode(w24_MotoRos2ServoModeClient)).IsSome then failwith "magic24"
    let (ost_MotoRos2ServoModeClient, _) = sub_MotoRos2ServoModeClient.StartTrajectoryMode(cmd_MotoRos2ServoModeClient, rb_MotoRos2ServoModeClient)
    if ost_MotoRos2ServoModeClient = 0u || sub_MotoRos2ServoModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MotoRos2TrajQueueClient = MotoRos2TrajQueueClient(client)
    let cmd_MotoRos2TrajQueueClient = MotoRos2JointTrajPtCmd.Sample()
    let bad_MotoRos2TrajQueueClient = { cmd_MotoRos2TrajQueueClient with GroupIdx = 12 }
    let w24_MotoRos2TrajQueueClient = Array.zeroCreate<byte> 24
    let rb_MotoRos2TrajQueueClient = Array.zeroCreate<byte> 32
    if bad_MotoRos2TrajQueueClient.Validate() || bad_MotoRos2TrajQueueClient.Encode(w24_MotoRos2TrajQueueClient) >= 0 then failwith "bad_val"
    let (bst_MotoRos2TrajQueueClient, _) = sub_MotoRos2TrajQueueClient.SendJointTrajectoryPoint(bad_MotoRos2TrajQueueClient, rb_MotoRos2TrajQueueClient)
    if bst_MotoRos2TrajQueueClient <> 22u || sub_MotoRos2TrajQueueClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MotoRos2TrajQueueClient.Validate()) || cmd_MotoRos2TrajQueueClient.Encode(w24_MotoRos2TrajQueueClient) <> 24 then failwith "cmd_enc"
    match MotoRos2JointTrajPtCmd.Decode(w24_MotoRos2TrajQueueClient) with
    | Some d when d.GroupIdx = cmd_MotoRos2TrajQueueClient.GroupIdx -> ()
    | _ -> failwith "cmd_dec"
    if (MotoRos2JointTrajPtCmd.Decode(w24_MotoRos2TrajQueueClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MotoRos2TrajQueueClient.[0] <- w24_MotoRos2TrajQueueClient.[0] ^^^ 0xffuy
    if (MotoRos2JointTrajPtCmd.Decode(w24_MotoRos2TrajQueueClient)).IsSome then failwith "magic24"
    let (ost_MotoRos2TrajQueueClient, _) = sub_MotoRos2TrajQueueClient.SendJointTrajectoryPoint(cmd_MotoRos2TrajQueueClient, rb_MotoRos2TrajQueueClient)
    if ost_MotoRos2TrajQueueClient = 0u || sub_MotoRos2TrajQueueClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MotoRos2IoRegisterClient = MotoRos2IoRegisterClient(client)
    let cmd_MotoRos2IoRegisterClient = MotoRos2SingleIoCmd.Sample()
    let bad_MotoRos2IoRegisterClient = { cmd_MotoRos2IoRegisterClient with IoWriteBit = 7 }
    let w24_MotoRos2IoRegisterClient = Array.zeroCreate<byte> 24
    let rb_MotoRos2IoRegisterClient = Array.zeroCreate<byte> 32
    if bad_MotoRos2IoRegisterClient.Validate() || bad_MotoRos2IoRegisterClient.Encode(w24_MotoRos2IoRegisterClient) >= 0 then failwith "bad_val"
    let (bst_MotoRos2IoRegisterClient, _) = sub_MotoRos2IoRegisterClient.WriteSingleIoAddress(bad_MotoRos2IoRegisterClient, rb_MotoRos2IoRegisterClient)
    if bst_MotoRos2IoRegisterClient <> 22u || sub_MotoRos2IoRegisterClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MotoRos2IoRegisterClient.Validate()) || cmd_MotoRos2IoRegisterClient.Encode(w24_MotoRos2IoRegisterClient) <> 24 then failwith "cmd_enc"
    match MotoRos2SingleIoCmd.Decode(w24_MotoRos2IoRegisterClient) with
    | Some d when d.IoWriteBit = cmd_MotoRos2IoRegisterClient.IoWriteBit -> ()
    | _ -> failwith "cmd_dec"
    if (MotoRos2SingleIoCmd.Decode(w24_MotoRos2IoRegisterClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MotoRos2IoRegisterClient.[0] <- w24_MotoRos2IoRegisterClient.[0] ^^^ 0xffuy
    if (MotoRos2SingleIoCmd.Decode(w24_MotoRos2IoRegisterClient)).IsSome then failwith "magic24"
    let (ost_MotoRos2IoRegisterClient, _) = sub_MotoRos2IoRegisterClient.WriteSingleIoAddress(cmd_MotoRos2IoRegisterClient, rb_MotoRos2IoRegisterClient)
    if ost_MotoRos2IoRegisterClient = 0u || sub_MotoRos2IoRegisterClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MotoRos2StatusTelemetryClient = MotoRos2StatusTelemetryClient(client)
    let cmd_MotoRos2StatusTelemetryClient = MotoRos2ControllerTelemetry.Sample()
    let bad_MotoRos2StatusTelemetryClient = { cmd_MotoRos2StatusTelemetryClient with MotionReadyBit = 8 }
    let w24_MotoRos2StatusTelemetryClient = Array.zeroCreate<byte> 24
    let rb_MotoRos2StatusTelemetryClient = Array.zeroCreate<byte> 32
    if bad_MotoRos2StatusTelemetryClient.Validate() || bad_MotoRos2StatusTelemetryClient.Encode(w24_MotoRos2StatusTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_MotoRos2StatusTelemetryClient, _) = sub_MotoRos2StatusTelemetryClient.DecodeErrorInfoAndStatus(bad_MotoRos2StatusTelemetryClient, rb_MotoRos2StatusTelemetryClient)
    if bst_MotoRos2StatusTelemetryClient <> 22u || sub_MotoRos2StatusTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MotoRos2StatusTelemetryClient.Validate()) || cmd_MotoRos2StatusTelemetryClient.Encode(w24_MotoRos2StatusTelemetryClient) <> 24 then failwith "cmd_enc"
    match MotoRos2ControllerTelemetry.Decode(w24_MotoRos2StatusTelemetryClient) with
    | Some d when d.MotionReadyBit = cmd_MotoRos2StatusTelemetryClient.MotionReadyBit -> ()
    | _ -> failwith "cmd_dec"
    if (MotoRos2ControllerTelemetry.Decode(w24_MotoRos2StatusTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MotoRos2StatusTelemetryClient.[0] <- w24_MotoRos2StatusTelemetryClient.[0] ^^^ 0xffuy
    if (MotoRos2ControllerTelemetry.Decode(w24_MotoRos2StatusTelemetryClient)).IsSome then failwith "magic24"
    let (ost_MotoRos2StatusTelemetryClient, _) = sub_MotoRos2StatusTelemetryClient.DecodeErrorInfoAndStatus(cmd_MotoRos2StatusTelemetryClient, rb_MotoRos2StatusTelemetryClient)
    if ost_MotoRos2StatusTelemetryClient = 0u || sub_MotoRos2StatusTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = MotoRos2JointTrajPtCmd.Sample()
    let b3 = MotoRos2ControllerTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (MotoRos2JointTrajPtCmd.Decode(reasm.[0 .. 23]), MotoRos2ControllerTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.GroupIdx = b1.GroupIdx && d3.MotionReadyBit = b3.MotionReadyBit -> ()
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
