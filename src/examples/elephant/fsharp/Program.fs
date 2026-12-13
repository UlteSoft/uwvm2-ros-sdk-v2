// Complete elephant F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Status <> expected.Status then failwith "Status"
        if actual.Pin1 <> expected.Pin1 then failwith "Pin1"
        if actual.Pin2 <> expected.Pin2 then failwith "Pin2"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 3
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
    let wbuf = Array.zeroCreate<byte> 84
    let (st1, gw) = client.DecodeWire(5037111u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(5037111u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(5037111u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 100 || MYCOBOT_POWER_OFF <> 0 then failwith "dom_meta"
    if wireTypeCount <> 196 || officialRecordCount <> 196 || routeCount <> 12161 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/battery_status") then failwith "route"
    if not (hasNativeMethod "ChassisControl/close") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "vendor_native") then failwith "ng"
    let sub_MyCobotPowerServoClient = MyCobotPowerServoClient(client)
    let cmd_MyCobotPowerServoClient = MyCobotPowerModeCmd.Sample()
    let bad_MyCobotPowerServoClient = { cmd_MyCobotPowerServoClient with PowerOnBit = 8 }
    let w24_MyCobotPowerServoClient = Array.zeroCreate<byte> 24
    let rb_MyCobotPowerServoClient = Array.zeroCreate<byte> 32
    if bad_MyCobotPowerServoClient.Validate() || bad_MyCobotPowerServoClient.Encode(w24_MyCobotPowerServoClient) >= 0 then failwith "bad_val"
    let (bst_MyCobotPowerServoClient, _) = sub_MyCobotPowerServoClient.PowerOnAndEnableFreshMode(bad_MyCobotPowerServoClient, rb_MyCobotPowerServoClient)
    if bst_MyCobotPowerServoClient <> 22u || sub_MyCobotPowerServoClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MyCobotPowerServoClient.Validate()) || cmd_MyCobotPowerServoClient.Encode(w24_MyCobotPowerServoClient) <> 24 then failwith "cmd_enc"
    match MyCobotPowerModeCmd.Decode(w24_MyCobotPowerServoClient) with
    | Some d when d.PowerOnBit = cmd_MyCobotPowerServoClient.PowerOnBit -> ()
    | _ -> failwith "cmd_dec"
    if (MyCobotPowerModeCmd.Decode(w24_MyCobotPowerServoClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MyCobotPowerServoClient.[0] <- w24_MyCobotPowerServoClient.[0] ^^^ 0xffuy
    if (MyCobotPowerModeCmd.Decode(w24_MyCobotPowerServoClient)).IsSome then failwith "magic24"
    let (ost_MyCobotPowerServoClient, _) = sub_MyCobotPowerServoClient.PowerOnAndEnableFreshMode(cmd_MyCobotPowerServoClient, rb_MyCobotPowerServoClient)
    if ost_MyCobotPowerServoClient = 0u || sub_MyCobotPowerServoClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MyCobotJointAnglesClient = MyCobotJointAnglesClient(client)
    let cmd_MyCobotJointAnglesClient = MyCobotAnglesSpeedCmd.Sample()
    let bad_MyCobotJointAnglesClient = { cmd_MyCobotJointAnglesClient with ServoId = 32 }
    let w24_MyCobotJointAnglesClient = Array.zeroCreate<byte> 24
    let rb_MyCobotJointAnglesClient = Array.zeroCreate<byte> 32
    if bad_MyCobotJointAnglesClient.Validate() || bad_MyCobotJointAnglesClient.Encode(w24_MyCobotJointAnglesClient) >= 0 then failwith "bad_val"
    let (bst_MyCobotJointAnglesClient, _) = sub_MyCobotJointAnglesClient.SendJointAngles(bad_MyCobotJointAnglesClient, rb_MyCobotJointAnglesClient)
    if bst_MyCobotJointAnglesClient <> 22u || sub_MyCobotJointAnglesClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MyCobotJointAnglesClient.Validate()) || cmd_MyCobotJointAnglesClient.Encode(w24_MyCobotJointAnglesClient) <> 24 then failwith "cmd_enc"
    match MyCobotAnglesSpeedCmd.Decode(w24_MyCobotJointAnglesClient) with
    | Some d when d.ServoId = cmd_MyCobotJointAnglesClient.ServoId -> ()
    | _ -> failwith "cmd_dec"
    if (MyCobotAnglesSpeedCmd.Decode(w24_MyCobotJointAnglesClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MyCobotJointAnglesClient.[0] <- w24_MyCobotJointAnglesClient.[0] ^^^ 0xffuy
    if (MyCobotAnglesSpeedCmd.Decode(w24_MyCobotJointAnglesClient)).IsSome then failwith "magic24"
    let (ost_MyCobotJointAnglesClient, _) = sub_MyCobotJointAnglesClient.SendJointAngles(cmd_MyCobotJointAnglesClient, rb_MyCobotJointAnglesClient)
    if ost_MyCobotJointAnglesClient = 0u || sub_MyCobotJointAnglesClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MyCobotGripperPumpClient = MyCobotGripperPumpClient(client)
    let cmd_MyCobotGripperPumpClient = MyCobotGripperIoCmd.Sample()
    let bad_MyCobotGripperPumpClient = { cmd_MyCobotGripperPumpClient with GripperStateCode = 7 }
    let w24_MyCobotGripperPumpClient = Array.zeroCreate<byte> 24
    let rb_MyCobotGripperPumpClient = Array.zeroCreate<byte> 32
    if bad_MyCobotGripperPumpClient.Validate() || bad_MyCobotGripperPumpClient.Encode(w24_MyCobotGripperPumpClient) >= 0 then failwith "bad_val"
    let (bst_MyCobotGripperPumpClient, _) = sub_MyCobotGripperPumpClient.ControlGripperAndPump(bad_MyCobotGripperPumpClient, rb_MyCobotGripperPumpClient)
    if bst_MyCobotGripperPumpClient <> 22u || sub_MyCobotGripperPumpClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MyCobotGripperPumpClient.Validate()) || cmd_MyCobotGripperPumpClient.Encode(w24_MyCobotGripperPumpClient) <> 24 then failwith "cmd_enc"
    match MyCobotGripperIoCmd.Decode(w24_MyCobotGripperPumpClient) with
    | Some d when d.GripperStateCode = cmd_MyCobotGripperPumpClient.GripperStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (MyCobotGripperIoCmd.Decode(w24_MyCobotGripperPumpClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MyCobotGripperPumpClient.[0] <- w24_MyCobotGripperPumpClient.[0] ^^^ 0xffuy
    if (MyCobotGripperIoCmd.Decode(w24_MyCobotGripperPumpClient)).IsSome then failwith "magic24"
    let (ost_MyCobotGripperPumpClient, _) = sub_MyCobotGripperPumpClient.ControlGripperAndPump(cmd_MyCobotGripperPumpClient, rb_MyCobotGripperPumpClient)
    if ost_MyCobotGripperPumpClient = 0u || sub_MyCobotGripperPumpClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_MyCobotStatusTelemetryClient = MyCobotStatusTelemetryClient(client)
    let cmd_MyCobotStatusTelemetryClient = MyCobotStatusTelemetry.Sample()
    let bad_MyCobotStatusTelemetryClient = { cmd_MyCobotStatusTelemetryClient with PowerStatusBit = 9 }
    let w24_MyCobotStatusTelemetryClient = Array.zeroCreate<byte> 24
    let rb_MyCobotStatusTelemetryClient = Array.zeroCreate<byte> 32
    if bad_MyCobotStatusTelemetryClient.Validate() || bad_MyCobotStatusTelemetryClient.Encode(w24_MyCobotStatusTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_MyCobotStatusTelemetryClient, _) = sub_MyCobotStatusTelemetryClient.DecodePumpAndServoState(bad_MyCobotStatusTelemetryClient, rb_MyCobotStatusTelemetryClient)
    if bst_MyCobotStatusTelemetryClient <> 22u || sub_MyCobotStatusTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_MyCobotStatusTelemetryClient.Validate()) || cmd_MyCobotStatusTelemetryClient.Encode(w24_MyCobotStatusTelemetryClient) <> 24 then failwith "cmd_enc"
    match MyCobotStatusTelemetry.Decode(w24_MyCobotStatusTelemetryClient) with
    | Some d when d.PowerStatusBit = cmd_MyCobotStatusTelemetryClient.PowerStatusBit -> ()
    | _ -> failwith "cmd_dec"
    if (MyCobotStatusTelemetry.Decode(w24_MyCobotStatusTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_MyCobotStatusTelemetryClient.[0] <- w24_MyCobotStatusTelemetryClient.[0] ^^^ 0xffuy
    if (MyCobotStatusTelemetry.Decode(w24_MyCobotStatusTelemetryClient)).IsSome then failwith "magic24"
    let (ost_MyCobotStatusTelemetryClient, _) = sub_MyCobotStatusTelemetryClient.DecodePumpAndServoState(cmd_MyCobotStatusTelemetryClient, rb_MyCobotStatusTelemetryClient)
    if ost_MyCobotStatusTelemetryClient = 0u || sub_MyCobotStatusTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = MyCobotAnglesSpeedCmd.Sample()
    let b3 = MyCobotStatusTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (MyCobotAnglesSpeedCmd.Decode(reasm.[0 .. 23]), MyCobotStatusTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ServoId = b1.ServoId && d3.PowerStatusBit = b3.PowerStatusBit -> ()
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
