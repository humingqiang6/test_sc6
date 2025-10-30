# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la media
  media <- mean(datos)
  
  # Calcular las diferencias al cuadrado
  diferencias_cuadrado <- (datos - media)^2
  
  # Calcular la varianza (usando n-1 para desviación estándar muestral)
  varianza <- sum(diferencias_cuadrado) / (length(datos) - 1)
  
  # Calcular la desviación estándar como la raíz cuadrada de la varianza
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso
datos_ejemplo <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
resultado <- calcular_desviacion_estandar(datos_ejemplo)
print(paste("La desviación estándar es:", resultado))