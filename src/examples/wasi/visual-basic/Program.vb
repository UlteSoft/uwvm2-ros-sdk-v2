' Complete wasi Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
Option Strict On
Imports System

Module Program
    Private ReadOnly WsGuest As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsWire As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsBad As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

    Private Function BytesEq(ByVal a As Byte(), ByVal alen As Integer, ByVal b As Byte()) As Boolean
        If alen <> b.Length Then Return False
        For i As Integer = 0 To alen - 1
            If a(i) <> b(i) Then Return False
        Next
        Return True
    End Function

    Private Function CheckObs(ByVal frame As Byte()) As Boolean
        Dim expected As VbObservationRecord = UwRosV2VbRobot.SampleObservation()
        Dim actual As VbObservationRecord = UwRosV2VbRobot.DecodeObservation(frame)
        If actual Is Nothing Then Return False
        Dim trunc(frame.Length - 2) As Byte
        Array.Copy(frame, 0, trunc, 0, trunc.Length)
        If UwRosV2VbRobot.DecodeObservation(trunc) IsNot Nothing Then Return False
        If actual.FsFiletype <> expected.FsFiletype Then Return False
        If actual.FsFlags <> expected.FsFlags Then Return False
        If actual.FsRightsBase <> expected.FsRightsBase Then Return False
        If actual.FsRightsInheriting <> expected.FsRightsInheriting Then Return False
        Return True
    End Function

    Public Function Main() As Integer
        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()
        If Not CheckObs(sf) Then Return 1
        Dim reenc(23) As Byte
        Dim rn As Integer = UwRosV2VbRobot.EncodeObservation(UwRosV2VbRobot.SampleObservation(), reenc)
        If rn <> sf.Length OrElse Not BytesEq(reenc, rn, sf) Then Return 3

        Dim payload As Byte() = New Byte() {17, 34, 51, 68}
        Dim env(11) As Byte
        If UwRosV2VbRobot.EncodeCommandEnvelope(42UL, payload, env) <> 12 Then Return 4
        Dim seq As ULong = 0UL
        Dim back As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeFeedbackEnvelope(env, seq, back) OrElse seq <> 42UL OrElse Not BytesEq(back, back.Length, payload) Then Return 5
        Dim shortEnv(6) As Byte
        If UwRosV2VbRobot.DecodeFeedbackEnvelope(shortEnv, seq, back) Then Return 6

        Dim client As New VbRobotClient(0UI, 0UL)
        If client.Version() <> UwRosV2VbRobot.DefaultVersion Then Return 7
        If client.Profile() <> UwRosV2VbRobot.DefaultProfileId Then Return 8
        Dim gbuf(87) As Byte
        Dim wbuf(87) As Byte
        Dim gw As Integer = 0
        Dim ww As Integer = 0
        If client.DecodeWire(1UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9
        Dim decSlice(gw - 1) As Byte
        Array.Copy(gbuf, 0, decSlice, 0, gw)
        If client.EncodeWire(1UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10
        If client.DecodeWire(1UI, False, WsBad, gbuf, gw) = 0UI Then Return 11
        If UwRosV2VbRobot.DomainDof <> 8 OrElse UwRosV2VbRobot.DomainControlHz <> 1000 OrElse UwRosV2VbRobot.WASI_RIGHT_FD_READ <> 2 Then Return 12
        If UwRosV2VbRobot.WireTypeCount <> 1 OrElse UwRosV2VbRobot.OfficialRecordCount <> 18 OrElse UwRosV2VbRobot.RouteCount <> 3 Then Return 13
        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14
        If Not UwRosV2VbRobot.HasOfficialRecord("__wasi_fdstat_t") Then Return 15
        If Not UwRosV2VbRobot.HasRoute("/wasi/read") Then Return 16
        If Not UwRosV2VbRobot.HasNativeMethod("wasi::args_get") OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17
        If Not UwRosV2VbRobot.HasNativeGroup("wasi_snapshot_preview1") Then Return 18
        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0
        Dim sub_WasiCapabilityGrantClient As New WasiCapabilityGrantClient(client)
        Dim cmd_WasiCapabilityGrantClient As WasiRightsModeCmd = WasiRightsModeCmd.Sample()
        Dim bad_WasiCapabilityGrantClient As WasiRightsModeCmd = WasiRightsModeCmd.Sample() : bad_WasiCapabilityGrantClient.FdNum = 99999
        If bad_WasiCapabilityGrantClient.Validate() OrElse bad_WasiCapabilityGrantClient.Encode(w24) >= 0 Then Return 19
        If sub_WasiCapabilityGrantClient.VerifyPreopenFdStat(bad_WasiCapabilityGrantClient, rb, rw) <> 22UI OrElse sub_WasiCapabilityGrantClient.NextSeq <> 1UL Then Return 20
        If Not cmd_WasiCapabilityGrantClient.Validate() OrElse cmd_WasiCapabilityGrantClient.Encode(w24) <> 24 Then Return 21
        Dim dec_WasiCapabilityGrantClient As WasiRightsModeCmd = WasiRightsModeCmd.Decode(w24)
        If dec_WasiCapabilityGrantClient Is Nothing OrElse dec_WasiCapabilityGrantClient.FdNum <> cmd_WasiCapabilityGrantClient.FdNum Then Return 22
        Array.Copy(w24, 0, t23, 0, 23)
        If WasiRightsModeCmd.Decode(t23) IsNot Nothing Then Return 23
        w24(0) = CByte(w24(0) Xor &HFF)
        If WasiRightsModeCmd.Decode(w24) IsNot Nothing Then Return 24
        If sub_WasiCapabilityGrantClient.VerifyPreopenFdStat(cmd_WasiCapabilityGrantClient, rb, rw) = 0UI OrElse sub_WasiCapabilityGrantClient.NextSeq <> 2UL Then Return 25
        Dim sub_WasiDescriptorIoClient As New WasiDescriptorIoClient(client)
        Dim cmd_WasiDescriptorIoClient As WasiFdReadWriteCmd = WasiFdReadWriteCmd.Sample()
        Dim bad_WasiDescriptorIoClient As WasiFdReadWriteCmd = WasiFdReadWriteCmd.Sample() : bad_WasiDescriptorIoClient.FdNum = 99999
        If bad_WasiDescriptorIoClient.Validate() OrElse bad_WasiDescriptorIoClient.Encode(w24) >= 0 Then Return 26
        If sub_WasiDescriptorIoClient.ExecuteBoundedFdIo(bad_WasiDescriptorIoClient, rb, rw) <> 22UI OrElse sub_WasiDescriptorIoClient.NextSeq <> 1UL Then Return 27
        If Not cmd_WasiDescriptorIoClient.Validate() OrElse cmd_WasiDescriptorIoClient.Encode(w24) <> 24 Then Return 28
        Dim dec_WasiDescriptorIoClient As WasiFdReadWriteCmd = WasiFdReadWriteCmd.Decode(w24)
        If dec_WasiDescriptorIoClient Is Nothing OrElse dec_WasiDescriptorIoClient.FdNum <> cmd_WasiDescriptorIoClient.FdNum Then Return 29
        Array.Copy(w24, 0, t23, 0, 23)
        If WasiFdReadWriteCmd.Decode(t23) IsNot Nothing Then Return 30
        w24(0) = CByte(w24(0) Xor &HFF)
        If WasiFdReadWriteCmd.Decode(w24) IsNot Nothing Then Return 31
        If sub_WasiDescriptorIoClient.ExecuteBoundedFdIo(cmd_WasiDescriptorIoClient, rb, rw) = 0UI OrElse sub_WasiDescriptorIoClient.NextSeq <> 2UL Then Return 32
        Dim sub_WasiClockPollClient As New WasiClockPollClient(client)
        Dim cmd_WasiClockPollClient As WasiClockPollSubCmd = WasiClockPollSubCmd.Sample()
        Dim bad_WasiClockPollClient As WasiClockPollSubCmd = WasiClockPollSubCmd.Sample() : bad_WasiClockPollClient.ClockId = 20
        If bad_WasiClockPollClient.Validate() OrElse bad_WasiClockPollClient.Encode(w24) >= 0 Then Return 33
        If sub_WasiClockPollClient.SampleClockAndPoll(bad_WasiClockPollClient, rb, rw) <> 22UI OrElse sub_WasiClockPollClient.NextSeq <> 1UL Then Return 34
        If Not cmd_WasiClockPollClient.Validate() OrElse cmd_WasiClockPollClient.Encode(w24) <> 24 Then Return 35
        Dim dec_WasiClockPollClient As WasiClockPollSubCmd = WasiClockPollSubCmd.Decode(w24)
        If dec_WasiClockPollClient Is Nothing OrElse dec_WasiClockPollClient.ClockId <> cmd_WasiClockPollClient.ClockId Then Return 36
        Array.Copy(w24, 0, t23, 0, 23)
        If WasiClockPollSubCmd.Decode(t23) IsNot Nothing Then Return 37
        w24(0) = CByte(w24(0) Xor &HFF)
        If WasiClockPollSubCmd.Decode(w24) IsNot Nothing Then Return 38
        If sub_WasiClockPollClient.SampleClockAndPoll(cmd_WasiClockPollClient, rb, rw) = 0UI OrElse sub_WasiClockPollClient.NextSeq <> 2UL Then Return 39
        Dim sub_WasiFdStatTelemetryClient As New WasiFdStatTelemetryClient(client)
        Dim cmd_WasiFdStatTelemetryClient As WasiFdStatTelemetry = WasiFdStatTelemetry.Sample()
        Dim bad_WasiFdStatTelemetryClient As WasiFdStatTelemetry = WasiFdStatTelemetry.Sample() : bad_WasiFdStatTelemetryClient.FsFiletypeCode = 44
        If bad_WasiFdStatTelemetryClient.Validate() OrElse bad_WasiFdStatTelemetryClient.Encode(w24) >= 0 Then Return 40
        If sub_WasiFdStatTelemetryClient.DecodeFdStatStruct(bad_WasiFdStatTelemetryClient, rb, rw) <> 22UI OrElse sub_WasiFdStatTelemetryClient.NextSeq <> 1UL Then Return 41
        If Not cmd_WasiFdStatTelemetryClient.Validate() OrElse cmd_WasiFdStatTelemetryClient.Encode(w24) <> 24 Then Return 42
        Dim dec_WasiFdStatTelemetryClient As WasiFdStatTelemetry = WasiFdStatTelemetry.Decode(w24)
        If dec_WasiFdStatTelemetryClient Is Nothing OrElse dec_WasiFdStatTelemetryClient.FsFiletypeCode <> cmd_WasiFdStatTelemetryClient.FsFiletypeCode Then Return 43
        Array.Copy(w24, 0, t23, 0, 23)
        If WasiFdStatTelemetry.Decode(t23) IsNot Nothing Then Return 44
        w24(0) = CByte(w24(0) Xor &HFF)
        If WasiFdStatTelemetry.Decode(w24) IsNot Nothing Then Return 45
        If sub_WasiFdStatTelemetryClient.DecodeFdStatStruct(cmd_WasiFdStatTelemetryClient, rb, rw) = 0UI OrElse sub_WasiFdStatTelemetryClient.NextSeq <> 2UL Then Return 46
        Dim b1 As WasiFdReadWriteCmd = WasiFdReadWriteCmd.Sample() : Dim b3 As WasiFdStatTelemetry = WasiFdStatTelemetry.Sample()
        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte
        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return 47
        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return 48
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return 49
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return 50
        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI
        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return 51
        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return 52
        Dim d1 As WasiFdReadWriteCmd = WasiFdReadWriteCmd.Decode(p0p) : Dim d3 As WasiFdStatTelemetry = WasiFdStatTelemetry.Decode(p1p)
        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.FdNum <> b1.FdNum OrElse d3.FsFiletypeCode <> b3.FsFiletypeCode Then Return 53
        Dim apShort(22) As Byte : Array.Copy(ap0, 0, apShort, 0, 23)
        If UwRosV2VbRobot.DecodeAgpPage(apShort, fl0, tl0, off0, p0p) Then Return 54
        ap0(0) = &H42
        If UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) Then Return 55
        If UwRosV2VbRobot.MujocoSubmitBytes <> 288 OrElse UwRosV2VbRobot.MujocoResultBytes <> 40 OrElse Not UwRosV2VbRobot.MujocoAdmitTargetMrad(500) OrElse UwRosV2VbRobot.MujocoAdmitTargetMrad(2000) Then Return 56
        If UwRosV2VbRobot.MujocoComputePdMilli(500, 100, 200) <> 780 OrElse UwRosV2VbRobot.MujocoComputePdMilli(-500, 100, 200) <> -1000 Then Return 57
        Dim mjBuf(287) As Byte
        If UwRosV2VbRobot.MujocoEncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf) >= 0 Then Return 58
        If UwRosV2VbRobot.MujocoEncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf) <> 288 OrElse mjBuf(262) <> &HE0 OrElse mjBuf(263) <> &H3F Then Return 59
        Dim mjR40(39) As Byte : mjR40(8) = 16 : mjR40(16) = 7
        Dim mjSt As ULong = 1UL, mjBl As ULong = 0UL, mjSq As ULong = 0UL
        If Not UwRosV2VbRobot.MujocoDecodeDriverResult(mjR40, mjSt, mjBl, mjSq) OrElse mjSt <> 0UL OrElse mjBl <> 16UL OrElse mjSq <> 7UL Then Return 60
        Return 0
    End Function
End Module
