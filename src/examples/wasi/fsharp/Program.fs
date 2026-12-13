// Complete wasi F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
module Program
open UwRosV2.PlatformObservation
open UwRosV2.PlatformRobot

let wsGuest = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsWire = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
let wsBad = [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]

let checkObs (frame: byte array) =
    let expected = sampleObservation ()
    match decodeObservation frame with
    | None -> failwith "decode"
    | Some actual ->
        if actual.FsFiletype <> expected.FsFiletype then failwith "FsFiletype"
        if actual.FsFlags <> expected.FsFlags then failwith "FsFlags"
        if actual.FsRightsBase <> expected.FsRightsBase then failwith "FsRightsBase"
        if actual.FsRightsInheriting <> expected.FsRightsInheriting then failwith "FsRightsInheriting"
    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"

[<EntryPoint>]
let main _ =
    checkObs sampleFrame
    let reenc = Array.zeroCreate<byte> 24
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
    let gbuf = Array.zeroCreate<byte> 88
    let wbuf = Array.zeroCreate<byte> 88
    let (st1, gw) = client.DecodeWire(1u, false, wsWire, gbuf)
    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"
    let (st2, ww) = client.EncodeWire(1u, false, gbuf.[0 .. gw - 1], wbuf)
    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"
    let (st3, _) = client.DecodeWire(1u, false, wsBad, gbuf)
    if st3 = 0u then failwith "badWire"
    if domainDof <> 8 || domainControlHz <> 1000 || WASI_RIGHT_FD_READ <> 2 then failwith "dom_meta"
    if wireTypeCount <> 1 || officialRecordCount <> 18 || routeCount <> 3 then failwith "parity"
    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"
    if not (hasOfficialRecord "__wasi_fdstat_t") then failwith "rec"
    if not (hasRoute "/wasi/read") then failwith "route"
    if not (hasNativeMethod "wasi::args_get") || hasNativeMethod "__wros_nonexistent__" then failwith "nm"
    if not (hasNativeGroup "wasi_snapshot_preview1") then failwith "ng"
    let sub_WasiCapabilityGrantClient = WasiCapabilityGrantClient(client)
    let cmd_WasiCapabilityGrantClient = WasiRightsModeCmd.Sample()
    let bad_WasiCapabilityGrantClient = { cmd_WasiCapabilityGrantClient with FdNum = 99999 }
    let w24_WasiCapabilityGrantClient = Array.zeroCreate<byte> 24
    let rb_WasiCapabilityGrantClient = Array.zeroCreate<byte> 32
    if bad_WasiCapabilityGrantClient.Validate() || bad_WasiCapabilityGrantClient.Encode(w24_WasiCapabilityGrantClient) >= 0 then failwith "bad_val"
    let (bst_WasiCapabilityGrantClient, _) = sub_WasiCapabilityGrantClient.VerifyPreopenFdStat(bad_WasiCapabilityGrantClient, rb_WasiCapabilityGrantClient)
    if bst_WasiCapabilityGrantClient <> 22u || sub_WasiCapabilityGrantClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WasiCapabilityGrantClient.Validate()) || cmd_WasiCapabilityGrantClient.Encode(w24_WasiCapabilityGrantClient) <> 24 then failwith "cmd_enc"
    match WasiRightsModeCmd.Decode(w24_WasiCapabilityGrantClient) with
    | Some d when d.FdNum = cmd_WasiCapabilityGrantClient.FdNum -> ()
    | _ -> failwith "cmd_dec"
    if (WasiRightsModeCmd.Decode(w24_WasiCapabilityGrantClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WasiCapabilityGrantClient.[0] <- w24_WasiCapabilityGrantClient.[0] ^^^ 0xffuy
    if (WasiRightsModeCmd.Decode(w24_WasiCapabilityGrantClient)).IsSome then failwith "magic24"
    let (ost_WasiCapabilityGrantClient, _) = sub_WasiCapabilityGrantClient.VerifyPreopenFdStat(cmd_WasiCapabilityGrantClient, rb_WasiCapabilityGrantClient)
    if ost_WasiCapabilityGrantClient = 0u || sub_WasiCapabilityGrantClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WasiDescriptorIoClient = WasiDescriptorIoClient(client)
    let cmd_WasiDescriptorIoClient = WasiFdReadWriteCmd.Sample()
    let bad_WasiDescriptorIoClient = { cmd_WasiDescriptorIoClient with FdNum = 99999 }
    let w24_WasiDescriptorIoClient = Array.zeroCreate<byte> 24
    let rb_WasiDescriptorIoClient = Array.zeroCreate<byte> 32
    if bad_WasiDescriptorIoClient.Validate() || bad_WasiDescriptorIoClient.Encode(w24_WasiDescriptorIoClient) >= 0 then failwith "bad_val"
    let (bst_WasiDescriptorIoClient, _) = sub_WasiDescriptorIoClient.ExecuteBoundedFdIo(bad_WasiDescriptorIoClient, rb_WasiDescriptorIoClient)
    if bst_WasiDescriptorIoClient <> 22u || sub_WasiDescriptorIoClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WasiDescriptorIoClient.Validate()) || cmd_WasiDescriptorIoClient.Encode(w24_WasiDescriptorIoClient) <> 24 then failwith "cmd_enc"
    match WasiFdReadWriteCmd.Decode(w24_WasiDescriptorIoClient) with
    | Some d when d.FdNum = cmd_WasiDescriptorIoClient.FdNum -> ()
    | _ -> failwith "cmd_dec"
    if (WasiFdReadWriteCmd.Decode(w24_WasiDescriptorIoClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WasiDescriptorIoClient.[0] <- w24_WasiDescriptorIoClient.[0] ^^^ 0xffuy
    if (WasiFdReadWriteCmd.Decode(w24_WasiDescriptorIoClient)).IsSome then failwith "magic24"
    let (ost_WasiDescriptorIoClient, _) = sub_WasiDescriptorIoClient.ExecuteBoundedFdIo(cmd_WasiDescriptorIoClient, rb_WasiDescriptorIoClient)
    if ost_WasiDescriptorIoClient = 0u || sub_WasiDescriptorIoClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WasiClockPollClient = WasiClockPollClient(client)
    let cmd_WasiClockPollClient = WasiClockPollSubCmd.Sample()
    let bad_WasiClockPollClient = { cmd_WasiClockPollClient with ClockId = 20 }
    let w24_WasiClockPollClient = Array.zeroCreate<byte> 24
    let rb_WasiClockPollClient = Array.zeroCreate<byte> 32
    if bad_WasiClockPollClient.Validate() || bad_WasiClockPollClient.Encode(w24_WasiClockPollClient) >= 0 then failwith "bad_val"
    let (bst_WasiClockPollClient, _) = sub_WasiClockPollClient.SampleClockAndPoll(bad_WasiClockPollClient, rb_WasiClockPollClient)
    if bst_WasiClockPollClient <> 22u || sub_WasiClockPollClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WasiClockPollClient.Validate()) || cmd_WasiClockPollClient.Encode(w24_WasiClockPollClient) <> 24 then failwith "cmd_enc"
    match WasiClockPollSubCmd.Decode(w24_WasiClockPollClient) with
    | Some d when d.ClockId = cmd_WasiClockPollClient.ClockId -> ()
    | _ -> failwith "cmd_dec"
    if (WasiClockPollSubCmd.Decode(w24_WasiClockPollClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WasiClockPollClient.[0] <- w24_WasiClockPollClient.[0] ^^^ 0xffuy
    if (WasiClockPollSubCmd.Decode(w24_WasiClockPollClient)).IsSome then failwith "magic24"
    let (ost_WasiClockPollClient, _) = sub_WasiClockPollClient.SampleClockAndPoll(cmd_WasiClockPollClient, rb_WasiClockPollClient)
    if ost_WasiClockPollClient = 0u || sub_WasiClockPollClient.NextSeq <> 2UL then failwith "sub_ok"
    let sub_WasiFdStatTelemetryClient = WasiFdStatTelemetryClient(client)
    let cmd_WasiFdStatTelemetryClient = WasiFdStatTelemetry.Sample()
    let bad_WasiFdStatTelemetryClient = { cmd_WasiFdStatTelemetryClient with FsFiletypeCode = 44 }
    let w24_WasiFdStatTelemetryClient = Array.zeroCreate<byte> 24
    let rb_WasiFdStatTelemetryClient = Array.zeroCreate<byte> 32
    if bad_WasiFdStatTelemetryClient.Validate() || bad_WasiFdStatTelemetryClient.Encode(w24_WasiFdStatTelemetryClient) >= 0 then failwith "bad_val"
    let (bst_WasiFdStatTelemetryClient, _) = sub_WasiFdStatTelemetryClient.DecodeFdStatStruct(bad_WasiFdStatTelemetryClient, rb_WasiFdStatTelemetryClient)
    if bst_WasiFdStatTelemetryClient <> 22u || sub_WasiFdStatTelemetryClient.NextSeq <> 1UL then failwith "sub_bad"
    if not (cmd_WasiFdStatTelemetryClient.Validate()) || cmd_WasiFdStatTelemetryClient.Encode(w24_WasiFdStatTelemetryClient) <> 24 then failwith "cmd_enc"
    match WasiFdStatTelemetry.Decode(w24_WasiFdStatTelemetryClient) with
    | Some d when d.FsFiletypeCode = cmd_WasiFdStatTelemetryClient.FsFiletypeCode -> ()
    | _ -> failwith "cmd_dec"
    if (WasiFdStatTelemetry.Decode(w24_WasiFdStatTelemetryClient.[0 .. 22])).IsSome then failwith "trunc24"
    w24_WasiFdStatTelemetryClient.[0] <- w24_WasiFdStatTelemetryClient.[0] ^^^ 0xffuy
    if (WasiFdStatTelemetry.Decode(w24_WasiFdStatTelemetryClient)).IsSome then failwith "magic24"
    let (ost_WasiFdStatTelemetryClient, _) = sub_WasiFdStatTelemetryClient.DecodeFdStatStruct(cmd_WasiFdStatTelemetryClient, rb_WasiFdStatTelemetryClient)
    if ost_WasiFdStatTelemetryClient = 0u || sub_WasiFdStatTelemetryClient.NextSeq <> 2UL then failwith "sub_ok"
    let bw1 = Array.zeroCreate<byte> 24
    let bw3 = Array.zeroCreate<byte> 24
    let b1 = WasiFdReadWriteCmd.Sample()
    let b3 = WasiFdStatTelemetry.Sample()
    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"
    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"
    let ap0 = Array.zeroCreate<byte> 48
    let ap1 = Array.zeroCreate<byte> 48
    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"
    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"
    match (decodeAgpPage ap0, decodeAgpPage ap1) with
    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->
        let reasm = Array.append dp0.Payload dp1.Payload
        match (WasiFdReadWriteCmd.Decode(reasm.[0 .. 23]), WasiFdStatTelemetry.Decode(reasm.[24 .. 47])) with
        | (Some d1, Some d3) when d1.FdNum = b1.FdNum && d3.FsFiletypeCode = b3.FsFiletypeCode -> ()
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
