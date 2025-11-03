import random

# Crear un array con elementos aleatorios
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Ordenar el array
sorted_array = sorted(array)

# Generar un nombre de archivo aleatorio
random_filename = f"sorted_array_{random.randint(1, 1000000)}.txt"

# Guardar el array ordenado en el archivo
with open(random_filename, 'w') as f:
    f.write(", ".join(map(str, sorted_array)))

print(f"Array ordenado guardado en: {random_filename}")