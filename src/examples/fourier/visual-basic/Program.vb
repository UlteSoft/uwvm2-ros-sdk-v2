Option Strict On
Module Program
    Private Function Check(data As Byte()) As Boolean
        Dim bits As ULong = 0UL
        If Not UwRosV2VbObs.Project(data, data.Length, 2, 0, 0, bits) OrElse bits <> 4294967302UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 2, 0, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 2, 2, 1, bits) OrElse bits <> 13817043656772681728UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 2, 2, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 2, 3, 1, bits) OrElse bits <> 4602678819172646912UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 2, 3, 1, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 2, 7, 0, bits) OrElse bits <> 4598175219545276416UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 2, 7, 0, bits) Then Return False
        If Not UwRosV2VbObs.Project(data, data.Length, 2, 8, 0, bits) OrElse bits <> 4604930618986332160UL Then Return False
        If UwRosV2VbObs.Project(data, data.Length - 1, 2, 8, 0, bits) Then Return False
        Return True
    End Function
    Public Function Main() As Integer
        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1
        Return 0
    End Function
End Module
