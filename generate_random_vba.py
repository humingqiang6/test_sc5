import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """生成随机的VBA文件名"""
    # 获取当前时间戳作为基础
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    
    # 生成随机字符串
    random_str = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    
    # 组合文件名
    filename = f"ExcelFillCells_{timestamp}_{random_str}.vba"
    return filename

def create_random_vba_file():
    # VBA代码内容
    vba_code = '''Sub FillCellsUsingLoop()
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
End Sub'''

    # 生成随机文件名
    random_filename = generate_random_vba_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    # 写入文件
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到随机命名的文件: {filepath}")
    return filepath

if __name__ == "__main__":
    created_file = create_random_vba_file()
    print(f"成功创建随机命名的VBA文件: {created_file}")