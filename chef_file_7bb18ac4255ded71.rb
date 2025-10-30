# Recurso Chef para gestionar archivos
file '/tmp/ejemplo.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de uso de la propiedad 'backup' para crear copias de seguridad
file '/etc/motd' do
  content 'Bienvenido al sistema gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  backup 5  # Mantiene 5 copias de seguridad
  action :create
end

# Ejemplo de eliminación de un archivo
file '/tmp/archivo_a_eliminar.txt' do
  action :delete
end

# Ejemplo de creación de un archivo con contenido dinámico
file '/tmp/timestamp.txt' do
  content "Archivo creado en: #{Time.now}"
  action :create
end