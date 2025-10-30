import random
import string
import os

def generate_random_vba_file():
    # Define the VBA macro code
    vba_code = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Turn off screen updating for faster execution
    Application.ScreenUpdating = False
    Application.Calculation = xlCalculationManual
    
    ' Format headers (assuming first row contains headers)
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Format alternating rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format borders
    With Range(Cells(1, 1), Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format date columns if any are detected
    Dim j As Long
    For j = 1 To lastCol
        If IsDate(Cells(2, j).Value) Then
            Columns(j).NumberFormat = "mm/dd/yyyy"
        End If
    Next j
    
    ' Add filter to headers
    Range(Cells(1, 1), Cells(1, lastCol)).Select
    Selection.AutoFilter
    
    ' Format totals row if there are numbers in the data
    With Range(Cells(lastRow + 1, 1), Cells(lastRow + 1, lastCol))
        .Font.Bold = True
        .Interior.Color = RGB(217, 225, 242) ' Light blue
    End With
    
    ' Turn screen updating back on
    Application.ScreenUpdating = True
    Application.Calculation = xlCalculationAutomatic
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub'''

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    
    # Write the VBA code to the randomly named file
    with open(random_name, 'w') as f:
        f.write(vba_code)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()