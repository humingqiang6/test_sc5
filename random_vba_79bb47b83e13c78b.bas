' VBA function to calculate the sum of a range of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range as input and returns the sum of all cells in that range
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that accepts a range as a string reference
Function SumCellRange(cellRange As String) As Double
    ' This function takes a string representing a range (e.g. "A1:A10") and returns the sum
    Dim rng As Range
    Set rng = Range(cellRange)
    SumCellRange = Application.WorksheetFunction.Sum(rng)
End Function

' Example usage:
' To use these functions in Excel:
' =SumCells(A1:A10)
' =SumCellRange("B1:B5")