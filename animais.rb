class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Som genérico do animal"
  end

  def info
    "Nome: #{@nome}"
  end
end

class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)
    @raca = raca
  end

  def fazer_som
    "Au au! (latido)"
  end

  def info
    super + ", Raça: #{@raca}"
  end
end

class Gato < Animal
  def initialize(nome, cor)
    super(nome)
    @cor = cor
  end

  def fazer_som
    "Miau! (miado)"
  end

  def info
    super + ", Cor: #{@cor}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
gato = Gato.new("Mimi", "Branco")

puts cachorro.info
puts cachorro.fazer_som

puts gato.info
puts gato.fazer_som
