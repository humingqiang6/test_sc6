object PatternMatchingExample {
  def matchPattern(x: Any): String = x match {
    case 1 => "Uno"
    case 2 => "Dos"
    case 3 => "Tres"
    case s: String => s"Es una cadena: $s"
    case n: Int if n > 10 => s"Es un número mayor que 10: $n"
    case _: Double => "Es un número decimal"
    case _ => "No coincide con ningún patrón"
  }

  def main(args: Array[String]): Unit = {
    println(matchPattern(1))
    println(matchPattern("Hola"))
    println(matchPattern(15))
    println(matchPattern(3.14))
    println(matchPattern('A'))
  }
}