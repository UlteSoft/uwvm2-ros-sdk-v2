Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 0, 0, bits) OrElse bits <> 1056964608UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 0, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 2, 0, bits) OrElse bits <> 1092091904UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 2, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 3, 0, bits) OrElse bits <> 65416UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 3, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 8, 0, bits) OrElse bits <> 513UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 8, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 10, 0, bits) OrElse bits <> 305419896UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 10, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        Return 0
    End Function
End Module
