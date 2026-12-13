// Complete robotis F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x62uy; 0x61uy; 0x73uy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Bumper <> expected.Bumper then failwith "Bumper"
        if actual.LeftEncoder <> expected.LeftEncoder then failwith "LeftEncoder"
        if actual.RightEncoder <> expected.RightEncoder then failwith "RightEncoder"
        if actual.Battery <> expected.Battery then failwith "Battery"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 49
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
    let gbuf = Array.zeroCreate<byte> 112
    let wbuf = Array.zeroCreate<byte> 112
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 6 || domainControlHz <> 250 || DXL_TORQUE_DISABLE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "turtlebot3_msgs/SensorState") then failwith "rec"
    if not (hasRoute "/robotis/read") then failwith "route"
    if not (hasNativeMethod "PortHandler::openPort") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "dynamixel_sdk") then failwith "ng"
    let sub_DynamixelTorqueModeClient = DynamixelTorqueModeClient(client)
    let cmd_DynamixelTorqueModeClient = DynamixelOperatingModeCmd.Sample()
    let bad_DynamixelTorqueModeClient = { cmd_DynamixelTorqueModeClient with DxlMotorId = 300 }
    let w24_DynamixelTorqueModeClient = Array.zeroCreate<byte> 24
    let rb_DynamixelTorqueModeClient = Array.zeroCreate<byte> 32
    if bad_DynamixelTorqueModeClient.Validate() || bad_DynamixelTorqueModeClient.Encode(w24_DynamixelTorqueModeClient) >= 0 then failwith "bad_val"
    let (bst_DynamixelTorqueModeClient, _) = sub_DynamixelTorqueModeClient.SetOperatingModeAndTorque(bad_DynamixelTorqueModeClient, rb_DynamixelTorqueModeClient)
    if bst_DynamixelTorqueModeClient <> 22u || sub_DynamixelTorqueModeClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DynamixelTorqueModeClient.Validate()) || cmd_DynamixelTorqueModeClient.Encode(w24_DynamixelTorqueModeClient) <> 24 then failwith "cmd_enc"
    match DynamixelOperatingModeCmd.Decode(w24_DynamixelTorqueModeClient) with
    | Some d when d.DxlMotorId = cmd_DynamixelTorqueModeClient.DxlMotorId -> ()
    | _ -> failwith "cmd_dec"
    if (DynamixelOperatingModeCmd.Decode(w24_DynamixelTorqueModeClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DynamixelTorqueModeClient.[0] <- w24_DynamixelTorqueModeClient.[0] ^^^ 0xffuy
    if (DynamixelOperatingModeCmd.Decode(w24_DynamixelTorqueModeClient)).IsSome then failwith "magic24"
    let (ost_DynamixelTorqueModeClient, _) = sub_DynamixelTorqueModeClient.SetOperatingModeAndTorque(cmd_DynamixelTorqueModeClient, rb_DynamixelTorqueModeClient)
    if ost_DynamixelTorqueModeClient = 0u || sub_DynamixelTorqueModeClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DynamixelSyncWriteClient = DynamixelSyncWriteClient(client)
    let cmd_DynamixelSyncWriteClient = DynamixelSyncGoalCmd.Sample()
    let bad_DynamixelSyncWriteClient = { cmd_DynamixelSyncWriteClient with ServoCount = 64 }
    let w24_DynamixelSyncWriteClient = Array.zeroCreate<byte> 24
    let rb_DynamixelSyncWriteClient = Array.zeroCreate<byte> 32
    if bad_DynamixelSyncWriteClient.Validate() || bad_DynamixelSyncWriteClient.Encode(w24_DynamixelSyncWriteClient) >= 0 then failwith "bad_val"
    let (bst_DynamixelSyncWriteClient, _) = sub_DynamixelSyncWriteClient.GroupSyncWriteGoalPositions(bad_DynamixelSyncWriteClient, rb_DynamixelSyncWriteClient)
    if bst_DynamixelSyncWriteClient <> 22u || sub_DynamixelSyncWriteClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DynamixelSyncWriteClient.Validate()) || cmd_DynamixelSyncWriteClient.Encode(w24_DynamixelSyncWriteClient) <> 24 then failwith "cmd_enc"
    match DynamixelSyncGoalCmd.Decode(w24_DynamixelSyncWriteClient) with
    | Some d when d.ServoCount = cmd_DynamixelSyncWriteClient.ServoCount -> ()
    | _ -> failwith "cmd_dec"
    if (DynamixelSyncGoalCmd.Decode(w24_DynamixelSyncWriteClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DynamixelSyncWriteClient.[0] <- w24_DynamixelSyncWriteClient.[0] ^^^ 0xffuy
    if (DynamixelSyncGoalCmd.Decode(w24_DynamixelSyncWriteClient)).IsSome then failwith "magic24"
    let (ost_DynamixelSyncWriteClient, _) = sub_DynamixelSyncWriteClient.GroupSyncWriteGoalPositions(cmd_DynamixelSyncWriteClient, rb_DynamixelSyncWriteClient)
    if ost_DynamixelSyncWriteClient = 0u || sub_DynamixelSyncWriteClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DynamixelControlTableClient = DynamixelControlTableClient(client)
    let cmd_DynamixelControlTableClient = DynamixelRegisterIoCmd.Sample()
    let bad_DynamixelControlTableClient = { cmd_DynamixelControlTableClient with RegAddr = 4096 }
    let w24_DynamixelControlTableClient = Array.zeroCreate<byte> 24
    let rb_DynamixelControlTableClient = Array.zeroCreate<byte> 32
    if bad_DynamixelControlTableClient.Validate() || bad_DynamixelControlTableClient.Encode(w24_DynamixelControlTableClient) >= 0 then failwith "bad_val"
    let (bst_DynamixelControlTableClient, _) = sub_DynamixelControlTableClient.WriteControlTableRegister(bad_DynamixelControlTableClient, rb_DynamixelControlTableClient)
    if bst_DynamixelControlTableClient <> 22u || sub_DynamixelControlTableClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DynamixelControlTableClient.Validate()) || cmd_DynamixelControlTableClient.Encode(w24_DynamixelControlTableClient) <> 24 then failwith "cmd_enc"
    match DynamixelRegisterIoCmd.Decode(w24_DynamixelControlTableClient) with
    | Some d when d.RegAddr = cmd_DynamixelControlTableClient.RegAddr -> ()
    | _ -> failwith "cmd_dec"
    if (DynamixelRegisterIoCmd.Decode(w24_DynamixelControlTableClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DynamixelControlTableClient.[0] <- w24_DynamixelControlTableClient.[0] ^^^ 0xffuy
    if (DynamixelRegisterIoCmd.Decode(w24_DynamixelControlTableClient)).IsSome then failwith "magic24"
    let (ost_DynamixelControlTableClient, _) = sub_DynamixelControlTableClient.WriteControlTableRegister(cmd_DynamixelControlTableClient, rb_DynamixelControlTableClient)
    if ost_DynamixelControlTableClient = 0u || sub_DynamixelControlTableClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_DynamixelBusTelemetryClient = DynamixelBusTelemetryClient(client)
    let cmd_DynamixelBusTelemetryClient = DynamixelBusTelemetry.Sample()
    let bad_DynamixelBusTelemetryClient = { cmd_DynamixelBusTelemetryClient with BumperStateMask = 128 }
    let w24_DynamixelBusTelemetryClient = Array.zeroCreate<byte> 24
    let rb_DynamixelBusTelemetryClient = Array.zeroCreate<byte> 32
    if bad_DynamixelBusTelemetryClient.Validate() || bad_DynamixelBusTelemetryClient.Encode(w24_DynamixelBusTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_DynamixelBusTelemetryClient, _) = sub_DynamixelBusTelemetryClient.DecodeTurtleBot3SensorState(bad_DynamixelBusTelemetryClient, rb_DynamixelBusTelemetryClient)
    if bst_DynamixelBusTelemetryClient <> 22u || sub_DynamixelBusTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_DynamixelBusTelemetryClient.Validate()) || cmd_DynamixelBusTelemetryClient.Encode(w24_DynamixelBusTelemetryClient) <> 24 then failwith "cmd_enc"
    match DynamixelBusTelemetry.Decode(w24_DynamixelBusTelemetryClient) with
    | Some d when d.BumperStateMask = cmd_DynamixelBusTelemetryClient.BumperStateMask -> ()
    | _ -> failwith "cmd_dec"
    if (DynamixelBusTelemetry.Decode(w24_DynamixelBusTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_DynamixelBusTelemetryClient.[0] <- w24_DynamixelBusTelemetryClient.[0] ^^^ 0xffuy
    if (DynamixelBusTelemetry.Decode(w24_DynamixelBusTelemetryClient)).IsSome then failwith "magic24"
    let (ost_DynamixelBusTelemetryClient, _) = sub_DynamixelBusTelemetryClient.DecodeTurtleBot3SensorState(cmd_DynamixelBusTelemetryClient, rb_DynamixelBusTelemetryClient)
    if ost_DynamixelBusTelemetryClient = 0u || sub_DynamixelBusTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = DynamixelSyncGoalCmd.Sample()
    let b3 = DynamixelBusTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (DynamixelSyncGoalCmd.Decode(reasm.[0 .. 23]), DynamixelBusTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.ServoCount = b1.ServoCount && d3.BumperStateMask = b3.BumperStateMask -> ()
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
