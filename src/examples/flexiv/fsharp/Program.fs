// Complete flexiv F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Pin <> expected.Pin then failwith "Pin"
        if actual.State <> expected.State then failwith "State"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    checkObs [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x01uy |]
    let reenc = Array.zeroCreate<byte> 6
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
    let gbuf = Array.zeroCreate<byte> 89
    let wbuf = Array.zeroCreate<byte> 93
    let (st1, gw) = client.DecodeWire(120001644u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(120001644u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(120001644u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 7 || domainControlHz <> 1000 || FLEXIV_MODE_IDLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 80 || officialRecordCount <> 80 || routeCount <> 4915 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "action_msgs/msg/GoalInfo") then failwith "rec"
    if not (hasRoute "/dynamic_joint_states") then failwith "route"
    if not (hasNativeMethod "Gripper.getGripperStates") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "flexiv_rdk") then failwith "ng"
    let sub_FlexivModeLifecycleClient = FlexivModeLifecycleClient(client)
    let cmd_FlexivModeLifecycleClient = FlexivOperationalModeCmd.Sample()
    let bad_FlexivModeLifecycleClient = { cmd_FlexivModeLifecycleClient with RdkModeCode = 99 }
    let w24_FlexivModeLifecycleClient = Array.zeroCreate<byte> 24
    let rb_FlexivModeLifecycleClient = Array.zeroCreate<byte> 32
    if bad_FlexivModeLifecycleClient.Validate() || bad_FlexivModeLifecycleClient.Encode(w24_FlexivModeLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_FlexivModeLifecycleClient, _) = sub_FlexivModeLifecycleClient.EnableAndSetRdkMode(bad_FlexivModeLifecycleClient, rb_FlexivModeLifecycleClient)
    if bst_FlexivModeLifecycleClient <> 22u || sub_FlexivModeLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FlexivModeLifecycleClient.Validate()) || cmd_FlexivModeLifecycleClient.Encode(w24_FlexivModeLifecycleClient) <> 24 then failwith "cmd_enc"
    match FlexivOperationalModeCmd.Decode(w24_FlexivModeLifecycleClient) with
    | Some d when d.RdkModeCode = cmd_FlexivModeLifecycleClient.RdkModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (FlexivOperationalModeCmd.Decode(w24_FlexivModeLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FlexivModeLifecycleClient.[0] <- w24_FlexivModeLifecycleClient.[0] ^^^ 0xffuy
    if (FlexivOperationalModeCmd.Decode(w24_FlexivModeLifecycleClient)).IsSome then failwith "magic24"
    let (ost_FlexivModeLifecycleClient, _) = sub_FlexivModeLifecycleClient.EnableAndSetRdkMode(cmd_FlexivModeLifecycleClient, rb_FlexivModeLifecycleClient)
    if ost_FlexivModeLifecycleClient = 0u || sub_FlexivModeLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FlexivRtTorqueMotionClient = FlexivRtTorqueMotionClient(client)
    let cmd_FlexivRtTorqueMotionClient = FlexivRtJointTorqueCmd.Sample()
    let bad_FlexivRtTorqueMotionClient = { cmd_FlexivRtTorqueMotionClient with ControlModeCode = 18 }
    let w24_FlexivRtTorqueMotionClient = Array.zeroCreate<byte> 24
    let rb_FlexivRtTorqueMotionClient = Array.zeroCreate<byte> 32
    if bad_FlexivRtTorqueMotionClient.Validate() || bad_FlexivRtTorqueMotionClient.Encode(w24_FlexivRtTorqueMotionClient) >= 0 then failwith "bad_val"
    let (bst_FlexivRtTorqueMotionClient, _) = sub_FlexivRtTorqueMotionClient.StreamJointTorqueCommand(bad_FlexivRtTorqueMotionClient, rb_FlexivRtTorqueMotionClient)
    if bst_FlexivRtTorqueMotionClient <> 22u || sub_FlexivRtTorqueMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FlexivRtTorqueMotionClient.Validate()) || cmd_FlexivRtTorqueMotionClient.Encode(w24_FlexivRtTorqueMotionClient) <> 24 then failwith "cmd_enc"
    match FlexivRtJointTorqueCmd.Decode(w24_FlexivRtTorqueMotionClient) with
    | Some d when d.ControlModeCode = cmd_FlexivRtTorqueMotionClient.ControlModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (FlexivRtJointTorqueCmd.Decode(w24_FlexivRtTorqueMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FlexivRtTorqueMotionClient.[0] <- w24_FlexivRtTorqueMotionClient.[0] ^^^ 0xffuy
    if (FlexivRtJointTorqueCmd.Decode(w24_FlexivRtTorqueMotionClient)).IsSome then failwith "magic24"
    let (ost_FlexivRtTorqueMotionClient, _) = sub_FlexivRtTorqueMotionClient.StreamJointTorqueCommand(cmd_FlexivRtTorqueMotionClient, rb_FlexivRtTorqueMotionClient)
    if ost_FlexivRtTorqueMotionClient = 0u || sub_FlexivRtTorqueMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FlexivCartesianGripperClient = FlexivCartesianGripperClient(client)
    let cmd_FlexivCartesianGripperClient = FlexivCartesianImpedanceCmd.Sample()
    let bad_FlexivCartesianGripperClient = { cmd_FlexivCartesianGripperClient with GripperOpCode = 19 }
    let w24_FlexivCartesianGripperClient = Array.zeroCreate<byte> 24
    let rb_FlexivCartesianGripperClient = Array.zeroCreate<byte> 32
    if bad_FlexivCartesianGripperClient.Validate() || bad_FlexivCartesianGripperClient.Encode(w24_FlexivCartesianGripperClient) >= 0 then failwith "bad_val"
    let (bst_FlexivCartesianGripperClient, _) = sub_FlexivCartesianGripperClient.SetCartesianStiffnessAndGripper(bad_FlexivCartesianGripperClient, rb_FlexivCartesianGripperClient)
    if bst_FlexivCartesianGripperClient <> 22u || sub_FlexivCartesianGripperClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FlexivCartesianGripperClient.Validate()) || cmd_FlexivCartesianGripperClient.Encode(w24_FlexivCartesianGripperClient) <> 24 then failwith "cmd_enc"
    match FlexivCartesianImpedanceCmd.Decode(w24_FlexivCartesianGripperClient) with
    | Some d when d.GripperOpCode = cmd_FlexivCartesianGripperClient.GripperOpCode -> ()
    | _ -> failwith "cmd_dec"
    if (FlexivCartesianImpedanceCmd.Decode(w24_FlexivCartesianGripperClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FlexivCartesianGripperClient.[0] <- w24_FlexivCartesianGripperClient.[0] ^^^ 0xffuy
    if (FlexivCartesianImpedanceCmd.Decode(w24_FlexivCartesianGripperClient)).IsSome then failwith "magic24"
    let (ost_FlexivCartesianGripperClient, _) = sub_FlexivCartesianGripperClient.SetCartesianStiffnessAndGripper(cmd_FlexivCartesianGripperClient, rb_FlexivCartesianGripperClient)
    if ost_FlexivCartesianGripperClient = 0u || sub_FlexivCartesianGripperClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FlexivRobotStatesClient = FlexivRobotStatesClient(client)
    let cmd_FlexivRobotStatesClient = FlexivRobotStatesTelemetry.Sample()
    let bad_FlexivRobotStatesClient = { cmd_FlexivRobotStatesClient with RdkModeCode = 99 }
    let w24_FlexivRobotStatesClient = Array.zeroCreate<byte> 24
    let rb_FlexivRobotStatesClient = Array.zeroCreate<byte> 32
    if bad_FlexivRobotStatesClient.Validate() || bad_FlexivRobotStatesClient.Encode(w24_FlexivRobotStatesClient) >= 0 then failwith "bad_val"
    let (bst_FlexivRobotStatesClient, _) = sub_FlexivRobotStatesClient.DecodeRobotStatesAndDigitalIo(bad_FlexivRobotStatesClient, rb_FlexivRobotStatesClient)
    if bst_FlexivRobotStatesClient <> 22u || sub_FlexivRobotStatesClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FlexivRobotStatesClient.Validate()) || cmd_FlexivRobotStatesClient.Encode(w24_FlexivRobotStatesClient) <> 24 then failwith "cmd_enc"
    match FlexivRobotStatesTelemetry.Decode(w24_FlexivRobotStatesClient) with
    | Some d when d.RdkModeCode = cmd_FlexivRobotStatesClient.RdkModeCode -> ()
    | _ -> failwith "cmd_dec"
    if (FlexivRobotStatesTelemetry.Decode(w24_FlexivRobotStatesClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FlexivRobotStatesClient.[0] <- w24_FlexivRobotStatesClient.[0] ^^^ 0xffuy
    if (FlexivRobotStatesTelemetry.Decode(w24_FlexivRobotStatesClient)).IsSome then failwith "magic24"
    let (ost_FlexivRobotStatesClient, _) = sub_FlexivRobotStatesClient.DecodeRobotStatesAndDigitalIo(cmd_FlexivRobotStatesClient, rb_FlexivRobotStatesClient)
    if ost_FlexivRobotStatesClient = 0u || sub_FlexivRobotStatesClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = FlexivRtJointTorqueCmd.Sample()
    let b3 = FlexivRobotStatesTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (FlexivRtJointTorqueCmd.Decode(reasm.[0 .. 23]), FlexivRobotStatesTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ControlModeCode = b1.ControlModeCode && d3.RdkModeCode = b3.RdkModeCode -> ()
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
