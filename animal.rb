class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, sou #{@nome}"
  end
end

class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro late: Au au!"
  end

  def apresentar
    "#{super} e sou um cachorro da raça #{@raca}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.apresentar
puts cachorro.fazer_som