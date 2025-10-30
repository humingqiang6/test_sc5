import random
import string
import time

def generar_nombre_aleatorio():
    """Genera un nombre de archivo aleatorio basado en tiempo y caracteres aleatorios"""
    tiempo = int(time.time() * 1000)  # milisegundos desde epoch
    letras_aleatorias = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"vector_{tiempo}_{letras_aleatorias}.txt"

def main():
    # Crear una lista (equivalente a un vector en Rust) y añadir elementos
    vec = []
    vec.append(1)
    vec.append(2)
    vec.append(3)
    vec.append(4)
    vec.append(5)

    # Mostrar los elementos de la lista
    print(f"Elementos del vector: {vec}")

    # Generar un nombre de archivo aleatorio
    nombre_archivo = generar_nombre_aleatorio()

    # Guardar la lista en el archivo
    with open(nombre_archivo, 'w') as archivo:
        archivo.write(str(vec))
    
    print(f"Vector guardado en: {nombre_archivo}")

if __name__ == "__main__":
    main()