// Complete ufactory F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Digital1 <> expected.Digital1 then failwith "Digital1"
        if actual.Digital2 <> expected.Digital2 then failwith "Digital2"
        if actual.Analog1 <> expected.Analog1 then failwith "Analog1"
        if actual.Analog2 <> expected.Analog2 then failwith "Analog2"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 16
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
    let gbuf = Array.zeroCreate<byte> 80
    let wbuf = Array.zeroCreate<byte> 80
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 7 || domainControlHz <> 250 || XARM_MODE_POS_TRAJ <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 20 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "xarm_msgs/IOState") then failwith "rec"
    if not (hasRoute "/ufactory/read") then failwith "route"
    if not (hasNativeMethod "XArmAPI::motion_enable") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "xarm_msgs") then failwith "ng"
    let sub_XArmMotionStateClient = XArmMotionStateClient(client)
    let cmd_XArmMotionStateClient = XArmAxisStateModeCmd.Sample()
    let bad_XArmMotionStateClient = { cmd_XArmMotionStateClient with MotionEnableBit = 9 }
    let w24_XArmMotionStateClient = Array.zeroCreate<byte> 24
    let rb_XArmMotionStateClient = Array.zeroCreate<byte> 32
    if bad_XArmMotionStateClient.Validate() || bad_XArmMotionStateClient.Encode(w24_XArmMotionStateClient) >= 0 then failwith "bad_val"
    let (bst_XArmMotionStateClient, _) = sub_XArmMotionStateClient.EnableAndConfigureMode(bad_XArmMotionStateClient, rb_XArmMotionStateClient)
    if bst_XArmMotionStateClient <> 22u || sub_XArmMotionStateClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_XArmMotionStateClient.Validate()) || cmd_XArmMotionStateClient.Encode(w24_XArmMotionStateClient) <> 24 then failwith "cmd_enc"
    match XArmAxisStateModeCmd.Decode(w24_XArmMotionStateClient) with
    | Some d when d.MotionEnableBit = cmd_XArmMotionStateClient.MotionEnableBit -> ()
    | _ -> failwith "cmd_dec"
    if (XArmAxisStateModeCmd.Decode(w24_XArmMotionStateClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_XArmMotionStateClient.[0] <- w24_XArmMotionStateClient.[0] ^^^ 0xffuy
    if (XArmAxisStateModeCmd.Decode(w24_XArmMotionStateClient)).IsSome then failwith "magic24"
    let (ost_XArmMotionStateClient, _) = sub_XArmMotionStateClient.EnableAndConfigureMode(cmd_XArmMotionStateClient, rb_XArmMotionStateClient)
    if ost_XArmMotionStateClient = 0u || sub_XArmMotionStateClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_XArmServoMotionClient = XArmServoMotionClient(client)
    let cmd_XArmServoMotionClient = XArmServoJointCmd.Sample()
    let bad_XArmServoMotionClient = { cmd_XArmServoMotionClient with ServoStreamBit = 8 }
    let w24_XArmServoMotionClient = Array.zeroCreate<byte> 24
    let rb_XArmServoMotionClient = Array.zeroCreate<byte> 32
    if bad_XArmServoMotionClient.Validate() || bad_XArmServoMotionClient.Encode(w24_XArmServoMotionClient) >= 0 then failwith "bad_val"
    let (bst_XArmServoMotionClient, _) = sub_XArmServoMotionClient.SendServoJointSetpoint(bad_XArmServoMotionClient, rb_XArmServoMotionClient)
    if bst_XArmServoMotionClient <> 22u || sub_XArmServoMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_XArmServoMotionClient.Validate()) || cmd_XArmServoMotionClient.Encode(w24_XArmServoMotionClient) <> 24 then failwith "cmd_enc"
    match XArmServoJointCmd.Decode(w24_XArmServoMotionClient) with
    | Some d when d.ServoStreamBit = cmd_XArmServoMotionClient.ServoStreamBit -> ()
    | _ -> failwith "cmd_dec"
    if (XArmServoJointCmd.Decode(w24_XArmServoMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_XArmServoMotionClient.[0] <- w24_XArmServoMotionClient.[0] ^^^ 0xffuy
    if (XArmServoJointCmd.Decode(w24_XArmServoMotionClient)).IsSome then failwith "magic24"
    let (ost_XArmServoMotionClient, _) = sub_XArmServoMotionClient.SendServoJointSetpoint(cmd_XArmServoMotionClient, rb_XArmServoMotionClient)
    if ost_XArmServoMotionClient = 0u || sub_XArmServoMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_XArmGripperCioClient = XArmGripperCioClient(client)
    let cmd_XArmGripperCioClient = XArmGripperIoCmd.Sample()
    let bad_XArmGripperCioClient = { cmd_XArmGripperCioClient with GripperEnableBit = 6 }
    let w24_XArmGripperCioClient = Array.zeroCreate<byte> 24
    let rb_XArmGripperCioClient = Array.zeroCreate<byte> 32
    if bad_XArmGripperCioClient.Validate() || bad_XArmGripperCioClient.Encode(w24_XArmGripperCioClient) >= 0 then failwith "bad_val"
    let (bst_XArmGripperCioClient, _) = sub_XArmGripperCioClient.ControlGripperAndGpio(bad_XArmGripperCioClient, rb_XArmGripperCioClient)
    if bst_XArmGripperCioClient <> 22u || sub_XArmGripperCioClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_XArmGripperCioClient.Validate()) || cmd_XArmGripperCioClient.Encode(w24_XArmGripperCioClient) <> 24 then failwith "cmd_enc"
    match XArmGripperIoCmd.Decode(w24_XArmGripperCioClient) with
    | Some d when d.GripperEnableBit = cmd_XArmGripperCioClient.GripperEnableBit -> ()
    | _ -> failwith "cmd_dec"
    if (XArmGripperIoCmd.Decode(w24_XArmGripperCioClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_XArmGripperCioClient.[0] <- w24_XArmGripperCioClient.[0] ^^^ 0xffuy
    if (XArmGripperIoCmd.Decode(w24_XArmGripperCioClient)).IsSome then failwith "magic24"
    let (ost_XArmGripperCioClient, _) = sub_XArmGripperCioClient.ControlGripperAndGpio(cmd_XArmGripperCioClient, rb_XArmGripperCioClient)
    if ost_XArmGripperCioClient = 0u || sub_XArmGripperCioClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_XArmRealtimeTelemetryClient = XArmRealtimeTelemetryClient(client)
    let cmd_XArmRealtimeTelemetryClient = XArmRealtimeTelemetry.Sample()
    let bad_XArmRealtimeTelemetryClient = { cmd_XArmRealtimeTelemetryClient with ErrCode = 4096 }
    let w24_XArmRealtimeTelemetryClient = Array.zeroCreate<byte> 24
    let rb_XArmRealtimeTelemetryClient = Array.zeroCreate<byte> 32
    if bad_XArmRealtimeTelemetryClient.Validate() || bad_XArmRealtimeTelemetryClient.Encode(w24_XArmRealtimeTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_XArmRealtimeTelemetryClient, _) = sub_XArmRealtimeTelemetryClient.DecodeIoAndErrorState(bad_XArmRealtimeTelemetryClient, rb_XArmRealtimeTelemetryClient)
    if bst_XArmRealtimeTelemetryClient <> 22u || sub_XArmRealtimeTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_XArmRealtimeTelemetryClient.Validate()) || cmd_XArmRealtimeTelemetryClient.Encode(w24_XArmRealtimeTelemetryClient) <> 24 then failwith "cmd_enc"
    match XArmRealtimeTelemetry.Decode(w24_XArmRealtimeTelemetryClient) with
    | Some d when d.ErrCode = cmd_XArmRealtimeTelemetryClient.ErrCode -> ()
    | _ -> failwith "cmd_dec"
    if (XArmRealtimeTelemetry.Decode(w24_XArmRealtimeTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_XArmRealtimeTelemetryClient.[0] <- w24_XArmRealtimeTelemetryClient.[0] ^^^ 0xffuy
    if (XArmRealtimeTelemetry.Decode(w24_XArmRealtimeTelemetryClient)).IsSome then failwith "magic24"
    let (ost_XArmRealtimeTelemetryClient, _) = sub_XArmRealtimeTelemetryClient.DecodeIoAndErrorState(cmd_XArmRealtimeTelemetryClient, rb_XArmRealtimeTelemetryClient)
    if ost_XArmRealtimeTelemetryClient = 0u || sub_XArmRealtimeTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = XArmServoJointCmd.Sample()
    let b3 = XArmRealtimeTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (XArmServoJointCmd.Decode(reasm.[0 .. 23]), XArmRealtimeTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ServoStreamBit = b1.ServoStreamBit && d3.ErrCode = b3.ErrCode -> ()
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
