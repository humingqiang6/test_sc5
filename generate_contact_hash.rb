#!/usr/bin/env ruby

# Crear un hash con información de contacto
contact_info = {
  "nombre" => "Juan Pérez",
  "email" => "juan.perez@example.com",
  "telefono" => "+1234567890",
  "direccion" => "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
random_filename = "contact_info_#{rand(1000..9999)}.rb"

# Guardar el hash en el archivo
File.open(random_filename, 'w') do |file|
  file.puts "# Información de contacto generada automáticamente"
  file.puts "contact_info = #{contact_info}"
end

puts "Hash de contacto guardado en: #{random_filename}"