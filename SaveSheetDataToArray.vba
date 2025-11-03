Sub SaveSheetDataToArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim conteudoArquivo As String
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Obter a planilha ativa
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Determinar o intervalo de dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Carregar dados da planilha para o array
    If ultimaLinha > 1 Or ultimaColuna > 1 Then
        dados = ws.Range(ws.Cells(1, 1), ws.Cells(ultimaLinha, ultimaColuna)).Value
    Else
        ' Se houver apenas uma célula
        ReDim dados(1 To 1, 1 To 1)
        dados(1, 1) = ws.Cells(1, 1).Value
    End If
    
    ' Converter array para string para salvar no arquivo
    conteudoArquivo = ""
    For i = LBound(dados, 1) To UBound(dados, 1)
        For j = LBound(dados, 2) To UBound(dados, 2)
            conteudoArquivo = conteudoArquivo & dados(i, j)
            If j < UBound(dados, 2) Then
                conteudoArquivo = conteudoArquivo & vbTab
            End If
        Next j
        conteudoArquivo = conteudoArquivo & vbCrLf
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "dados_planilha_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar conteúdo no arquivo
    Dim fileNum As Integer
    fileNum = FreeFile
    Open caminhoArquivo For Output As #fileNum
    Print #fileNum, conteudoArquivo;
    Close #fileNum
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

' Função auxiliar para demonstração (caso queira testar com dados específicos)
Sub ExemploComDados()
    ' Criar dados de exemplo
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Adicionar dados de exemplo à planilha
    ws.Cells.Clear ' Limpar planilha antes
    ws.Range("A1").Value = "Nome"
    ws.Range("B1").Value = "Idade"
    ws.Range("C1").Value = "Cidade"
    ws.Range("A2").Value = "João"
    ws.Range("B2").Value = 30
    ws.Range("C2").Value = "São Paulo"
    ws.Range("A3").Value = "Maria"
    ws.Range("B3").Value = 25
    ws.Range("C3").Value = "Rio de Janeiro"
    ws.Range("A4").Value = "Pedro"
    ws.Range("B4").Value = 35
    ws.Range("C4").Value = "Belo Horizonte"
    
    ' Chamar a função para salvar os dados
    Call SaveSheetDataToArray
End Sub