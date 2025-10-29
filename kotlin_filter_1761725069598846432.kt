/**
 * Функция для фильтрации списка строк
 * @param strings список строк для фильтрации
 * @param predicate функция-предикат для определения, какие строки оставить
 * @return отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Пример использования:
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "code")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Отфильтрованные строки: $filtered")
    
    val filteredByPrefix = filterStrings(strings) { it.startsWith("k") }
    println("Строки, начинающиеся с 'k': $filteredByPrefix")
}