' Complete fanuc Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
Option Strict On
Imports System

Module Program
    Private ReadOnly WsGuest As Byte() = New Byte() {1, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsWire As Byte() = New Byte() {0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsBad As Byte() = New Byte() {0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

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
        If actual.ForceX <> expected.ForceX Then Return False
        If actual.ForceZ <> expected.ForceZ Then Return False
        If actual.MomentZ <> expected.MomentZ Then Return False
        If actual.FsType <> expected.FsType Then Return False
        Return True
    End Function

    Public Function Main() As Integer
        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()
        If Not CheckObs(sf) Then Return 1
        If Not CheckObs(New Byte() {0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2}) Then Return 2
        Dim reenc(31) As Byte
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
        Dim gbuf(73) As Byte
        Dim wbuf(79) As Byte
        Dim gw As Integer = 0
        Dim ww As Integer = 0
        If client.DecodeWire(7549850UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9
        Dim decSlice(gw - 1) As Byte
        Array.Copy(gbuf, 0, decSlice, 0, gw)
        If client.EncodeWire(7549850UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10
        If client.DecodeWire(7549850UI, False, WsBad, gbuf, gw) = 0UI Then Return 11
        If UwRosV2VbRobot.DomainDof <> 6 OrElse UwRosV2VbRobot.DomainControlHz <> 125 OrElse UwRosV2VbRobot.FANUC_RMI_CONNECT <> 1 Then Return 12
        If UwRosV2VbRobot.WireTypeCount <> 151 OrElse UwRosV2VbRobot.OfficialRecordCount <> 151 OrElse UwRosV2VbRobot.RouteCount <> 1274 Then Return 13
        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14
        If Not UwRosV2VbRobot.HasOfficialRecord("action_msgs/msg/GoalInfo") Then Return 15
        If Not UwRosV2VbRobot.HasRoute("/feedback_states") Then Return 16
        If Not UwRosV2VbRobot.HasNativeMethod("fanuc_stream/msg/CommandPacket") OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17
        If Not UwRosV2VbRobot.HasNativeGroup("fanuc_stream") Then Return 18
        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0
        Dim sub_FanucRmiControllerClient As New FanucRmiControllerClient(client)
        Dim cmd_FanucRmiControllerClient As FanucRmiModeCmd = FanucRmiModeCmd.Sample()
        Dim bad_FanucRmiControllerClient As FanucRmiModeCmd = FanucRmiModeCmd.Sample() : bad_FanucRmiControllerClient.RmiOpCode = 88
        If bad_FanucRmiControllerClient.Validate() OrElse bad_FanucRmiControllerClient.Encode(w24) >= 0 Then Return 19
        If sub_FanucRmiControllerClient.InitializeRmiAndStartStream(bad_FanucRmiControllerClient, rb, rw) <> 22UI OrElse sub_FanucRmiControllerClient.NextSeq <> 1UL Then Return 20
        If Not cmd_FanucRmiControllerClient.Validate() OrElse cmd_FanucRmiControllerClient.Encode(w24) <> 24 Then Return 21
        Dim dec_FanucRmiControllerClient As FanucRmiModeCmd = FanucRmiModeCmd.Decode(w24)
        If dec_FanucRmiControllerClient Is Nothing OrElse dec_FanucRmiControllerClient.RmiOpCode <> cmd_FanucRmiControllerClient.RmiOpCode Then Return 22
        Array.Copy(w24, 0, t23, 0, 23)
        If FanucRmiModeCmd.Decode(t23) IsNot Nothing Then Return 23
        w24(0) = CByte(w24(0) Xor &HFF)
        If FanucRmiModeCmd.Decode(w24) IsNot Nothing Then Return 24
        If sub_FanucRmiControllerClient.InitializeRmiAndStartStream(cmd_FanucRmiControllerClient, rb, rw) = 0UI OrElse sub_FanucRmiControllerClient.NextSeq <> 2UL Then Return 25
        Dim sub_FanucStreamMotionClient As New FanucStreamMotionClient(client)
        Dim cmd_FanucStreamMotionClient As FanucStreamJointCmd = FanucStreamJointCmd.Sample()
        Dim bad_FanucStreamMotionClient As FanucStreamJointCmd = FanucStreamJointCmd.Sample() : bad_FanucStreamMotionClient.CoordSelectCode = 9
        If bad_FanucStreamMotionClient.Validate() OrElse bad_FanucStreamMotionClient.Encode(w24) >= 0 Then Return 26
        If sub_FanucStreamMotionClient.SendStreamJointCommand(bad_FanucStreamMotionClient, rb, rw) <> 22UI OrElse sub_FanucStreamMotionClient.NextSeq <> 1UL Then Return 27
        If Not cmd_FanucStreamMotionClient.Validate() OrElse cmd_FanucStreamMotionClient.Encode(w24) <> 24 Then Return 28
        Dim dec_FanucStreamMotionClient As FanucStreamJointCmd = FanucStreamJointCmd.Decode(w24)
        If dec_FanucStreamMotionClient Is Nothing OrElse dec_FanucStreamMotionClient.CoordSelectCode <> cmd_FanucStreamMotionClient.CoordSelectCode Then Return 29
        Array.Copy(w24, 0, t23, 0, 23)
        If FanucStreamJointCmd.Decode(t23) IsNot Nothing Then Return 30
        w24(0) = CByte(w24(0) Xor &HFF)
        If FanucStreamJointCmd.Decode(w24) IsNot Nothing Then Return 31
        If sub_FanucStreamMotionClient.SendStreamJointCommand(cmd_FanucStreamMotionClient, rb, rw) = 0UI OrElse sub_FanucStreamMotionClient.NextSeq <> 2UL Then Return 32
        Dim sub_FanucToolIoRegisterClient As New FanucToolIoRegisterClient(client)
        Dim cmd_FanucToolIoRegisterClient As FanucToolIoRegCmd = FanucToolIoRegCmd.Sample()
        Dim bad_FanucToolIoRegisterClient As FanucToolIoRegCmd = FanucToolIoRegCmd.Sample() : bad_FanucToolIoRegisterClient.RegKindCode = 25
        If bad_FanucToolIoRegisterClient.Validate() OrElse bad_FanucToolIoRegisterClient.Encode(w24) >= 0 Then Return 33
        If sub_FanucToolIoRegisterClient.WriteRegisterOrDout(bad_FanucToolIoRegisterClient, rb, rw) <> 22UI OrElse sub_FanucToolIoRegisterClient.NextSeq <> 1UL Then Return 34
        If Not cmd_FanucToolIoRegisterClient.Validate() OrElse cmd_FanucToolIoRegisterClient.Encode(w24) <> 24 Then Return 35
        Dim dec_FanucToolIoRegisterClient As FanucToolIoRegCmd = FanucToolIoRegCmd.Decode(w24)
        If dec_FanucToolIoRegisterClient Is Nothing OrElse dec_FanucToolIoRegisterClient.RegKindCode <> cmd_FanucToolIoRegisterClient.RegKindCode Then Return 36
        Array.Copy(w24, 0, t23, 0, 23)
        If FanucToolIoRegCmd.Decode(t23) IsNot Nothing Then Return 37
        w24(0) = CByte(w24(0) Xor &HFF)
        If FanucToolIoRegCmd.Decode(w24) IsNot Nothing Then Return 38
        If sub_FanucToolIoRegisterClient.WriteRegisterOrDout(cmd_FanucToolIoRegisterClient, rb, rw) = 0UI OrElse sub_FanucToolIoRegisterClient.NextSeq <> 2UL Then Return 39
        Dim sub_FanucStreamStatusClient As New FanucStreamStatusClient(client)
        Dim cmd_FanucStreamStatusClient As FanucStreamStatusTelemetry = FanucStreamStatusTelemetry.Sample()
        Dim bad_FanucStreamStatusClient As FanucStreamStatusTelemetry = FanucStreamStatusTelemetry.Sample() : bad_FanucStreamStatusClient.StreamStatusCode = 77
        If bad_FanucStreamStatusClient.Validate() OrElse bad_FanucStreamStatusClient.Encode(w24) >= 0 Then Return 40
        If sub_FanucStreamStatusClient.ReadForceAndStreamStatus(bad_FanucStreamStatusClient, rb, rw) <> 22UI OrElse sub_FanucStreamStatusClient.NextSeq <> 1UL Then Return 41
        If Not cmd_FanucStreamStatusClient.Validate() OrElse cmd_FanucStreamStatusClient.Encode(w24) <> 24 Then Return 42
        Dim dec_FanucStreamStatusClient As FanucStreamStatusTelemetry = FanucStreamStatusTelemetry.Decode(w24)
        If dec_FanucStreamStatusClient Is Nothing OrElse dec_FanucStreamStatusClient.StreamStatusCode <> cmd_FanucStreamStatusClient.StreamStatusCode Then Return 43
        Array.Copy(w24, 0, t23, 0, 23)
        If FanucStreamStatusTelemetry.Decode(t23) IsNot Nothing Then Return 44
        w24(0) = CByte(w24(0) Xor &HFF)
        If FanucStreamStatusTelemetry.Decode(w24) IsNot Nothing Then Return 45
        If sub_FanucStreamStatusClient.ReadForceAndStreamStatus(cmd_FanucStreamStatusClient, rb, rw) = 0UI OrElse sub_FanucStreamStatusClient.NextSeq <> 2UL Then Return 46
        Dim b1 As FanucStreamJointCmd = FanucStreamJointCmd.Sample() : Dim b3 As FanucStreamStatusTelemetry = FanucStreamStatusTelemetry.Sample()
        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte
        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return 47
        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return 48
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return 49
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return 50
        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI
        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return 51
        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return 52
        Dim d1 As FanucStreamJointCmd = FanucStreamJointCmd.Decode(p0p) : Dim d3 As FanucStreamStatusTelemetry = FanucStreamStatusTelemetry.Decode(p1p)
        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.CoordSelectCode <> b1.CoordSelectCode OrElse d3.StreamStatusCode <> b3.StreamStatusCode Then Return 53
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
