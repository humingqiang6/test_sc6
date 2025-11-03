' Function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add to total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function using Excel's built-in SUM if you prefer
Function SumCellsSimple(rng As Range) As Double
    SumCellsSimple = Application.WorksheetFunction.Sum(rng)
End Function