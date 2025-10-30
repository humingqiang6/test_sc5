' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    Dim lastRow As Long
    Dim lastCol As Long
    
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the used range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format numbers in columns with currency or number formatting where appropriate
    Dim cell As Range
    For Each cell In ws.Range(ws.Cells(2, 1), ws.Cells(lastRow, lastCol))
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Check if the column might be a currency column (simple heuristic)
            If InStr(LCase(cell.Offset(-1, 0).Value), "price") > 0 Or _
               InStr(LCase(cell.Offset(-1, 0).Value), "cost") > 0 Or _
               InStr(LCase(cell.Offset(-1, 0).Value), "amount") > 0 Or _
               InStr(LCase(cell.Offset(-1, 0).Value), "revenue") > 0 Then
                cell.NumberFormat = "$#,##0.00"
            Else
                ' General number format for numeric values
                If cell.Value = Int(cell.Value) Then
                    cell.NumberFormat = "#,##0"
                Else
                    cell.NumberFormat = "#,##0.00"
                End If
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub