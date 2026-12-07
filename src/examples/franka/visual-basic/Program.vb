Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 0, 1, bits) OrElse bits <> 13830554455654793216UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 0, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 1, 1, bits) OrElse bits <> 4607182418800017408UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 1, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 2, 1, bits) OrElse bits <> 13830554455654793216UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 2, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 3, 1, bits) OrElse bits <> 13812540057145311232UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 3, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 1, 4, 1, bits) OrElse bits <> 13821547256400052224UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 1, 4, 1, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        If Not Check(New Byte() {0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0}) Then Return 2
        Return 0
    End Function
End Module
