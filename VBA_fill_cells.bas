Sub FillCellsUsingLoop()
    ' 声明变量
    Dim i As Integer
    Dim j As Integer
    Dim rowCount As Integer
    Dim colCount As Integer
    
    ' 设置要填充的行数和列数
    rowCount = 10
    colCount = 5
    
    ' 使用嵌套循环填充单元格
    For i = 1 To rowCount
        For j = 1 To colCount
            ' 在单元格中填入值，例如：填入行号和列号的组合
            Cells(i, j).Value = "R" & i & "C" & j
        Next j
    Next i
    
    ' 添加一些格式设置
    With Range(Cells(1, 1), Cells(rowCount, colCount))
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' 设置背景色
    End With
    
    MsgBox "单元格填充完成！填充了 " & rowCount & " 行 " & colCount & " 列的数据。"
End Sub

Sub FillCellsNumeric()
    ' 填充数字序列的另一个示例
    Dim i As Integer
    
    For i = 1 To 20
        Cells(i, 1).Value = i
        Cells(i, 2).Value = i * 2
        Cells(i, 3).Value = i * i
    Next i
    
    MsgBox "数字序列填充完成！"
End Sub