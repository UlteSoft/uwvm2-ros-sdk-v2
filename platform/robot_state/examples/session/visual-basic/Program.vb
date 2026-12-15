Imports Wros.RobotState
Module Program
    Function Main() As Integer
        Dim rc As Integer
        Do
            rc = Guest.Connect(3985133563UI, 8192UI)
        Loop While rc = 11
        If rc = 0 Then
            Do
                rc = Guest.Poll()
            Loop While rc = 11
        End If
        Dim valid = rc = 0 AndAlso Guest.Size() > 0 AndAlso Guest.ByteAt(0UI) = 87 AndAlso Guest.Read(0UI, 0UI, 0UI) = 2.0
        Do
            rc = Guest.Disconnect()
        Loop While rc = 11
        Return If(valid AndAlso rc = 0 AndAlso Guest.Size() = 0, 0, 1)
    End Function
End Module
