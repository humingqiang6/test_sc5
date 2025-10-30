' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (assuming column A might contain dates)
    On Error Resume Next
    ws.Columns("A:A").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Format currency columns (assuming column B might contain currency)
    On Error Resume Next
    ws.Columns("B:B").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Subroutine to run the formatting automatically when the sheet is activated
Private Sub Worksheet_Activate()
    ' Uncomment the next line if you want formatting to apply automatically
    ' Call FormatExcelSheet
End Sub