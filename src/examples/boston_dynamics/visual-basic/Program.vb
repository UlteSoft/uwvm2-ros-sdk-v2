Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 0, 3, bits) OrElse bits <> 3204448256UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 0, 3, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 0, 4, bits) OrElse bits <> 1067450368UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 0, 4, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 0, 0, 5, bits) OrElse bits <> 1061158912UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 0, 0, 5, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        Return 0
    End Function
End Module
