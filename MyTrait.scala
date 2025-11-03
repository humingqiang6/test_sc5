trait MyTrait {
  // Método abstrato (não tem implementação)
  def abstractMethod(x: Int): String
  
  // Método concreto (tem implementação)
  def concreteMethod(): String = {
    "Este é um método concreto no trait"
  }
  
  // Outro método abstrato
  def anotherAbstractMethod(a: String, b: Int): Boolean
  
  // Outro método concreto
  def anotherConcreteMethod(): Int = {
    42
  }
}

// Exemplo de como usar o trait
class MyClass extends MyTrait {
  def abstractMethod(x: Int): String = {
    s"Valor recebido: $x"
  }
  
  def anotherAbstractMethod(a: String, b: Int): Boolean = {
    a.length > b
  }
}