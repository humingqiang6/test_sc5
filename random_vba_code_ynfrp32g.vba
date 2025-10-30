' VBA code to fill Excel cells using loops
Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    
    ' Fill cells in a range using nested loops
    ' This example fills a 10x5 grid with values
    For i = 1 To 10
        For j = 1 To 5
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    ' Alternative example: Fill a single column with numbers
    For i = 1 To 20
        Cells(i, 6).Value = i * 10
    Next i
    
    ' Another example: Fill diagonal cells
    For i = 1 To 10
        Cells(i, i + 6).Value = "Diagonal " & i
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub