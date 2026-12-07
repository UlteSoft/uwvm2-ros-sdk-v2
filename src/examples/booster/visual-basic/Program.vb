Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 0, 1, bits) OrElse bits <> 1048576000UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 0, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 1, 1, bits) OrElse bits <> 3217031168UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 1, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 2, 1, bits) OrElse bits <> 1092354048UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 2, 1, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0}) Then Return 2
        Return 0
    End Function
End Module
