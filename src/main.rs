use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vec = Vec::new();
    vec.push(1);
    vec.push(2);
    vec.push(3);
    vec.push(4);
    vec.push(5);

    // Mostrar los elementos del vector
    println!("Elementos del vector: {:?}", vec);

    // Generar un nombre de archivo aleatorio basado en el tiempo
    let tiempo = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener el tiempo")
        .as_millis();
    let nombre_archivo = format!("vector_{}.txt", tiempo);

    // Guardar el vector en el archivo
    let mut archivo = File::create(&nombre_archivo)
        .expect("No se pudo crear el archivo");

    writeln!(archivo, "{:?}", vec)
        .expect("No se pudo escribir en el archivo");

    println!("Vector guardado en: {}", nombre_archivo);
}