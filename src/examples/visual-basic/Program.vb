Option Strict On
Imports System

Module Samples
    Public Function Main() As Integer
        Dim samples As Integer() = {3, 5, 7}
        Dim total As Integer = 0
        For Each sample As Integer In samples
            total += sample
        Next
        Console.WriteLine("Visual Basic sample total: " & total.ToString())
        Return If(total = 15, 0, 1)
    End Function
End Module
