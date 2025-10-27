' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers
    With ws.Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns("A:Z").AutoFit
    
    ' Add borders
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any)
    Dim cell As Range
    For Each cell In ws.Range("A1:Z" & lastRow).SpecialCells(xlCellTypeConstants, xlNumbers)
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format the first column as text if needed
    ws.Columns(1).NumberFormat = "@"
    
    ' Add a title
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    ws.Range("A1").Font.Size = 14
    ws.Range("A1").Font.Bold = True
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub