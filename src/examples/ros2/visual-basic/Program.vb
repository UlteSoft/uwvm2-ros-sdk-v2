' Complete ros2 Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
Option Strict On
Imports System

Module Program
    Private ReadOnly WsGuest As Byte() = New Byte() {0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsWire As Byte() = New Byte() {0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    Private ReadOnly WsBad As Byte() = New Byte() {0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0}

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
        If actual.Sec <> expected.Sec Then Return False
        If actual.Nanosec <> expected.Nanosec Then Return False
        Return True
    End Function

    Public Function Main() As Integer
        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()
        If Not CheckObs(sf) Then Return 1
        If Not CheckObs(New Byte() {0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0}) Then Return 2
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
        Dim gbuf(71) As Byte
        Dim wbuf(75) As Byte
        Dim gw As Integer = 0
        Dim ww As Integer = 0
        If client.DecodeWire(1UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9
        Dim decSlice(gw - 1) As Byte
        Array.Copy(gbuf, 0, decSlice, 0, gw)
        If client.EncodeWire(1UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10
        If client.DecodeWire(1UI, False, WsBad, gbuf, gw) = 0UI Then Return 11
        If UwRosV2VbRobot.DomainDof <> 8 OrElse UwRosV2VbRobot.DomainControlHz <> 500 OrElse UwRosV2VbRobot.ROS2_LC_UNCONFIGURED <> 1 Then Return 12
        If UwRosV2VbRobot.WireTypeCount <> 6 OrElse UwRosV2VbRobot.OfficialRecordCount <> 21 OrElse UwRosV2VbRobot.RouteCount <> 17 Then Return 13
        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14
        If Not UwRosV2VbRobot.HasOfficialRecord("builtin_interfaces/Duration") Then Return 15
        If Not UwRosV2VbRobot.HasRoute("/ros2/read") Then Return 16
        If Not UwRosV2VbRobot.HasNativeMethod("rclcpp::Node::create_publisher") OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17
        If Not UwRosV2VbRobot.HasNativeGroup("rclcpp") Then Return 18
        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0
        Dim sub_Ros2LifecycleNodeClient As New Ros2LifecycleNodeClient(client)
        Dim cmd_Ros2LifecycleNodeClient As Ros2LifecycleTransitionCmd = Ros2LifecycleTransitionCmd.Sample()
        Dim bad_Ros2LifecycleNodeClient As Ros2LifecycleTransitionCmd = Ros2LifecycleTransitionCmd.Sample() : bad_Ros2LifecycleNodeClient.TransitionId = 99
        If bad_Ros2LifecycleNodeClient.Validate() OrElse bad_Ros2LifecycleNodeClient.Encode(w24) >= 0 Then Return 19
        If sub_Ros2LifecycleNodeClient.TriggerLifecycleTransition(bad_Ros2LifecycleNodeClient, rb, rw) <> 22UI OrElse sub_Ros2LifecycleNodeClient.NextSeq <> 1UL Then Return 20
        If Not cmd_Ros2LifecycleNodeClient.Validate() OrElse cmd_Ros2LifecycleNodeClient.Encode(w24) <> 24 Then Return 21
        Dim dec_Ros2LifecycleNodeClient As Ros2LifecycleTransitionCmd = Ros2LifecycleTransitionCmd.Decode(w24)
        If dec_Ros2LifecycleNodeClient Is Nothing OrElse dec_Ros2LifecycleNodeClient.TransitionId <> cmd_Ros2LifecycleNodeClient.TransitionId Then Return 22
        Array.Copy(w24, 0, t23, 0, 23)
        If Ros2LifecycleTransitionCmd.Decode(t23) IsNot Nothing Then Return 23
        w24(0) = CByte(w24(0) Xor &HFF)
        If Ros2LifecycleTransitionCmd.Decode(w24) IsNot Nothing Then Return 24
        If sub_Ros2LifecycleNodeClient.TriggerLifecycleTransition(cmd_Ros2LifecycleNodeClient, rb, rw) = 0UI OrElse sub_Ros2LifecycleNodeClient.NextSeq <> 2UL Then Return 25
        Dim sub_Ros2QosPublisherClient As New Ros2QosPublisherClient(client)
        Dim cmd_Ros2QosPublisherClient As Ros2QosPublishCmd = Ros2QosPublishCmd.Sample()
        Dim bad_Ros2QosPublisherClient As Ros2QosPublishCmd = Ros2QosPublishCmd.Sample() : bad_Ros2QosPublisherClient.ReliabilityCode = 19
        If bad_Ros2QosPublisherClient.Validate() OrElse bad_Ros2QosPublisherClient.Encode(w24) >= 0 Then Return 26
        If sub_Ros2QosPublisherClient.PublishWithQosProfile(bad_Ros2QosPublisherClient, rb, rw) <> 22UI OrElse sub_Ros2QosPublisherClient.NextSeq <> 1UL Then Return 27
        If Not cmd_Ros2QosPublisherClient.Validate() OrElse cmd_Ros2QosPublisherClient.Encode(w24) <> 24 Then Return 28
        Dim dec_Ros2QosPublisherClient As Ros2QosPublishCmd = Ros2QosPublishCmd.Decode(w24)
        If dec_Ros2QosPublisherClient Is Nothing OrElse dec_Ros2QosPublisherClient.ReliabilityCode <> cmd_Ros2QosPublisherClient.ReliabilityCode Then Return 29
        Array.Copy(w24, 0, t23, 0, 23)
        If Ros2QosPublishCmd.Decode(t23) IsNot Nothing Then Return 30
        w24(0) = CByte(w24(0) Xor &HFF)
        If Ros2QosPublishCmd.Decode(w24) IsNot Nothing Then Return 31
        If sub_Ros2QosPublisherClient.PublishWithQosProfile(cmd_Ros2QosPublisherClient, rb, rw) = 0UI OrElse sub_Ros2QosPublisherClient.NextSeq <> 2UL Then Return 32
        Dim sub_Ros2ActionServiceClient As New Ros2ActionServiceClient(client)
        Dim cmd_Ros2ActionServiceClient As Ros2ActionGoalCmd = Ros2ActionGoalCmd.Sample()
        Dim bad_Ros2ActionServiceClient As Ros2ActionGoalCmd = Ros2ActionGoalCmd.Sample() : bad_Ros2ActionServiceClient.GoalOpCode = 28
        If bad_Ros2ActionServiceClient.Validate() OrElse bad_Ros2ActionServiceClient.Encode(w24) >= 0 Then Return 33
        If sub_Ros2ActionServiceClient.SendGoalOrCancelAction(bad_Ros2ActionServiceClient, rb, rw) <> 22UI OrElse sub_Ros2ActionServiceClient.NextSeq <> 1UL Then Return 34
        If Not cmd_Ros2ActionServiceClient.Validate() OrElse cmd_Ros2ActionServiceClient.Encode(w24) <> 24 Then Return 35
        Dim dec_Ros2ActionServiceClient As Ros2ActionGoalCmd = Ros2ActionGoalCmd.Decode(w24)
        If dec_Ros2ActionServiceClient Is Nothing OrElse dec_Ros2ActionServiceClient.GoalOpCode <> cmd_Ros2ActionServiceClient.GoalOpCode Then Return 36
        Array.Copy(w24, 0, t23, 0, 23)
        If Ros2ActionGoalCmd.Decode(t23) IsNot Nothing Then Return 37
        w24(0) = CByte(w24(0) Xor &HFF)
        If Ros2ActionGoalCmd.Decode(w24) IsNot Nothing Then Return 38
        If sub_Ros2ActionServiceClient.SendGoalOrCancelAction(cmd_Ros2ActionServiceClient, rb, rw) = 0UI OrElse sub_Ros2ActionServiceClient.NextSeq <> 2UL Then Return 39
        Dim sub_Ros2ExecutorTelemetryClient As New Ros2ExecutorTelemetryClient(client)
        Dim cmd_Ros2ExecutorTelemetryClient As Ros2ExecutorTelemetry = Ros2ExecutorTelemetry.Sample()
        Dim bad_Ros2ExecutorTelemetryClient As Ros2ExecutorTelemetry = Ros2ExecutorTelemetry.Sample() : bad_Ros2ExecutorTelemetryClient.LifecycleStateId = 77
        If bad_Ros2ExecutorTelemetryClient.Validate() OrElse bad_Ros2ExecutorTelemetryClient.Encode(w24) >= 0 Then Return 40
        If sub_Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics(bad_Ros2ExecutorTelemetryClient, rb, rw) <> 22UI OrElse sub_Ros2ExecutorTelemetryClient.NextSeq <> 1UL Then Return 41
        If Not cmd_Ros2ExecutorTelemetryClient.Validate() OrElse cmd_Ros2ExecutorTelemetryClient.Encode(w24) <> 24 Then Return 42
        Dim dec_Ros2ExecutorTelemetryClient As Ros2ExecutorTelemetry = Ros2ExecutorTelemetry.Decode(w24)
        If dec_Ros2ExecutorTelemetryClient Is Nothing OrElse dec_Ros2ExecutorTelemetryClient.LifecycleStateId <> cmd_Ros2ExecutorTelemetryClient.LifecycleStateId Then Return 43
        Array.Copy(w24, 0, t23, 0, 23)
        If Ros2ExecutorTelemetry.Decode(t23) IsNot Nothing Then Return 44
        w24(0) = CByte(w24(0) Xor &HFF)
        If Ros2ExecutorTelemetry.Decode(w24) IsNot Nothing Then Return 45
        If sub_Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics(cmd_Ros2ExecutorTelemetryClient, rb, rw) = 0UI OrElse sub_Ros2ExecutorTelemetryClient.NextSeq <> 2UL Then Return 46
        Dim b1 As Ros2QosPublishCmd = Ros2QosPublishCmd.Sample() : Dim b3 As Ros2ExecutorTelemetry = Ros2ExecutorTelemetry.Sample()
        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte
        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return 47
        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return 48
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return 49
        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return 50
        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI
        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing
        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return 51
        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return 52
        Dim d1 As Ros2QosPublishCmd = Ros2QosPublishCmd.Decode(p0p) : Dim d3 As Ros2ExecutorTelemetry = Ros2ExecutorTelemetry.Decode(p1p)
        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.ReliabilityCode <> b1.ReliabilityCode OrElse d3.LifecycleStateId <> b3.LifecycleStateId Then Return 53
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
