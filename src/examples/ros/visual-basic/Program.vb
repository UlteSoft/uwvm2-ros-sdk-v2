Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 3, 0, 0, bits) OrElse bits <> 4602678819172646912UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 3, 0, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 3, 1, 0, bits) OrElse bits <> 13826050856027422720UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 3, 1, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 3, 2, 0, bits) OrElse bits <> 4602678819172646912UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 3, 2, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 3, 3, 0, bits) OrElse bits <> 4602678819172646912UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 3, 3, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0}) Then Return 2
        Return 0
    End Function
End Module
