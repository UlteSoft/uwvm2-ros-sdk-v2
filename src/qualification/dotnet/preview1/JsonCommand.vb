' Copyright (c) UlteSoft. Licensed under the APL-2.0 License.
Option Strict On
Option Infer On

Imports System
Imports System.Diagnostics
Imports System.Text.Json

Module JsonCommand
    Public Function Main(args As String()) As Integer
        Dim start = Stopwatch.GetTimestamp()
        Dim sum As Long = 0
        For i As Integer = 0 To 19999
            Using document = JsonDocument.Parse("{""samples"":[0,1,2,3],""multiplier"":1}")
                Dim root = document.RootElement
                sum += CLng(root.GetProperty("samples")(2).GetInt32() * (i \ 2) +
                            (i Mod 2) * root.GetProperty("multiplier").GetInt32())
            End Using
        Next
        If sum <> 199990000L Then Return 4

        Dim nanoseconds = CLng(Stopwatch.GetElapsedTime(start).TotalMilliseconds * 1000000.0)
        Console.WriteLine("wros-vb-json proof=" & sum & " clock-ns=" & nanoseconds)
        Return If(nanoseconds > 0L, 0, 5)
    End Function
End Module
