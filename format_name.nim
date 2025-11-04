import strutils, random, os

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generar un nombre de archivo aleatorio
proc generateRandomFileName(extension: string): string =
  result = "formatted_name_" & rand(1000000).intToStr & extension

# Nombre completo a formatear
let firstName = "juan"
let lastName = "perez"
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName(".txt")

# Guardar el nombre formateado en el archivo
writeFile(fileName, fullName)
echo "Nombre formateado guardado en: ", fileName