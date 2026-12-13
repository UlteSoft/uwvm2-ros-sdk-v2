' Complete franka Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
Option Strict On
Imports System

Module Program
    Private ReadOnly WsGuest As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsWire As Byte() = New Byte() {0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsBad As Byte() = New Byte() {0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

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
        If actual.Position <> expected.Position Then Return False
        If actual.DesiredPosition <> expected.DesiredPosition Then Return False
        If actual.CommandedPosition <> expected.CommandedPosition Then Return False
        If actual.CommandedVelocity <> expected.CommandedVelocity Then Return False
        If actual.CommandedAcceleration <> expected.CommandedAcceleration Then Return False
        Return True
    End Function

    Public Function Main() As Integer
        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()
        If Not CheckObs(sf) Then Return 1
        If Not CheckObs(New Byte() {0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0}) Then Return 2
        Dim reenc(83) As Byte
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
        Dim gbuf(80) As Byte
        Dim wbuf(84) As Byte
        Dim gw As Integer = 0
        Dim ww As Integer = 0
        If client.DecodeWire(26861737UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9
        Dim decSlice(gw - 1) As Byte
        Array.Copy(gbuf, 0, decSlice, 0, gw)
        If client.EncodeWire(26861737UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10
        If client.DecodeWire(26861737UI, False, WsBad, gbuf, gw) = 0UI Then Return 11
        If client.RtValidate(26861737UL, WsWire, gbuf, gw) <> 0UI Then Return 12
        Dim rtLen As Integer = Math.Min(WsWire.Length, 168)
        Dim rtIn(rtLen - 1) As Byte
        Array.Copy(WsWire, 0, rtIn, 0, rtLen)
        client.RtCompute(26861737UL, rtIn, gbuf, gw)
        If UwRosV2VbRobot.DomainDof <> 7 OrElse UwRosV2VbRobot.DomainControlHz <> 1000 OrElse UwRosV2VbRobot.FRANKA_MODE_OTHER <> 0 Then Return 12
        If UwRosV2VbRobot.WireTypeCount <> 172 OrElse UwRosV2VbRobot.OfficialRecordCount <> 200 OrElse UwRosV2VbRobot.RouteCount <> 13431 Then Return 13
        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14
        If Not UwRosV2VbRobot.HasOfficialRecord("unique_identifier_msgs/msg/UUID") Then Return 15
        If Not UwRosV2VbRobot.HasRoute("/libfranka/Gripper/readOnce_2f7ea1253d54") Then Return 16
        If Not UwRosV2VbRobot.HasNativeMethod("franka::Torques::Torques") OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17
        If Not UwRosV2VbRobot.HasNativeGroup("franka::ControllerMode") Then Return 18
        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0
        Dim sub_FrankaModeRecoveryClient As New FrankaModeRecoveryClient(client)
        Dim cmd_FrankaModeRecoveryClient As FrankaModeCmd = FrankaModeCmd.Sample()
        Dim bad_FrankaModeRecoveryClient As FrankaModeCmd = FrankaModeCmd.Sample() : bad_FrankaModeRecoveryClient.RobotModeReq = 99
        If bad_FrankaModeRecoveryClient.Validate() OrElse bad_FrankaModeRecoveryClient.Encode(w24) >= 0 Then Return 19
        If sub_FrankaModeRecoveryClient.RecoverAndSetCollision(bad_FrankaModeRecoveryClient, rb, rw) <> 22UI OrElse sub_FrankaModeRecoveryClient.NextSeq <> 1UL Then Return 20
        If Not cmd_FrankaModeRecoveryClient.Validate() OrElse cmd_FrankaModeRecoveryClient.Encode(w24) <> 24 Then Return 21
        Dim dec_FrankaModeRecoveryClient As FrankaModeCmd = FrankaModeCmd.Decode(w24)
        If dec_FrankaModeRecoveryClient Is Nothing OrElse dec_FrankaModeRecoveryClient.RobotModeReq <> cmd_FrankaModeRecoveryClient.RobotModeReq Then Return 22
        Array.Copy(w24, 0, t23, 0, 23)
        If FrankaModeCmd.Decode(t23) IsNot Nothing Then Return 23
        w24(0) = CByte(w24(0) Xor &HFF)
        If FrankaModeCmd.Decode(w24) IsNot Nothing Then Return 24
        If sub_FrankaModeRecoveryClient.RecoverAndSetCollision(cmd_FrankaModeRecoveryClient, rb, rw) = 0UI OrElse sub_FrankaModeRecoveryClient.NextSeq <> 2UL Then Return 25
        Dim sub_FrankaArmMotionClient As New FrankaArmMotionClient(client)
        Dim cmd_FrankaArmMotionClient As FrankaJointMotionCmd = FrankaJointMotionCmd.Sample()
        Dim bad_FrankaArmMotionClient As FrankaJointMotionCmd = FrankaJointMotionCmd.Sample() : bad_FrankaArmMotionClient.MotionTypeCode = 25
        If bad_FrankaArmMotionClient.Validate() OrElse bad_FrankaArmMotionClient.Encode(w24) >= 0 Then Return 26
        If sub_FrankaArmMotionClient.SendRtJointCommand(bad_FrankaArmMotionClient, rb, rw) <> 22UI OrElse sub_FrankaArmMotionClient.NextSeq <> 1UL Then Return 27
        If Not cmd_FrankaArmMotionClient.Validate() OrElse cmd_FrankaArmMotionClient.Encode(w24) <> 24 Then Return 28
        Dim dec_FrankaArmMotionClient As FrankaJointMotionCmd = FrankaJointMotionCmd.Decode(w24)
        If dec_FrankaArmMotionClient Is Nothing OrElse dec_FrankaArmMotionClient.MotionTypeCode <> cmd_FrankaArmMotionClient.MotionTypeCode Then Return 29
        Array.Copy(w24, 0, t23, 0, 23)
        If FrankaJointMotionCmd.Decode(t23) IsNot Nothing Then Return 30
        w24(0) = CByte(w24(0) Xor &HFF)
        If FrankaJointMotionCmd.Decode(w24) IsNot Nothing Then Return 31
        If sub_FrankaArmMotionClient.SendRtJointCommand(cmd_FrankaArmMotionClient, rb, rw) = 0UI OrElse sub_FrankaArmMotionClient.NextSeq <> 2UL Then Return 32
        Dim sub_FrankaGripperClient As New FrankaGripperClient(client)
        Dim cmd_FrankaGripperClient As FrankaGripperGraspCmd = FrankaGripperGraspCmd.Sample()
        Dim bad_FrankaGripperClient As FrankaGripperGraspCmd = FrankaGripperGraspCmd.Sample() : bad_FrankaGripperClient.GripperOpCode = 16
        If bad_FrankaGripperClient.Validate() OrElse bad_FrankaGripperClient.Encode(w24) >= 0 Then Return 33
        If sub_FrankaGripperClient.ExecuteGraspAction(bad_FrankaGripperClient, rb, rw) <> 22UI OrElse sub_FrankaGripperClient.NextSeq <> 1UL Then Return 34
        If Not cmd_FrankaGripperClient.Validate() OrElse cmd_FrankaGripperClient.Encode(w24) <> 24 Then Return 35
        Dim dec_FrankaGripperClient As FrankaGripperGraspCmd = FrankaGripperGraspCmd.Decode(w24)
        If dec_FrankaGripperClient Is Nothing OrElse dec_FrankaGripperClient.GripperOpCode <> cmd_FrankaGripperClient.GripperOpCode Then Return 36
        Array.Copy(w24, 0, t23, 0, 23)
        If FrankaGripperGraspCmd.Decode(t23) IsNot Nothing Then Return 37
        w24(0) = CByte(w24(0) Xor &HFF)
        If FrankaGripperGraspCmd.Decode(w24) IsNot Nothing Then Return 38
        If sub_FrankaGripperClient.ExecuteGraspAction(cmd_FrankaGripperClient, rb, rw) = 0UI OrElse sub_FrankaGripperClient.NextSeq <> 2UL Then Return 39
        Dim sub_FrankaModelTelemetryClient As New FrankaModelTelemetryClient(client)
        Dim cmd_FrankaModelTelemetryClient As FrankaModelTelemetry = FrankaModelTelemetry.Sample()
        Dim bad_FrankaModelTelemetryClient As FrankaModelTelemetry = FrankaModelTelemetry.Sample() : bad_FrankaModelTelemetryClient.RobotModeState = 99
        If bad_FrankaModelTelemetryClient.Validate() OrElse bad_FrankaModelTelemetryClient.Encode(w24) >= 0 Then Return 40
        If sub_FrankaModelTelemetryClient.DecodeRobotStateAndElbow(bad_FrankaModelTelemetryClient, rb, rw) <> 22UI OrElse sub_FrankaModelTelemetryClient.NextSeq <> 1UL Then Return 41
        If Not cmd_FrankaModelTelemetryClient.Validate() OrElse cmd_FrankaModelTelemetryClient.Encode(w24) <> 24 Then Return 42
        Dim dec_FrankaModelTelemetryClient As FrankaModelTelemetry = FrankaModelTelemetry.Decode(w24)
        If dec_FrankaModelTelemetryClient Is Nothing OrElse dec_FrankaModelTelemetryClient.RobotModeState <> cmd_FrankaModelTelemetryClient.RobotModeState Then Return 43
        Array.Copy(w24, 0, t23, 0, 23)
        If FrankaModelTelemetry.Decode(t23) IsNot Nothing Then Return 44
        w24(0) = CByte(w24(0) Xor &HFF)
        If FrankaModelTelemetry.Decode(w24) IsNot Nothing Then Return 45
        If sub_FrankaModelTelemetryClient.DecodeRobotStateAndElbow(cmd_FrankaModelTelemetryClient, rb, rw) = 0UI OrElse sub_FrankaModelTelemetryClient.NextSeq <> 2UL Then Return 46
        Dim b1 As FrankaJointMotionCmd = FrankaJointMotionCmd.Sample() : Dim b3 As FrankaModelTelemetry = FrankaModelTelemetry.Sample()
        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte
        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return 47
        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return 48
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return 49
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return 50
        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI
        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return 51
        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return 52
        Dim d1 As FrankaJointMotionCmd = FrankaJointMotionCmd.Decode(p0p) : Dim d3 As FrankaModelTelemetry = FrankaModelTelemetry.Decode(p1p)
        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.MotionTypeCode <> b1.MotionTypeCode OrElse d3.RobotModeState <> b3.RobotModeState Then Return 53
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
