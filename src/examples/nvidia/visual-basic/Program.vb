Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 3, 0, bits) OrElse bits <> 305419896UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 3, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 4, 0, bits) OrElse bits <> 7654321UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 4, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 5, 0, bits) OrElse bits <> 4294967301UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 5, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5}) Then Return 2
        Return 0
    End Function
End Module
