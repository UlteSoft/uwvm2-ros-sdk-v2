// Complete kinova F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.FeedbackIdIdentifier <> expected.FeedbackIdIdentifier then failwith "FeedbackIdIdentifier"
        if actual.JitterComm <> expected.JitterComm then failwith "JitterComm"
        if actual.Voltage <> expected.Voltage then failwith "Voltage"
        if actual.TemperatureMotor <> expected.TemperatureMotor then failwith "TemperatureMotor"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 56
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
    let gbuf = Array.zeroCreate<byte> 65
    let wbuf = Array.zeroCreate<byte> 69
    let (st1, gw) = client.DecodeWire(73513993u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(73513993u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(73513993u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 7 || domainControlHz <> 1000 || KORTEX_SERVO_SINGLE_LEVEL <> 2 then failwith "dom_meta"
    if wireTypeCount <> 55 || officialRecordCount <> 55 || routeCount <> 11489 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/arm_joint_angles/feedback") then failwith "route"
    if not (hasNativeMethod "ethcomm.Ethernet_Communication_BroadcastSendPacket") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "kinova_classic") then failwith "ng"
    let sub_KortexBaseConfigClient = KortexBaseConfigClient(client)
    let cmd_KortexBaseConfigClient = KortexServoingModeCmd.Sample()
    let bad_KortexBaseConfigClient = { cmd_KortexBaseConfigClient with ServoingModeCode = 25 }
    let w24_KortexBaseConfigClient = Array.zeroCreate<byte> 24
    let rb_KortexBaseConfigClient = Array.zeroCreate<byte> 32
    if bad_KortexBaseConfigClient.Validate() || bad_KortexBaseConfigClient.Encode(w24_KortexBaseConfigClient) >= 0 then failwith "bad_val"
    let (bst_KortexBaseConfigClient, _) = sub_KortexBaseConfigClient.ConfigureServoingAndFaults(bad_KortexBaseConfigClient, rb_KortexBaseConfigClient)
    if bst_KortexBaseConfigClient <> 22u || sub_KortexBaseConfigClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KortexBaseConfigClient.Validate()) || cmd_KortexBaseConfigClient.Encode(w24_KortexBaseConfigClient) <> 24 then failwith "cmd_enc"
    match KortexServoingModeCmd.Decode(w24_KortexBaseConfigClient) with
    | Some d when d.ServoingModeCode = cmd_KortexBaseConfigClient.ServoingModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (KortexServoingModeCmd.Decode(w24_KortexBaseConfigClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KortexBaseConfigClient.[0] <- w24_KortexBaseConfigClient.[0] ^^^ 0xffuy
    if (KortexServoingModeCmd.Decode(w24_KortexBaseConfigClient)).IsSome then failwith "magic24"
    let (ost_KortexBaseConfigClient, _) = sub_KortexBaseConfigClient.ConfigureServoingAndFaults(cmd_KortexBaseConfigClient, rb_KortexBaseConfigClient)
    if ost_KortexBaseConfigClient = 0u || sub_KortexBaseConfigClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KortexBaseCyclicClient = KortexBaseCyclicClient(client)
    let cmd_KortexBaseCyclicClient = KortexCyclicActuatorCmd.Sample()
    let bad_KortexBaseCyclicClient = { cmd_KortexBaseCyclicClient with ActuatorIdx = 16 }
    let w24_KortexBaseCyclicClient = Array.zeroCreate<byte> 24
    let rb_KortexBaseCyclicClient = Array.zeroCreate<byte> 32
    if bad_KortexBaseCyclicClient.Validate() || bad_KortexBaseCyclicClient.Encode(w24_KortexBaseCyclicClient) >= 0 then failwith "bad_val"
    let (bst_KortexBaseCyclicClient, _) = sub_KortexBaseCyclicClient.RefreshCyclicActuatorCmd(bad_KortexBaseCyclicClient, rb_KortexBaseCyclicClient)
    if bst_KortexBaseCyclicClient <> 22u || sub_KortexBaseCyclicClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KortexBaseCyclicClient.Validate()) || cmd_KortexBaseCyclicClient.Encode(w24_KortexBaseCyclicClient) <> 24 then failwith "cmd_enc"
    match KortexCyclicActuatorCmd.Decode(w24_KortexBaseCyclicClient) with
    | Some d when d.ActuatorIdx = cmd_KortexBaseCyclicClient.ActuatorIdx -> ()
    | _ -> failwith "cmd_dec"
    if (KortexCyclicActuatorCmd.Decode(w24_KortexBaseCyclicClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KortexBaseCyclicClient.[0] <- w24_KortexBaseCyclicClient.[0] ^^^ 0xffuy
    if (KortexCyclicActuatorCmd.Decode(w24_KortexBaseCyclicClient)).IsSome then failwith "magic24"
    let (ost_KortexBaseCyclicClient, _) = sub_KortexBaseCyclicClient.RefreshCyclicActuatorCmd(cmd_KortexBaseCyclicClient, rb_KortexBaseCyclicClient)
    if ost_KortexBaseCyclicClient = 0u || sub_KortexBaseCyclicClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KortexGripperClient = KortexGripperClient(client)
    let cmd_KortexGripperClient = KortexGripperFingerCmd.Sample()
    let bad_KortexGripperClient = { cmd_KortexGripperClient with GripperModeCode = 18 }
    let w24_KortexGripperClient = Array.zeroCreate<byte> 24
    let rb_KortexGripperClient = Array.zeroCreate<byte> 32
    if bad_KortexGripperClient.Validate() || bad_KortexGripperClient.Encode(w24_KortexGripperClient) >= 0 then failwith "bad_val"
    let (bst_KortexGripperClient, _) = sub_KortexGripperClient.SendGripperCommand(bad_KortexGripperClient, rb_KortexGripperClient)
    if bst_KortexGripperClient <> 22u || sub_KortexGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KortexGripperClient.Validate()) || cmd_KortexGripperClient.Encode(w24_KortexGripperClient) <> 24 then failwith "cmd_enc"
    match KortexGripperFingerCmd.Decode(w24_KortexGripperClient) with
    | Some d when d.GripperModeCode = cmd_KortexGripperClient.GripperModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (KortexGripperFingerCmd.Decode(w24_KortexGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KortexGripperClient.[0] <- w24_KortexGripperClient.[0] ^^^ 0xffuy
    if (KortexGripperFingerCmd.Decode(w24_KortexGripperClient)).IsSome then failwith "magic24"
    let (ost_KortexGripperClient, _) = sub_KortexGripperClient.SendGripperCommand(cmd_KortexGripperClient, rb_KortexGripperClient)
    if ost_KortexGripperClient = 0u || sub_KortexGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KortexFeedbackTelemetryClient = KortexFeedbackTelemetryClient(client)
    let cmd_KortexFeedbackTelemetryClient = KortexCyclicTelemetry.Sample()
    let bad_KortexFeedbackTelemetryClient = { cmd_KortexFeedbackTelemetryClient with ArmStateCode = 66 }
    let w24_KortexFeedbackTelemetryClient = Array.zeroCreate<byte> 24
    let rb_KortexFeedbackTelemetryClient = Array.zeroCreate<byte> 32
    if bad_KortexFeedbackTelemetryClient.Validate() || bad_KortexFeedbackTelemetryClient.Encode(w24_KortexFeedbackTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_KortexFeedbackTelemetryClient, _) = sub_KortexFeedbackTelemetryClient.DecodeActuatorCyclicFeedback(bad_KortexFeedbackTelemetryClient, rb_KortexFeedbackTelemetryClient)
    if bst_KortexFeedbackTelemetryClient <> 22u || sub_KortexFeedbackTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KortexFeedbackTelemetryClient.Validate()) || cmd_KortexFeedbackTelemetryClient.Encode(w24_KortexFeedbackTelemetryClient) <> 24 then failwith "cmd_enc"
    match KortexCyclicTelemetry.Decode(w24_KortexFeedbackTelemetryClient) with
    | Some d when d.ArmStateCode = cmd_KortexFeedbackTelemetryClient.ArmStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (KortexCyclicTelemetry.Decode(w24_KortexFeedbackTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KortexFeedbackTelemetryClient.[0] <- w24_KortexFeedbackTelemetryClient.[0] ^^^ 0xffuy
    if (KortexCyclicTelemetry.Decode(w24_KortexFeedbackTelemetryClient)).IsSome then failwith "magic24"
    let (ost_KortexFeedbackTelemetryClient, _) = sub_KortexFeedbackTelemetryClient.DecodeActuatorCyclicFeedback(cmd_KortexFeedbackTelemetryClient, rb_KortexFeedbackTelemetryClient)
    if ost_KortexFeedbackTelemetryClient = 0u || sub_KortexFeedbackTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = KortexCyclicActuatorCmd.Sample()
    let b3 = KortexCyclicTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (KortexCyclicActuatorCmd.Decode(reasm.[0 .. 23]), KortexCyclicTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ActuatorIdx = b1.ActuatorIdx && d3.ArmStateCode = b3.ArmStateCode -> ()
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
