Option Strict On
Public Module UwRosV2VbObs
    Private ReadOnly Layout As Integer()() = New Integer()() {New Integer() {8, 1, 0}, New Integer() {4, 1, 2}, New Integer() {8, -1, 0}, New Integer() {8, -1, 0}, New Integer() {8, 3, 0}, New Integer() {8, 3, 0}, New Integer() {8, 4, 0}, New Integer() {8, 1, 0}, New Integer() {8, 1, 0}, New Integer() {8, 3, 0}, New Integer() {8, 3, 0}}
    Private Function Word(b As Byte(), off As Integer, w As Integer, big As Boolean) As ULong
        Dim res As ULong = 0UL
        For i As Integer = 0 To w - 1
            Dim idx As Integer = If(big, off + w - 1 - i, off + i)
            res = res Or (CULng(b(idx)) << (8 * i))
        Next
        Return res
    End Function
    Public Function Project(data As Byte(), len As Integer, fmt As Integer, wanted As Integer, index As Integer, ByRef resOut As ULong) As Boolean
        Dim offset As Integer = 0
        Return ProjectAt(data, len, fmt, wanted, index, resOut, offset)
    End Function
    Friend Function ProjectAt(data As Byte(), len As Integer, fmt As Integer, wanted As Integer, index As Integer, ByRef resOut As ULong, ByRef offset As Integer) As Boolean
        offset = 0
        resOut = 0UL
        If data Is Nothing OrElse len < 0 OrElse len > data.Length OrElse index < 0 Then Return False
        Dim cdr As Boolean = (fmt = 1) OrElse (fmt = 3 AndAlso len <> 32)
        Dim big As Boolean = (fmt = 2)
        Dim prefix As Integer = 0, tail As Integer = 0
        If cdr Then
            If len < 4 OrElse data(0) <> 0 OrElse data(1) > 1 OrElse data(2) <> 0 OrElse data(3) > 3 Then Return False
            big = (data(1) = 0) : prefix = 4 : tail = data(3)
        ElseIf fmt = 2 Then
            If len < 8 OrElse Word(data, 0, 8, True) <> &H4ABEC52F17EDD11FUL Then Return False
            prefix = 8
        End If
        Dim bodyLen As Integer = len - prefix, off As Integer = 0, saved As Integer = 0
        Dim val As ULong = 0UL, found As Boolean = False
        For j As Integer = 0 To Layout.Length - 1
            Dim fw As Integer = Layout(j)(0), fr As Integer = Layout(j)(1), fk As Integer = Layout(j)(2), count As Integer = 0
            If fw <> 0 AndAlso fw <> 1 AndAlso fw <> 2 AndAlso fw <> 4 AndAlso fw <> 8 Then Return False
            If fr > 0 Then
                count = fr
            ElseIf fr = 0 Then
                Dim pad As Integer = If(cdr, (4 - (off And 3)) And 3, 0)
                If pad > bodyLen - off Then Return False
                off += pad
                If 4 > bodyLen - off Then Return False
                Dim c As ULong = Word(data, prefix + off, 4, big) : off += 4
                If c > &H7FFFFFFFUL Then Return False
                count = CInt(c)
            ElseIf fr = -1 Then
                count = saved
            Else
                If fw = 0 OrElse fr = -32768 Then Return False
                Dim stride As Integer = (-1 - fr) * fw
                If stride <= 0 OrElse (bodyLen - off) Mod stride <> 0 Then Return False
                count = (bodyLen - off) \ fw
            End If
            If fw = 0 Then
                For s As Integer = 0 To count - 1
                    Dim pad As Integer = If(cdr, (4 - (off And 3)) And 3, 0)
                    If pad > bodyLen - off Then Return False
                    off += pad
                    If 4 > bodyLen - off Then Return False
                    Dim sl As ULong = Word(data, prefix + off, 4, big) : off += 4
                    If sl > CULng(bodyLen - off) Then Return False
                    Dim slen As Integer = CInt(sl)
                    If cdr AndAlso (slen = 0 OrElse data(prefix + off + slen - 1) <> 0) Then Return False
                    off += slen
                Next
                Continue For
            End If
            If count = 0 Then Continue For
            Dim pad2 As Integer = If(cdr, (fw - (off And (fw - 1))) And (fw - 1), 0)
            If pad2 > bodyLen - off Then Return False
            off += pad2
            If count > (bodyLen - off) \ fw Then Return False
            Dim baseOff As Integer = prefix + off : off += count * fw
            If fk = 2 Then
                If fw <> 4 Then Return False
                Dim sc As ULong = Word(data, baseOff, 4, big)
                If sc > &H7FFFFFFFUL Then Return False
                saved = CInt(sc)
            ElseIf fk = 1 Then
                For k As Integer = 0 To count * fw - 1
                    If data(baseOff + k) > 1 Then Return False
                Next
            End If
            If j = wanted AndAlso index < count Then
                val = Word(data, baseOff + index * fw, fw, big) : found = True
                offset = baseOff + index * fw
            End If
        Next
        Dim left As Integer = bodyLen - off, expTail As Integer = (4 - (off And 3)) And 3
        If Not found OrElse left <> tail OrElse (tail <> 0 AndAlso tail <> expTail) Then Return False
        resOut = val : Return True
    End Function
    Public Function SampleFrame() As Byte()
        Return New Byte() {74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    End Function
End Module
