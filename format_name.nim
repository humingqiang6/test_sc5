import std/strutils
import std/random
import std/os

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generar un nombre de archivo aleatorio
proc generateRandomFileName(extension: string): string =
  result = "nombre_formateado_" & rand(1000000).intToStr & extension

# Nombre completo a formatear
let nombreCompleto = formatFullName("juan", "perez")

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName(".txt")

# Guardar el nombre formateado en el archivo
writeFile(fileName, nombreCompleto)

echo "Nombre formateado: ", nombreCompleto
echo "Nombre del archivo: ", fileName