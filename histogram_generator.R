# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", prefix = "histogram_", file_ext = "png") {
  # Se não for fornecido um conjunto de dados, gerar dados aleatórios normais
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 10)
  }
  
  # Gerar um nome de arquivo aleatório
  random_suffix <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  filename <- paste0(output_dir, "/", prefix, random_suffix, ".", file_ext)
  
  # Criar o histograma e salvar no arquivo
  if (file_ext == "png") {
    png(filename, width = 800, height = 600)
  } else if (file_ext == "jpeg" || file_ext == "jpg") {
    jpeg(filename, width = 800, height = 600)
  } else if (file_ext == "pdf") {
    pdf(filename, width = 8, height = 6)
  } else {
    stop("Extensão de arquivo não suportada. Use 'png', 'jpeg', 'jpg' ou 'pdf'.")
  }
  
  hist(data, 
       main = "Histograma Gerado", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o nome do arquivo gerado
  return(filename)
}

# Exemplo de uso:
# arquivo_gerado <- generate_histogram()
# print(paste("Histograma salvo em:", arquivo_gerado))