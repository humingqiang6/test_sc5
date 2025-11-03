# Crear un array con elementos aleatorios
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(random_filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{random_filename}"