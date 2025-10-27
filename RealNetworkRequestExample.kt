import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用协程发起真实的网络请求
suspend fun fetchRealNetworkData(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 使用示例API获取数据
            val url = URL("https://httpbin.org/get?tool=kotlin-coroutines")
            val response = url.readText()
            "Network request successful at ${Date()}\nResponse size: ${response.length} characters\nResponse preview: ${response.take(100)}..."
        } catch (e: Exception) {
            "Network request failed: ${e.message}"
        }
    }
}

// 将内容保存到随机命名的.kt文件中
fun generateRandomKtFile(content: String): String {
    val randomFileName = "Generated_${System.currentTimeMillis()}_${UUID.randomUUID().toString().substring(0, 8)}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: $randomFileName")
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("Starting network request using Kotlin Coroutines...")
    
    try {
        // 发起网络请求
        val result = fetchRealNetworkData()
        println("Network request completed!")
        println("Result: $result")
        
        // 创建要保存到文件的内容
        val fileContent = """// This file was generated at ${Date()}
            
            fun getNetworkResponse(): String {
                return \"\"\"$result\"\"\"
            }
            
            fun main() {
                println("Network response from generated file:")
                println(getNetworkResponse())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val fileName = generateRandomKtFile(fileContent)
        println("\nSuccessfully created random .kt file: $fileName")
        
        // 验证文件是否存在
        val createdFile = File(fileName)
        if (createdFile.exists()) {
            println("Verification: File ${fileName} exists and contains ${createdFile.length()} characters")
        }
    } catch (e: Exception) {
        println("Error during execution: ${e.message}")
        e.printStackTrace()
    }
}