import java.util.*

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder("Request_")
    
    repeat(10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    fileName.append(".kt")
    return fileName.toString()
}

fun main() {
    println("生成的随机文件名示例:")
    repeat(5) {
        println(generateRandomFileName())
    }
}