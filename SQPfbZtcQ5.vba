Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as a special case
    With ws.Columns(1)
        .ColumnWidth = 20
        .HorizontalAlignment = xlLeft
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places if they're not dates
            If Not IsDate(cell.Value) Then
                cell.NumberFormat = "0.00"
            End If
        End If
    Next cell
    
    ' Add a title at the top
    ws.Range("A1").Value = "FORMATTED DATA"
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation, "Format Complete"
End Sub