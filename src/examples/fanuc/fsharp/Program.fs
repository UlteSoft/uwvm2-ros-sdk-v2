// Complete fanuc F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.ForceX <> expected.ForceX then failwith "ForceX"
        if actual.ForceZ <> expected.ForceZ then failwith "ForceZ"
        if actual.MomentZ <> expected.MomentZ then failwith "MomentZ"
        if actual.FsType <> expected.FsType then failwith "FsType"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xc0uy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x41uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbeuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy |]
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
    let gbuf = Array.zeroCreate<byte> 74
    let wbuf = Array.zeroCreate<byte> 80
    let (st1, gw) = client.DecodeWire(7549850u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(7549850u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(7549850u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 125 || FANUC_RMI_CONNECT <> 1 then failwith "dom_meta"
    if wireTypeCount <> 151 || officialRecordCount <> 151 || routeCount <> 1274 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/feedback_states") then failwith "route"
    if not (hasNativeMethod "fanuc_stream/msg/CommandPacket") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "fanuc_stream") then failwith "ng"
    let sub_FanucRmiControllerClient = FanucRmiControllerClient(client)
    let cmd_FanucRmiControllerClient = FanucRmiModeCmd.Sample()
    let bad_FanucRmiControllerClient = { cmd_FanucRmiControllerClient with RmiOpCode = 88 }
    let w24_FanucRmiControllerClient = Array.zeroCreate<byte> 24
    let rb_FanucRmiControllerClient = Array.zeroCreate<byte> 32
    if bad_FanucRmiControllerClient.Validate() || bad_FanucRmiControllerClient.Encode(w24_FanucRmiControllerClient) >= 0 then failwith "bad_val"
    let (bst_FanucRmiControllerClient, _) = sub_FanucRmiControllerClient.InitializeRmiAndStartStream(bad_FanucRmiControllerClient, rb_FanucRmiControllerClient)
    if bst_FanucRmiControllerClient <> 22u || sub_FanucRmiControllerClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FanucRmiControllerClient.Validate()) || cmd_FanucRmiControllerClient.Encode(w24_FanucRmiControllerClient) <> 24 then failwith "cmd_enc"
    match FanucRmiModeCmd.Decode(w24_FanucRmiControllerClient) with
    | Some d when d.RmiOpCode = cmd_FanucRmiControllerClient.RmiOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (FanucRmiModeCmd.Decode(w24_FanucRmiControllerClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FanucRmiControllerClient.[0] <- w24_FanucRmiControllerClient.[0] ^^^ 0xffuy
    if (FanucRmiModeCmd.Decode(w24_FanucRmiControllerClient)).IsSome then failwith "magic24"
    let (ost_FanucRmiControllerClient, _) = sub_FanucRmiControllerClient.InitializeRmiAndStartStream(cmd_FanucRmiControllerClient, rb_FanucRmiControllerClient)
    if ost_FanucRmiControllerClient = 0u || sub_FanucRmiControllerClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FanucStreamMotionClient = FanucStreamMotionClient(client)
    let cmd_FanucStreamMotionClient = FanucStreamJointCmd.Sample()
    let bad_FanucStreamMotionClient = { cmd_FanucStreamMotionClient with CoordSelectCode = 9 }
    let w24_FanucStreamMotionClient = Array.zeroCreate<byte> 24
    let rb_FanucStreamMotionClient = Array.zeroCreate<byte> 32
    if bad_FanucStreamMotionClient.Validate() || bad_FanucStreamMotionClient.Encode(w24_FanucStreamMotionClient) >= 0 then failwith "bad_val"
    let (bst_FanucStreamMotionClient, _) = sub_FanucStreamMotionClient.SendStreamJointCommand(bad_FanucStreamMotionClient, rb_FanucStreamMotionClient)
    if bst_FanucStreamMotionClient <> 22u || sub_FanucStreamMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FanucStreamMotionClient.Validate()) || cmd_FanucStreamMotionClient.Encode(w24_FanucStreamMotionClient) <> 24 then failwith "cmd_enc"
    match FanucStreamJointCmd.Decode(w24_FanucStreamMotionClient) with
    | Some d when d.CoordSelectCode = cmd_FanucStreamMotionClient.CoordSelectCode -> ()
    | _ -> failwith "cmd_dec"
    if (FanucStreamJointCmd.Decode(w24_FanucStreamMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FanucStreamMotionClient.[0] <- w24_FanucStreamMotionClient.[0] ^^^ 0xffuy
    if (FanucStreamJointCmd.Decode(w24_FanucStreamMotionClient)).IsSome then failwith "magic24"
    let (ost_FanucStreamMotionClient, _) = sub_FanucStreamMotionClient.SendStreamJointCommand(cmd_FanucStreamMotionClient, rb_FanucStreamMotionClient)
    if ost_FanucStreamMotionClient = 0u || sub_FanucStreamMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FanucToolIoRegisterClient = FanucToolIoRegisterClient(client)
    let cmd_FanucToolIoRegisterClient = FanucToolIoRegCmd.Sample()
    let bad_FanucToolIoRegisterClient = { cmd_FanucToolIoRegisterClient with RegKindCode = 25 }
    let w24_FanucToolIoRegisterClient = Array.zeroCreate<byte> 24
    let rb_FanucToolIoRegisterClient = Array.zeroCreate<byte> 32
    if bad_FanucToolIoRegisterClient.Validate() || bad_FanucToolIoRegisterClient.Encode(w24_FanucToolIoRegisterClient) >= 0 then failwith "bad_val"
    let (bst_FanucToolIoRegisterClient, _) = sub_FanucToolIoRegisterClient.WriteRegisterOrDout(bad_FanucToolIoRegisterClient, rb_FanucToolIoRegisterClient)
    if bst_FanucToolIoRegisterClient <> 22u || sub_FanucToolIoRegisterClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FanucToolIoRegisterClient.Validate()) || cmd_FanucToolIoRegisterClient.Encode(w24_FanucToolIoRegisterClient) <> 24 then failwith "cmd_enc"
    match FanucToolIoRegCmd.Decode(w24_FanucToolIoRegisterClient) with
    | Some d when d.RegKindCode = cmd_FanucToolIoRegisterClient.RegKindCode -> ()
    | _ -> failwith "cmd_dec"
    if (FanucToolIoRegCmd.Decode(w24_FanucToolIoRegisterClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FanucToolIoRegisterClient.[0] <- w24_FanucToolIoRegisterClient.[0] ^^^ 0xffuy
    if (FanucToolIoRegCmd.Decode(w24_FanucToolIoRegisterClient)).IsSome then failwith "magic24"
    let (ost_FanucToolIoRegisterClient, _) = sub_FanucToolIoRegisterClient.WriteRegisterOrDout(cmd_FanucToolIoRegisterClient, rb_FanucToolIoRegisterClient)
    if ost_FanucToolIoRegisterClient = 0u || sub_FanucToolIoRegisterClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FanucStreamStatusClient = FanucStreamStatusClient(client)
    let cmd_FanucStreamStatusClient = FanucStreamStatusTelemetry.Sample()
    let bad_FanucStreamStatusClient = { cmd_FanucStreamStatusClient with StreamStatusCode = 77 }
    let w24_FanucStreamStatusClient = Array.zeroCreate<byte> 24
    let rb_FanucStreamStatusClient = Array.zeroCreate<byte> 32
    if bad_FanucStreamStatusClient.Validate() || bad_FanucStreamStatusClient.Encode(w24_FanucStreamStatusClient) >= 0 then failwith "bad_val"
    let (bst_FanucStreamStatusClient, _) = sub_FanucStreamStatusClient.ReadForceAndStreamStatus(bad_FanucStreamStatusClient, rb_FanucStreamStatusClient)
    if bst_FanucStreamStatusClient <> 22u || sub_FanucStreamStatusClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FanucStreamStatusClient.Validate()) || cmd_FanucStreamStatusClient.Encode(w24_FanucStreamStatusClient) <> 24 then failwith "cmd_enc"
    match FanucStreamStatusTelemetry.Decode(w24_FanucStreamStatusClient) with
    | Some d when d.StreamStatusCode = cmd_FanucStreamStatusClient.StreamStatusCode -> ()
    | _ -> failwith "cmd_dec"
    if (FanucStreamStatusTelemetry.Decode(w24_FanucStreamStatusClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FanucStreamStatusClient.[0] <- w24_FanucStreamStatusClient.[0] ^^^ 0xffuy
    if (FanucStreamStatusTelemetry.Decode(w24_FanucStreamStatusClient)).IsSome then failwith "magic24"
    let (ost_FanucStreamStatusClient, _) = sub_FanucStreamStatusClient.ReadForceAndStreamStatus(cmd_FanucStreamStatusClient, rb_FanucStreamStatusClient)
    if ost_FanucStreamStatusClient = 0u || sub_FanucStreamStatusClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = FanucStreamJointCmd.Sample()
    let b3 = FanucStreamStatusTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (FanucStreamJointCmd.Decode(reasm.[0 .. 23]), FanucStreamStatusTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.CoordSelectCode = b1.CoordSelectCode && d3.StreamStatusCode = b3.StreamStatusCode -> ()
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
