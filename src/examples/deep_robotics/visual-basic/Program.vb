Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 0, 0, bits) OrElse bits <> 1048576000UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 0, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 2, 0, bits) OrElse bits <> 3208642560UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 2, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 5, 0, bits) OrElse bits <> 1069547520UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 5, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 8, 0, bits) OrElse bits <> 1092091904UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 8, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0}) Then Return 2
        Return 0
    End Function
End Module
