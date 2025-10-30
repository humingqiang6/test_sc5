object PatternMatchingExample extends App {
  def matchExample(x: Any): String = x match {
    case i: Int if i > 0 => s"Es un número entero positivo: $i"
    case i: Int => s"Es un número entero: $i"
    case s: String if s.nonEmpty => s"Es una cadena no vacía: $s"
    case s: String => "Es una cadena vacía"
    case true => "Es el valor booleano verdadero"
    case false => "Es el valor booleano falso"
    case null => "Es null"
    case _ => "Es de otro tipo"
  }

  // Ejemplos de uso
  println(matchExample(42))
  println(matchExample(-5))
  println(matchExample("Hola"))
  println(matchExample(""))
  println(matchExample(true))
  println(matchExample(false))
  println(matchExample(null))
  println(matchExample(List(1, 2, 3)))
}