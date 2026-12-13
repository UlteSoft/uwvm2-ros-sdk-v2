' Complete abb Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
Option Strict On
Imports System

Module Program
    Private ReadOnly WsGuest As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsWire As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsBad As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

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
        If actual.X <> expected.X Then Return False
        If actual.Y <> expected.Y Then Return False
        If actual.Z <> expected.Z Then Return False
        Return True
    End Function

    Public Function Main() As Integer
        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()
        If Not CheckObs(sf) Then Return 1
        Dim reenc(11) As Byte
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
        Dim gbuf(75) As Byte
        Dim wbuf(75) As Byte
        Dim gw As Integer = 0
        Dim ww As Integer = 0
        If client.DecodeWire(1UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9
        Dim decSlice(gw - 1) As Byte
        Array.Copy(gbuf, 0, decSlice, 0, gw)
        If client.EncodeWire(1UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10
        If client.DecodeWire(1UI, False, WsBad, gbuf, gw) = 0UI Then Return 11
        If UwRosV2VbRobot.DomainDof <> 6 OrElse UwRosV2VbRobot.DomainControlHz <> 250 OrElse UwRosV2VbRobot.ABB_RWS_OPMODE_INIT <> 0 Then Return 12
        If UwRosV2VbRobot.WireTypeCount <> 3 OrElse UwRosV2VbRobot.OfficialRecordCount <> 139 OrElse UwRosV2VbRobot.RouteCount <> 6 Then Return 13
        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14
        If Not UwRosV2VbRobot.HasOfficialRecord("std_msgs/Header") Then Return 15
        If Not UwRosV2VbRobot.HasRoute("/abb/read") Then Return 16
        If Not UwRosV2VbRobot.HasNativeMethod("Channel::getMechanicalUnitGroupName") OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17
        If Not UwRosV2VbRobot.HasNativeGroup("std_msgs") Then Return 18
        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0
        Dim sub_AbbRwsStateMachineClient As New AbbRwsStateMachineClient(client)
        Dim cmd_AbbRwsStateMachineClient As AbbRwsStateCmd = AbbRwsStateCmd.Sample()
        Dim bad_AbbRwsStateMachineClient As AbbRwsStateCmd = AbbRwsStateCmd.Sample() : bad_AbbRwsStateMachineClient.OpModeCode = 99
        If bad_AbbRwsStateMachineClient.Validate() OrElse bad_AbbRwsStateMachineClient.Encode(w24) >= 0 Then Return 19
        If sub_AbbRwsStateMachineClient.SetAutoMotorsAndRapid(bad_AbbRwsStateMachineClient, rb, rw) <> 22UI OrElse sub_AbbRwsStateMachineClient.NextSeq <> 1UL Then Return 20
        If Not cmd_AbbRwsStateMachineClient.Validate() OrElse cmd_AbbRwsStateMachineClient.Encode(w24) <> 24 Then Return 21
        Dim dec_AbbRwsStateMachineClient As AbbRwsStateCmd = AbbRwsStateCmd.Decode(w24)
        If dec_AbbRwsStateMachineClient Is Nothing OrElse dec_AbbRwsStateMachineClient.OpModeCode <> cmd_AbbRwsStateMachineClient.OpModeCode Then Return 22
        Array.Copy(w24, 0, t23, 0, 23)
        If AbbRwsStateCmd.Decode(t23) IsNot Nothing Then Return 23
        w24(0) = CByte(w24(0) Xor &HFF)
        If AbbRwsStateCmd.Decode(w24) IsNot Nothing Then Return 24
        If sub_AbbRwsStateMachineClient.SetAutoMotorsAndRapid(cmd_AbbRwsStateMachineClient, rb, rw) = 0UI OrElse sub_AbbRwsStateMachineClient.NextSeq <> 2UL Then Return 25
        Dim sub_AbbEgmGuidanceClient As New AbbEgmGuidanceClient(client)
        Dim cmd_AbbEgmGuidanceClient As AbbEgmJointCmd = AbbEgmJointCmd.Sample()
        Dim bad_AbbEgmGuidanceClient As AbbEgmJointCmd = AbbEgmJointCmd.Sample() : bad_AbbEgmGuidanceClient.EgmChannelIdx = 16
        If bad_AbbEgmGuidanceClient.Validate() OrElse bad_AbbEgmGuidanceClient.Encode(w24) >= 0 Then Return 26
        If sub_AbbEgmGuidanceClient.SendEgmJointReference(bad_AbbEgmGuidanceClient, rb, rw) <> 22UI OrElse sub_AbbEgmGuidanceClient.NextSeq <> 1UL Then Return 27
        If Not cmd_AbbEgmGuidanceClient.Validate() OrElse cmd_AbbEgmGuidanceClient.Encode(w24) <> 24 Then Return 28
        Dim dec_AbbEgmGuidanceClient As AbbEgmJointCmd = AbbEgmJointCmd.Decode(w24)
        If dec_AbbEgmGuidanceClient Is Nothing OrElse dec_AbbEgmGuidanceClient.EgmChannelIdx <> cmd_AbbEgmGuidanceClient.EgmChannelIdx Then Return 29
        Array.Copy(w24, 0, t23, 0, 23)
        If AbbEgmJointCmd.Decode(t23) IsNot Nothing Then Return 30
        w24(0) = CByte(w24(0) Xor &HFF)
        If AbbEgmJointCmd.Decode(w24) IsNot Nothing Then Return 31
        If sub_AbbEgmGuidanceClient.SendEgmJointReference(cmd_AbbEgmGuidanceClient, rb, rw) = 0UI OrElse sub_AbbEgmGuidanceClient.NextSeq <> 2UL Then Return 32
        Dim sub_AbbRapidIoClient As New AbbRapidIoClient(client)
        Dim cmd_AbbRapidIoClient As AbbRapidIoCmd = AbbRapidIoCmd.Sample()
        Dim bad_AbbRapidIoClient As AbbRapidIoCmd = AbbRapidIoCmd.Sample() : bad_AbbRapidIoClient.SignalPortIdx = 512
        If bad_AbbRapidIoClient.Validate() OrElse bad_AbbRapidIoClient.Encode(w24) >= 0 Then Return 33
        If sub_AbbRapidIoClient.WriteSignalAndSymbol(bad_AbbRapidIoClient, rb, rw) <> 22UI OrElse sub_AbbRapidIoClient.NextSeq <> 1UL Then Return 34
        If Not cmd_AbbRapidIoClient.Validate() OrElse cmd_AbbRapidIoClient.Encode(w24) <> 24 Then Return 35
        Dim dec_AbbRapidIoClient As AbbRapidIoCmd = AbbRapidIoCmd.Decode(w24)
        If dec_AbbRapidIoClient Is Nothing OrElse dec_AbbRapidIoClient.SignalPortIdx <> cmd_AbbRapidIoClient.SignalPortIdx Then Return 36
        Array.Copy(w24, 0, t23, 0, 23)
        If AbbRapidIoCmd.Decode(t23) IsNot Nothing Then Return 37
        w24(0) = CByte(w24(0) Xor &HFF)
        If AbbRapidIoCmd.Decode(w24) IsNot Nothing Then Return 38
        If sub_AbbRapidIoClient.WriteSignalAndSymbol(cmd_AbbRapidIoClient, rb, rw) = 0UI OrElse sub_AbbRapidIoClient.NextSeq <> 2UL Then Return 39
        Dim sub_AbbControllerMonitorClient As New AbbControllerMonitorClient(client)
        Dim cmd_AbbControllerMonitorClient As AbbEgmControllerTelemetry = AbbEgmControllerTelemetry.Sample()
        Dim bad_AbbControllerMonitorClient As AbbEgmControllerTelemetry = AbbEgmControllerTelemetry.Sample() : bad_AbbControllerMonitorClient.CtrlModeCode = 99
        If bad_AbbControllerMonitorClient.Validate() OrElse bad_AbbControllerMonitorClient.Encode(w24) >= 0 Then Return 40
        If sub_AbbControllerMonitorClient.MonitorControllerState(bad_AbbControllerMonitorClient, rb, rw) <> 22UI OrElse sub_AbbControllerMonitorClient.NextSeq <> 1UL Then Return 41
        If Not cmd_AbbControllerMonitorClient.Validate() OrElse cmd_AbbControllerMonitorClient.Encode(w24) <> 24 Then Return 42
        Dim dec_AbbControllerMonitorClient As AbbEgmControllerTelemetry = AbbEgmControllerTelemetry.Decode(w24)
        If dec_AbbControllerMonitorClient Is Nothing OrElse dec_AbbControllerMonitorClient.CtrlModeCode <> cmd_AbbControllerMonitorClient.CtrlModeCode Then Return 43
        Array.Copy(w24, 0, t23, 0, 23)
        If AbbEgmControllerTelemetry.Decode(t23) IsNot Nothing Then Return 44
        w24(0) = CByte(w24(0) Xor &HFF)
        If AbbEgmControllerTelemetry.Decode(w24) IsNot Nothing Then Return 45
        If sub_AbbControllerMonitorClient.MonitorControllerState(cmd_AbbControllerMonitorClient, rb, rw) = 0UI OrElse sub_AbbControllerMonitorClient.NextSeq <> 2UL Then Return 46
        Dim b1 As AbbEgmJointCmd = AbbEgmJointCmd.Sample() : Dim b3 As AbbEgmControllerTelemetry = AbbEgmControllerTelemetry.Sample()
        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte
        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return 47
        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return 48
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return 49
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return 50
        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI
        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return 51
        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return 52
        Dim d1 As AbbEgmJointCmd = AbbEgmJointCmd.Decode(p0p) : Dim d3 As AbbEgmControllerTelemetry = AbbEgmControllerTelemetry.Decode(p1p)
        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.EgmChannelIdx <> b1.EgmChannelIdx OrElse d3.CtrlModeCode <> b3.CtrlModeCode Then Return 53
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
