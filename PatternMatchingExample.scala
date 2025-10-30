object PatternMatchingExample extends App {
  def matchExample(input: Any): String = input match {
    case x: Int if x > 0 => s"Positive integer: $x"
    case 0 => "Zero"
    case x: Int => s"Negative integer: $x"
    case x: String if x.nonEmpty => s"Non-empty string: $x"
    case "" => "Empty string"
    case List(1, 2, 3) => "List containing 1, 2, 3"
    case head :: tail => s"List with head: $head and tail: $tail"
    case (a, b) => s"Tuple with elements: $a and $b"
    case Some(value) => s"Some containing: $value"
    case None => "None"
    case _ => "Unknown value"
  }

  // Ejemplos de uso
  println(matchExample(5))           // Positive integer: 5
  println(matchExample(-3))          // Negative integer: -3
  println(matchExample(0))           // Zero
  println(matchExample("Hello"))     // Non-empty string: Hello
  println(matchExample(""))          // Empty string
  println(matchExample(List(1, 2, 3))) // List containing 1, 2, 3
  println(matchExample(List(4, 5, 6))) // List with head: 4 and tail: List(5, 6)
  println(matchExample((10, 20)))    // Tuple with elements: 10 and 20
  println(matchExample(Some("test"))) // Some containing: test
  println(matchExample(None))        // None
  println(matchExample(Map()))       // Unknown value
}