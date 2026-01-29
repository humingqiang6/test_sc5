# Ejemplo de recurso AWS EC2 Instance (para demostración)
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
}

# Salida para mostrar la IP pública
output "public_ip" {
  description = "IP pública de la instancia EC2"
  value       = aws_instance.example.public_ip
}
