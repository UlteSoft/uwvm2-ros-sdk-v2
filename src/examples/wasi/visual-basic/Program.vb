Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 0, 0, bits) OrElse bits <> 4UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 0, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 2, 0, bits) OrElse bits <> 1UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 2, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 4, 0, bits) OrElse bits <> 66UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 4, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 5, 0, bits) OrElse bits <> 4294967297UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 5, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        Return 0
    End Function
End Module
