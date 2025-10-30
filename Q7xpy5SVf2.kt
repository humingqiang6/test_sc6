fun filterStrings(stringList: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return stringList.filter(filterCondition)
}

// Пример использования:
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "filter")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Выведет: [programming]
}