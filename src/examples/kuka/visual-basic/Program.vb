Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 1, 0, bits) OrElse bits <> 2UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 1, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 2, 0, bits) OrElse bits <> 1UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 2, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 4, 0, bits) OrElse bits <> 0UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 4, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 7, 0, bits) OrElse bits <> 3UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 7, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0}) Then Return 2
        Return 0
    End Function
End Module
