// Complete fourier F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x6fuy; 0x6buy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Timestamp <> expected.Timestamp then failwith "Timestamp"
        if actual.Q <> expected.Q then failwith "Q"
        if actual.QDot <> expected.QDot then failwith "QDot"
        if actual.LfTouch <> expected.LfTouch then failwith "LfTouch"
        if actual.RfTouch <> expected.RfTouch then failwith "RfTouch"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 196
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
    let gbuf = Array.zeroCreate<byte> 308
    let wbuf = Array.zeroCreate<byte> 318
    let (st1, gw) = client.DecodeWire(55612778u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(55612778u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(55612778u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 32 || domainControlHz <> 500 || FOURIER_FSM_PASSIVE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 45 || officialRecordCount <> 45 || routeCount <> 7172 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "fourier_aurora/msg/AuroraState") then failwith "rec"
    if not (hasRoute "/aurora_state") then failwith "route"
    if not (hasNativeMethod "AuroraClient::Init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "fourier_aurora") then failwith "ng"
    let sub_FourierFsmLifecycleClient = FourierFsmLifecycleClient(client)
    let cmd_FourierFsmLifecycleClient = FourierFsmStateCmd.Sample()
    let bad_FourierFsmLifecycleClient = { cmd_FourierFsmLifecycleClient with FsmStateCode = 99 }
    let w24_FourierFsmLifecycleClient = Array.zeroCreate<byte> 24
    let rb_FourierFsmLifecycleClient = Array.zeroCreate<byte> 32
    if bad_FourierFsmLifecycleClient.Validate() || bad_FourierFsmLifecycleClient.Encode(w24_FourierFsmLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_FourierFsmLifecycleClient, _) = sub_FourierFsmLifecycleClient.SetAuroraFsmState(bad_FourierFsmLifecycleClient, rb_FourierFsmLifecycleClient)
    if bst_FourierFsmLifecycleClient <> 22u || sub_FourierFsmLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FourierFsmLifecycleClient.Validate()) || cmd_FourierFsmLifecycleClient.Encode(w24_FourierFsmLifecycleClient) <> 24 then failwith "cmd_enc"
    match FourierFsmStateCmd.Decode(w24_FourierFsmLifecycleClient) with
    | Some d when d.FsmStateCode = cmd_FourierFsmLifecycleClient.FsmStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (FourierFsmStateCmd.Decode(w24_FourierFsmLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FourierFsmLifecycleClient.[0] <- w24_FourierFsmLifecycleClient.[0] ^^^ 0xffuy
    if (FourierFsmStateCmd.Decode(w24_FourierFsmLifecycleClient)).IsSome then failwith "magic24"
    let (ost_FourierFsmLifecycleClient, _) = sub_FourierFsmLifecycleClient.SetAuroraFsmState(cmd_FourierFsmLifecycleClient, rb_FourierFsmLifecycleClient)
    if ost_FourierFsmLifecycleClient = 0u || sub_FourierFsmLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FourierWholeBodyPdClient = FourierWholeBodyPdClient(client)
    let cmd_FourierWholeBodyPdClient = FourierWholeBodyPdCmd.Sample()
    let bad_FourierWholeBodyPdClient = { cmd_FourierWholeBodyPdClient with BodySegmentCode = 18 }
    let w24_FourierWholeBodyPdClient = Array.zeroCreate<byte> 24
    let rb_FourierWholeBodyPdClient = Array.zeroCreate<byte> 32
    if bad_FourierWholeBodyPdClient.Validate() || bad_FourierWholeBodyPdClient.Encode(w24_FourierWholeBodyPdClient) >= 0 then failwith "bad_val"
    let (bst_FourierWholeBodyPdClient, _) = sub_FourierWholeBodyPdClient.SetJointPdCommand(bad_FourierWholeBodyPdClient, rb_FourierWholeBodyPdClient)
    if bst_FourierWholeBodyPdClient <> 22u || sub_FourierWholeBodyPdClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FourierWholeBodyPdClient.Validate()) || cmd_FourierWholeBodyPdClient.Encode(w24_FourierWholeBodyPdClient) <> 24 then failwith "cmd_enc"
    match FourierWholeBodyPdCmd.Decode(w24_FourierWholeBodyPdClient) with
    | Some d when d.BodySegmentCode = cmd_FourierWholeBodyPdClient.BodySegmentCode -> ()
    | _ -> failwith "cmd_dec"
    if (FourierWholeBodyPdCmd.Decode(w24_FourierWholeBodyPdClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FourierWholeBodyPdClient.[0] <- w24_FourierWholeBodyPdClient.[0] ^^^ 0xffuy
    if (FourierWholeBodyPdCmd.Decode(w24_FourierWholeBodyPdClient)).IsSome then failwith "magic24"
    let (ost_FourierWholeBodyPdClient, _) = sub_FourierWholeBodyPdClient.SetJointPdCommand(cmd_FourierWholeBodyPdClient, rb_FourierWholeBodyPdClient)
    if ost_FourierWholeBodyPdClient = 0u || sub_FourierWholeBodyPdClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FourierDexHandClient = FourierDexHandClient(client)
    let cmd_FourierDexHandClient = FourierDexHandCmd.Sample()
    let bad_FourierDexHandClient = { cmd_FourierDexHandClient with HandSideCode = 6 }
    let w24_FourierDexHandClient = Array.zeroCreate<byte> 24
    let rb_FourierDexHandClient = Array.zeroCreate<byte> 32
    if bad_FourierDexHandClient.Validate() || bad_FourierDexHandClient.Encode(w24_FourierDexHandClient) >= 0 then failwith "bad_val"
    let (bst_FourierDexHandClient, _) = sub_FourierDexHandClient.SetDexHandFingers(bad_FourierDexHandClient, rb_FourierDexHandClient)
    if bst_FourierDexHandClient <> 22u || sub_FourierDexHandClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FourierDexHandClient.Validate()) || cmd_FourierDexHandClient.Encode(w24_FourierDexHandClient) <> 24 then failwith "cmd_enc"
    match FourierDexHandCmd.Decode(w24_FourierDexHandClient) with
    | Some d when d.HandSideCode = cmd_FourierDexHandClient.HandSideCode -> ()
    | _ -> failwith "cmd_dec"
    if (FourierDexHandCmd.Decode(w24_FourierDexHandClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FourierDexHandClient.[0] <- w24_FourierDexHandClient.[0] ^^^ 0xffuy
    if (FourierDexHandCmd.Decode(w24_FourierDexHandClient)).IsSome then failwith "magic24"
    let (ost_FourierDexHandClient, _) = sub_FourierDexHandClient.SetDexHandFingers(cmd_FourierDexHandClient, rb_FourierDexHandClient)
    if ost_FourierDexHandClient = 0u || sub_FourierDexHandClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_FourierAuroraTelemetryClient = FourierAuroraTelemetryClient(client)
    let cmd_FourierAuroraTelemetryClient = FourierAuroraTelemetry.Sample()
    let bad_FourierAuroraTelemetryClient = { cmd_FourierAuroraTelemetryClient with FsmStateCode = 88 }
    let w24_FourierAuroraTelemetryClient = Array.zeroCreate<byte> 24
    let rb_FourierAuroraTelemetryClient = Array.zeroCreate<byte> 32
    if bad_FourierAuroraTelemetryClient.Validate() || bad_FourierAuroraTelemetryClient.Encode(w24_FourierAuroraTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_FourierAuroraTelemetryClient, _) = sub_FourierAuroraTelemetryClient.DecodeAuroraState(bad_FourierAuroraTelemetryClient, rb_FourierAuroraTelemetryClient)
    if bst_FourierAuroraTelemetryClient <> 22u || sub_FourierAuroraTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_FourierAuroraTelemetryClient.Validate()) || cmd_FourierAuroraTelemetryClient.Encode(w24_FourierAuroraTelemetryClient) <> 24 then failwith "cmd_enc"
    match FourierAuroraTelemetry.Decode(w24_FourierAuroraTelemetryClient) with
    | Some d when d.FsmStateCode = cmd_FourierAuroraTelemetryClient.FsmStateCode -> ()
    | _ -> failwith "cmd_dec"
    if (FourierAuroraTelemetry.Decode(w24_FourierAuroraTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_FourierAuroraTelemetryClient.[0] <- w24_FourierAuroraTelemetryClient.[0] ^^^ 0xffuy
    if (FourierAuroraTelemetry.Decode(w24_FourierAuroraTelemetryClient)).IsSome then failwith "magic24"
    let (ost_FourierAuroraTelemetryClient, _) = sub_FourierAuroraTelemetryClient.DecodeAuroraState(cmd_FourierAuroraTelemetryClient, rb_FourierAuroraTelemetryClient)
    if ost_FourierAuroraTelemetryClient = 0u || sub_FourierAuroraTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = FourierWholeBodyPdCmd.Sample()
    let b3 = FourierAuroraTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (FourierWholeBodyPdCmd.Decode(reasm.[0 .. 23]), FourierAuroraTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.BodySegmentCode = b1.BodySegmentCode && d3.FsmStateCode = b3.FsmStateCode -> ()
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
