trait ExampleTrait {
  // Método abstrato - não tem implementação
  def process(value: String): Int
  
  // Método concreto - tem implementação
  def greet(name: String): String = {
    s"Hello, $name!"
  }
  
  // Outro método abstrato
  def calculate(x: Double, y: Double): Double
  
  // Outro método concreto
  def getDefaultMessage(): String = {
    "This is a default message from the trait"
  }
  
  // Mais um método concreto que pode usar outros métodos
  def processWithDefault(value: String): String = {
    val result = process(value)
    s"Processed result: $result"
  }
}

// Exemplo de classe que implementa o trait
class ExampleImpl extends ExampleTrait {
  def process(value: String): Int = {
    value.length
  }
  
  def calculate(x: Double, y: Double): Double = {
    x * y
  }
}