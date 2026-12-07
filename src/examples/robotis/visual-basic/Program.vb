Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 4, 0, bits) OrElse bits <> 3UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 4, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 11, 0, bits) OrElse bits <> 4294967191UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 11, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 12, 0, bits) OrElse bits <> 300UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 12, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 13, 0, bits) OrElse bits <> 1094975488UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 13, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        Return 0
    End Function
End Module
