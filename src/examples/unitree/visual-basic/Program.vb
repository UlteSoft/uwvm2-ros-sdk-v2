Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 3, 0, bits) OrElse bits <> 85UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 3, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 4, 0, bits) OrElse bits <> 4294966046UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 4, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 5, 0, bits) OrElse bits <> 42UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 5, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 8, 1, bits) OrElse bits <> 3980UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 8, 1, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) Then Return 2
        Return 0
    End Function
End Module
