// Complete leju F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.Voltage <> expected.Voltage then failwith "Voltage"
        if actual.Current <> expected.Current then failwith "Current"
        if actual.Percentage <> expected.Percentage then failwith "Percentage"
        if actual.Temperatures <> expected.Temperatures then failwith "Temperatures"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 44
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
    let gbuf = Array.zeroCreate<byte> 108
    let wbuf = Array.zeroCreate<byte> 108
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 28 || domainControlHz <> 500 || KUAVO_PHASE_PASSIVE <> 0 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 17 || routeCount <> 6 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "kuavo_msgs/BatteryInfo") then failwith "rec"
    if not (hasRoute "/leju/read") then failwith "route"
    if not (hasNativeMethod "KuavoRobot::init") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "kuavo_msgs") then failwith "ng"
    let sub_KuavoPhaseLifecycleClient = KuavoPhaseLifecycleClient(client)
    let cmd_KuavoPhaseLifecycleClient = KuavoPhaseModeCmd.Sample()
    let bad_KuavoPhaseLifecycleClient = { cmd_KuavoPhaseLifecycleClient with GaitPhaseCode = 77 }
    let w24_KuavoPhaseLifecycleClient = Array.zeroCreate<byte> 24
    let rb_KuavoPhaseLifecycleClient = Array.zeroCreate<byte> 32
    if bad_KuavoPhaseLifecycleClient.Validate() || bad_KuavoPhaseLifecycleClient.Encode(w24_KuavoPhaseLifecycleClient) >= 0 then failwith "bad_val"
    let (bst_KuavoPhaseLifecycleClient, _) = sub_KuavoPhaseLifecycleClient.ChangeGaitPhaseAndArmMode(bad_KuavoPhaseLifecycleClient, rb_KuavoPhaseLifecycleClient)
    if bst_KuavoPhaseLifecycleClient <> 22u || sub_KuavoPhaseLifecycleClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KuavoPhaseLifecycleClient.Validate()) || cmd_KuavoPhaseLifecycleClient.Encode(w24_KuavoPhaseLifecycleClient) <> 24 then failwith "cmd_enc"
    match KuavoPhaseModeCmd.Decode(w24_KuavoPhaseLifecycleClient) with
    | Some d when d.GaitPhaseCode = cmd_KuavoPhaseLifecycleClient.GaitPhaseCode -> ()
    | _ -> failwith "cmd_dec"
    if (KuavoPhaseModeCmd.Decode(w24_KuavoPhaseLifecycleClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KuavoPhaseLifecycleClient.[0] <- w24_KuavoPhaseLifecycleClient.[0] ^^^ 0xffuy
    if (KuavoPhaseModeCmd.Decode(w24_KuavoPhaseLifecycleClient)).IsSome then failwith "magic24"
    let (ost_KuavoPhaseLifecycleClient, _) = sub_KuavoPhaseLifecycleClient.ChangeGaitPhaseAndArmMode(cmd_KuavoPhaseLifecycleClient, rb_KuavoPhaseLifecycleClient)
    if ost_KuavoPhaseLifecycleClient = 0u || sub_KuavoPhaseLifecycleClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KuavoWholeBodyMotionClient = KuavoWholeBodyMotionClient(client)
    let cmd_KuavoWholeBodyMotionClient = KuavoWholeBodyJointCmd.Sample()
    let bad_KuavoWholeBodyMotionClient = { cmd_KuavoWholeBodyMotionClient with JointSlotIdx = 64 }
    let w24_KuavoWholeBodyMotionClient = Array.zeroCreate<byte> 24
    let rb_KuavoWholeBodyMotionClient = Array.zeroCreate<byte> 32
    if bad_KuavoWholeBodyMotionClient.Validate() || bad_KuavoWholeBodyMotionClient.Encode(w24_KuavoWholeBodyMotionClient) >= 0 then failwith "bad_val"
    let (bst_KuavoWholeBodyMotionClient, _) = sub_KuavoWholeBodyMotionClient.PublishWholeBodyCmd(bad_KuavoWholeBodyMotionClient, rb_KuavoWholeBodyMotionClient)
    if bst_KuavoWholeBodyMotionClient <> 22u || sub_KuavoWholeBodyMotionClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KuavoWholeBodyMotionClient.Validate()) || cmd_KuavoWholeBodyMotionClient.Encode(w24_KuavoWholeBodyMotionClient) <> 24 then failwith "cmd_enc"
    match KuavoWholeBodyJointCmd.Decode(w24_KuavoWholeBodyMotionClient) with
    | Some d when d.JointSlotIdx = cmd_KuavoWholeBodyMotionClient.JointSlotIdx -> ()
    | _ -> failwith "cmd_dec"
    if (KuavoWholeBodyJointCmd.Decode(w24_KuavoWholeBodyMotionClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KuavoWholeBodyMotionClient.[0] <- w24_KuavoWholeBodyMotionClient.[0] ^^^ 0xffuy
    if (KuavoWholeBodyJointCmd.Decode(w24_KuavoWholeBodyMotionClient)).IsSome then failwith "magic24"
    let (ost_KuavoWholeBodyMotionClient, _) = sub_KuavoWholeBodyMotionClient.PublishWholeBodyCmd(cmd_KuavoWholeBodyMotionClient, rb_KuavoWholeBodyMotionClient)
    if ost_KuavoWholeBodyMotionClient = 0u || sub_KuavoWholeBodyMotionClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KuavoDexHandHeadClient = KuavoDexHandHeadClient(client)
    let cmd_KuavoDexHandHeadClient = KuavoDexHandHeadCmd.Sample()
    let bad_KuavoDexHandHeadClient = { cmd_KuavoDexHandHeadClient with HandSideCode = 6 }
    let w24_KuavoDexHandHeadClient = Array.zeroCreate<byte> 24
    let rb_KuavoDexHandHeadClient = Array.zeroCreate<byte> 32
    if bad_KuavoDexHandHeadClient.Validate() || bad_KuavoDexHandHeadClient.Encode(w24_KuavoDexHandHeadClient) >= 0 then failwith "bad_val"
    let (bst_KuavoDexHandHeadClient, _) = sub_KuavoDexHandHeadClient.ControlDexHandAndHead(bad_KuavoDexHandHeadClient, rb_KuavoDexHandHeadClient)
    if bst_KuavoDexHandHeadClient <> 22u || sub_KuavoDexHandHeadClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KuavoDexHandHeadClient.Validate()) || cmd_KuavoDexHandHeadClient.Encode(w24_KuavoDexHandHeadClient) <> 24 then failwith "cmd_enc"
    match KuavoDexHandHeadCmd.Decode(w24_KuavoDexHandHeadClient) with
    | Some d when d.HandSideCode = cmd_KuavoDexHandHeadClient.HandSideCode -> ()
    | _ -> failwith "cmd_dec"
    if (KuavoDexHandHeadCmd.Decode(w24_KuavoDexHandHeadClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KuavoDexHandHeadClient.[0] <- w24_KuavoDexHandHeadClient.[0] ^^^ 0xffuy
    if (KuavoDexHandHeadCmd.Decode(w24_KuavoDexHandHeadClient)).IsSome then failwith "magic24"
    let (ost_KuavoDexHandHeadClient, _) = sub_KuavoDexHandHeadClient.ControlDexHandAndHead(cmd_KuavoDexHandHeadClient, rb_KuavoDexHandHeadClient)
    if ost_KuavoDexHandHeadClient = 0u || sub_KuavoDexHandHeadClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_KuavoHumanoidTelemetryClient = KuavoHumanoidTelemetryClient(client)
    let cmd_KuavoHumanoidTelemetryClient = KuavoHumanoidTelemetry.Sample()
    let bad_KuavoHumanoidTelemetryClient = { cmd_KuavoHumanoidTelemetryClient with GaitPhaseCode = 99 }
    let w24_KuavoHumanoidTelemetryClient = Array.zeroCreate<byte> 24
    let rb_KuavoHumanoidTelemetryClient = Array.zeroCreate<byte> 32
    if bad_KuavoHumanoidTelemetryClient.Validate() || bad_KuavoHumanoidTelemetryClient.Encode(w24_KuavoHumanoidTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_KuavoHumanoidTelemetryClient, _) = sub_KuavoHumanoidTelemetryClient.ReadBatteryAndSensors(bad_KuavoHumanoidTelemetryClient, rb_KuavoHumanoidTelemetryClient)
    if bst_KuavoHumanoidTelemetryClient <> 22u || sub_KuavoHumanoidTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_KuavoHumanoidTelemetryClient.Validate()) || cmd_KuavoHumanoidTelemetryClient.Encode(w24_KuavoHumanoidTelemetryClient) <> 24 then failwith "cmd_enc"
    match KuavoHumanoidTelemetry.Decode(w24_KuavoHumanoidTelemetryClient) with
    | Some d when d.GaitPhaseCode = cmd_KuavoHumanoidTelemetryClient.GaitPhaseCode -> ()
    | _ -> failwith "cmd_dec"
    if (KuavoHumanoidTelemetry.Decode(w24_KuavoHumanoidTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_KuavoHumanoidTelemetryClient.[0] <- w24_KuavoHumanoidTelemetryClient.[0] ^^^ 0xffuy
    if (KuavoHumanoidTelemetry.Decode(w24_KuavoHumanoidTelemetryClient)).IsSome then failwith "magic24"
    let (ost_KuavoHumanoidTelemetryClient, _) = sub_KuavoHumanoidTelemetryClient.ReadBatteryAndSensors(cmd_KuavoHumanoidTelemetryClient, rb_KuavoHumanoidTelemetryClient)
    if ost_KuavoHumanoidTelemetryClient = 0u || sub_KuavoHumanoidTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = KuavoWholeBodyJointCmd.Sample()
    let b3 = KuavoHumanoidTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (KuavoWholeBodyJointCmd.Decode(reasm.[0 .. 23]), KuavoHumanoidTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.JointSlotIdx = b1.JointSlotIdx && d3.GaitPhaseCode = b3.GaitPhaseCode -> ()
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
