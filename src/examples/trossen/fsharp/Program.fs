// Complete trossen F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x77uy; 0x61uy; 0x69uy; 0x73uy; 0x74uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x29uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x77uy; 0x61uy; 0x69uy; 0x73uy; 0x74uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x29uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x00uy; 0x00uy; 0x00uy; 0x77uy; 0x61uy; 0x69uy; 0x73uy; 0x74uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x29uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Temps <> expected.Temps then failwith "Temps"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 36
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
    let gbuf = Array.zeroCreate<byte> 85
    let wbuf = Array.zeroCreate<byte> 85
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 200 || INTERBOTIX_OP_POSITION <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 19 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "interbotix_xs_msgs/JointTemps") then failwith "rec"
    if not (hasRoute "/trossen/read") then failwith "route"
    if not (hasNativeMethod "InterbotixManipulatorXS::start_robot") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "interbotix_xs_msgs") then failwith "ng"
    let sub_InterbotixModeConfigClient = InterbotixModeConfigClient(client)
    let cmd_InterbotixModeConfigClient = InterbotixOperatingModeCmd.Sample()
    let bad_InterbotixModeConfigClient = { cmd_InterbotixModeConfigClient with CmdTargetType = 19 }
    let w24_InterbotixModeConfigClient = Array.zeroCreate<byte> 24
    let rb_InterbotixModeConfigClient = Array.zeroCreate<byte> 32
    if bad_InterbotixModeConfigClient.Validate() || bad_InterbotixModeConfigClient.Encode(w24_InterbotixModeConfigClient) >= 0 then failwith "bad_val"
    let (bst_InterbotixModeConfigClient, _) = sub_InterbotixModeConfigClient.SetOperatingModeAndTorque(bad_InterbotixModeConfigClient, rb_InterbotixModeConfigClient)
    if bst_InterbotixModeConfigClient <> 22u || sub_InterbotixModeConfigClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_InterbotixModeConfigClient.Validate()) || cmd_InterbotixModeConfigClient.Encode(w24_InterbotixModeConfigClient) <> 24 then failwith "cmd_enc"
    match InterbotixOperatingModeCmd.Decode(w24_InterbotixModeConfigClient) with
    | Some d when d.CmdTargetType = cmd_InterbotixModeConfigClient.CmdTargetType -> ()
    | _ -> failwith "cmd_dec"
    if (InterbotixOperatingModeCmd.Decode(w24_InterbotixModeConfigClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_InterbotixModeConfigClient.[0] <- w24_InterbotixModeConfigClient.[0] ^^^ 0xffuy
    if (InterbotixOperatingModeCmd.Decode(w24_InterbotixModeConfigClient)).IsSome then failwith "magic24"
    let (ost_InterbotixModeConfigClient, _) = sub_InterbotixModeConfigClient.SetOperatingModeAndTorque(cmd_InterbotixModeConfigClient, rb_InterbotixModeConfigClient)
    if ost_InterbotixModeConfigClient = 0u || sub_InterbotixModeConfigClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_InterbotixJointGroupClient = InterbotixJointGroupClient(client)
    let cmd_InterbotixJointGroupClient = InterbotixJointGroupCmd.Sample()
    let bad_InterbotixJointGroupClient = { cmd_InterbotixJointGroupClient with GroupIdx = 18 }
    let w24_InterbotixJointGroupClient = Array.zeroCreate<byte> 24
    let rb_InterbotixJointGroupClient = Array.zeroCreate<byte> 32
    if bad_InterbotixJointGroupClient.Validate() || bad_InterbotixJointGroupClient.Encode(w24_InterbotixJointGroupClient) >= 0 then failwith "bad_val"
    let (bst_InterbotixJointGroupClient, _) = sub_InterbotixJointGroupClient.PublishJointGroupCommand(bad_InterbotixJointGroupClient, rb_InterbotixJointGroupClient)
    if bst_InterbotixJointGroupClient <> 22u || sub_InterbotixJointGroupClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_InterbotixJointGroupClient.Validate()) || cmd_InterbotixJointGroupClient.Encode(w24_InterbotixJointGroupClient) <> 24 then failwith "cmd_enc"
    match InterbotixJointGroupCmd.Decode(w24_InterbotixJointGroupClient) with
    | Some d when d.GroupIdx = cmd_InterbotixJointGroupClient.GroupIdx -> ()
    | _ -> failwith "cmd_dec"
    if (InterbotixJointGroupCmd.Decode(w24_InterbotixJointGroupClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_InterbotixJointGroupClient.[0] <- w24_InterbotixJointGroupClient.[0] ^^^ 0xffuy
    if (InterbotixJointGroupCmd.Decode(w24_InterbotixJointGroupClient)).IsSome then failwith "magic24"
    let (ost_InterbotixJointGroupClient, _) = sub_InterbotixJointGroupClient.PublishJointGroupCommand(cmd_InterbotixJointGroupClient, rb_InterbotixJointGroupClient)
    if ost_InterbotixJointGroupClient = 0u || sub_InterbotixJointGroupClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_InterbotixGripperPwmClient = InterbotixGripperPwmClient(client)
    let cmd_InterbotixGripperPwmClient = InterbotixGripperPwmCmd.Sample()
    let bad_InterbotixGripperPwmClient = { cmd_InterbotixGripperPwmClient with GripperModeCode = 20 }
    let w24_InterbotixGripperPwmClient = Array.zeroCreate<byte> 24
    let rb_InterbotixGripperPwmClient = Array.zeroCreate<byte> 32
    if bad_InterbotixGripperPwmClient.Validate() || bad_InterbotixGripperPwmClient.Encode(w24_InterbotixGripperPwmClient) >= 0 then failwith "bad_val"
    let (bst_InterbotixGripperPwmClient, _) = sub_InterbotixGripperPwmClient.ActuateGripperPwm(bad_InterbotixGripperPwmClient, rb_InterbotixGripperPwmClient)
    if bst_InterbotixGripperPwmClient <> 22u || sub_InterbotixGripperPwmClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_InterbotixGripperPwmClient.Validate()) || cmd_InterbotixGripperPwmClient.Encode(w24_InterbotixGripperPwmClient) <> 24 then failwith "cmd_enc"
    match InterbotixGripperPwmCmd.Decode(w24_InterbotixGripperPwmClient) with
    | Some d when d.GripperModeCode = cmd_InterbotixGripperPwmClient.GripperModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (InterbotixGripperPwmCmd.Decode(w24_InterbotixGripperPwmClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_InterbotixGripperPwmClient.[0] <- w24_InterbotixGripperPwmClient.[0] ^^^ 0xffuy
    if (InterbotixGripperPwmCmd.Decode(w24_InterbotixGripperPwmClient)).IsSome then failwith "magic24"
    let (ost_InterbotixGripperPwmClient, _) = sub_InterbotixGripperPwmClient.ActuateGripperPwm(cmd_InterbotixGripperPwmClient, rb_InterbotixGripperPwmClient)
    if ost_InterbotixGripperPwmClient = 0u || sub_InterbotixGripperPwmClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_InterbotixArmTelemetryClient = InterbotixArmTelemetryClient(client)
    let cmd_InterbotixArmTelemetryClient = InterbotixArmTelemetry.Sample()
    let bad_InterbotixArmTelemetryClient = { cmd_InterbotixArmTelemetryClient with JointCount = 32 }
    let w24_InterbotixArmTelemetryClient = Array.zeroCreate<byte> 24
    let rb_InterbotixArmTelemetryClient = Array.zeroCreate<byte> 32
    if bad_InterbotixArmTelemetryClient.Validate() || bad_InterbotixArmTelemetryClient.Encode(w24_InterbotixArmTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_InterbotixArmTelemetryClient, _) = sub_InterbotixArmTelemetryClient.ReadJointTempsAndLoads(bad_InterbotixArmTelemetryClient, rb_InterbotixArmTelemetryClient)
    if bst_InterbotixArmTelemetryClient <> 22u || sub_InterbotixArmTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_InterbotixArmTelemetryClient.Validate()) || cmd_InterbotixArmTelemetryClient.Encode(w24_InterbotixArmTelemetryClient) <> 24 then failwith "cmd_enc"
    match InterbotixArmTelemetry.Decode(w24_InterbotixArmTelemetryClient) with
    | Some d when d.JointCount = cmd_InterbotixArmTelemetryClient.JointCount -> ()
    | _ -> failwith "cmd_dec"
    if (InterbotixArmTelemetry.Decode(w24_InterbotixArmTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_InterbotixArmTelemetryClient.[0] <- w24_InterbotixArmTelemetryClient.[0] ^^^ 0xffuy
    if (InterbotixArmTelemetry.Decode(w24_InterbotixArmTelemetryClient)).IsSome then failwith "magic24"
    let (ost_InterbotixArmTelemetryClient, _) = sub_InterbotixArmTelemetryClient.ReadJointTempsAndLoads(cmd_InterbotixArmTelemetryClient, rb_InterbotixArmTelemetryClient)
    if ost_InterbotixArmTelemetryClient = 0u || sub_InterbotixArmTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = InterbotixJointGroupCmd.Sample()
    let b3 = InterbotixArmTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (InterbotixJointGroupCmd.Decode(reasm.[0 .. 23]), InterbotixArmTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.GroupIdx = b1.GroupIdx && d3.JointCount = b3.JointCount -> ()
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
