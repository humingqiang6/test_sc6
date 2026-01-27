// Создаем замыкание для фильтрации списка чисел
def filterClosure = { list ->
    list.findAll { it > 5 }
}

// Пример использования
def numbers = [1, 3, 5, 7, 9, 2, 8]
def filtered = filterClosure(numbers)
println "Original: $numbers"
println "Filtered (greater than 5): $filtered"

// Сохраняем замыкание в файл с случайным именем
import java.nio.file.Files
import java.nio.file.Paths

String randomFileName = "closure_${System.currentTimeMillis()}_${(1000 + (Math.random() * 9000)).toInteger()}.groovy"
Files.write(Paths.get(randomFileName), """
// Generated closure file
def filterClosure = { list ->
    list.findAll { it > 5 }
}
""".bytes)

println "Closure saved to file: ${randomFileName}"
