# Armazenamento de Dados de Planilha em Array VBA

Este projeto contém um exemplo de código VBA que demonstra como:

1. Ler dados de uma planilha Excel para um array
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos incluídos:

- `SaveSheetDataToArray.vba`: Código VBA com as funções necessárias
- `exemplo_planilha_dados.xlsm`: Arquivo Excel com macros habilitadas (modelo)

## Como usar:

1. Abra o arquivo `exemplo_planilha_dados.xlsm` no Excel
2. Pressione `ALT + F11` para abrir o editor VBA
3. Insira um novo módulo (`Inserir > Módulo`)
4. Cole o conteúdo do arquivo `SaveSheetDataToArray.vba`
5. Execute a sub `ExemploComDados()` para testar com dados de exemplo
6. Ou execute `SaveSheetDataToArray()` para processar dados da planilha ativa

## Funcionalidades:

- Lê automaticamente todas as linhas e colunas com dados
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório no formato: `dados_planilha_yyyymmdd_hhmmss_numero.txt`
- Salva os dados em formato tabulado em um arquivo de texto
- Exibe mensagem de confirmação após salvar

O nome do arquivo inclui data/hora e número aleatório para garantir unicidade.