# Classe base Veiculo
class Veiculo
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def descricao
    "Este é um veículo da marca #{@marca}, modelo #{@modelo}"
  end

  def tipo_combustivel
    "Tipo de combustível: variado"
  end
end

# Classe derivada Carro que herda de Veiculo
class Carro < Veiculo
  def initialize(marca, modelo, portas)
    super(marca, modelo)  # Chama o construtor da classe pai
    @portas = portas
  end

  # Sobrescrita do método descricao
  def descricao
    "Este é um carro da marca #{@marca}, modelo #{@modelo} com #{@portas} portas"
  end

  # Sobrescrita do método tipo_combustivel
  def tipo_combustivel
    "Tipo de combustível: gasolina, álcool ou flex"
  end

  # Método adicional específico da classe Carro
  def quantidade_portas
    "Número de portas: #{@portas}"
  end
end

# Exemplo de uso
carro = Carro.new("Fiat", "Uno", 2)
puts carro.descricao          # Método sobrescrito
puts carro.tipo_combustivel   # Método sobrescrito
puts carro.quantidade_portas  # Método específico da classe Carro

# Demonstração de herança
veiculo = Veiculo.new("Generico", "Modelo X")
puts veiculo.descricao        # Método da classe pai
puts veiculo.tipo_combustivel # Método da classe pai