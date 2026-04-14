# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(vector) {
  # Verificar que el input es numérico
  if (!is.numeric(vector)) {
    stop("El vector debe contener valores numéricos")
  }
  
  # Verificar que el vector no esté vacío
  if (length(vector) == 0) {
    stop("El vector no puede estar vacío")
  }
  
  # Calcular la media
  media <- mean(vector)
  
  # Calcular la suma de las diferencias al cuadrado
  suma_diferencias_cuadrado <- sum((vector - media)^2)
  
  # Calcular la varianza (usando n-1 para muestra)
  varianza <- suma_diferencias_cuadrado / (length(vector) - 1)
  
  # Calcular la desviación estándar
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso:
# datos <- c(1, 2, 3, 4, 5)
# resultado <- calcular_desviacion_estandar(datos)
# print(paste("Desviación estándar:", resultado))
