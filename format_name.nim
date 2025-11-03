import std/[strutils, random, times]

# Inicializar el generador de números aleatorios
randomize()

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let timestamp = int(epochTime())
  let randomNum = rand(100000..999999)
  return "nombre_formateado_" & $timestamp & "_" & $randomNum & ".txt"

# Función para formatear el nombre completo
proc formatFullName(fullName: string): string =
  let parts = fullName.strip().split(' ')
  var formattedName = ""
  for i, part in parts:
    if i > 0:
      formattedName.add(" ")
    formattedName.add(capitalizeAscii(part))
  return formattedName

# Nombre completo de ejemplo
let nombre = "juan perez"
let nombreFormateado = formatFullName(nombre)

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(fileName, nombreFormateado)

echo "Nombre formateado: ", nombreFormateado
echo "Guardado en archivo: ", fileName