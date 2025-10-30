Function CalcularIVA(importe As Double, tasaIVA As Double) As Double
    ' Esta función calcula el IVA sobre un importe dado
    ' Parámetros:
    ' - importe: El monto base sobre el cual se calculará el IVA
    ' - tasaIVA: La tasa de IVA (por ejemplo, 0.19 para 19%)
    
    Dim iva As Double
    iva = importe * tasaIVA
    CalcularIVA = iva
End Function

Function CalcularTotalConIVA(importe As Double, tasaIVA As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    ' - importe: El monto base sobre el cual se calculará el IVA
    ' - tasaIVA: La tasa de IVA (por ejemplo, 0.19 para 19%)
    
    Dim iva As Double
    iva = importe * tasaIVA
    CalcularTotalConIVA = importe + iva
End Function