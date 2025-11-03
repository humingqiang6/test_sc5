class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, groups = [])
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end
    
    @users[username] = {
      password: password,
      groups: groups,
      created_at: Time.now
    }
    
    puts "Usuario #{username} creado exitosamente."
    true
  end

  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def list_users
    puts "Usuarios del sistema:"
    @users.each_key { |username| puts "- #{username}" }
    @users.keys
  end

  def user_exists?(username)
    @users.key?(username)
  end

  def add_user_to_group(username, group)
    if @users.key?(username)
      @users[username][:groups] << group unless @users[username][:groups].include?(group)
      puts "Usuario #{username} añadido al grupo #{group}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def get_user_groups(username)
    if @users.key?(username)
      @users[username][:groups]
    else
      nil
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("john", "password123", ["users"])
  puppet.create_user("mary", "password456", ["users", "developers"])
  puppet.create_user("admin", "adminpass", ["users", "sudo"])
  
  # Listar usuarios
  puppet.list_users
  
  # Añadir usuario a un grupo
  puppet.add_user_to_group("john", "developers")
  
  # Ver grupos de un usuario
  puts "Grupos de john: #{puppet.get_user_groups("john")}"
  
  # Verificar si un usuario existe
  puts "¿Existe john? #{puppet.user_exists?("john")}"
  puts "¿Existe peter? #{puppet.user_exists?("peter")}"
  
  # Eliminar un usuario
  puppet.delete_user("mary")
  puppet.list_users
end