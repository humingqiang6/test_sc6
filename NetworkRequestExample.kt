import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络数据
        "Network response data at ${Date()}\nThis is a sample response from a network request."
    }
}

// 将内容保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: $randomFileName")
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("Starting network request...")
    
    try {
        // 发起网络请求
        val result = fetchNetworkData()
        println("Network request completed with result:\n$result")
        
        // 创建要保存的内容
        val fileContent = """
            // Generated file with network response
            fun getNetworkResponse(): String {
                return "${result.replace("\n", "\\n")}"
            }
            
            fun main() {
                println(getNetworkResponse())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(fileContent)
        println("Successfully created file: $fileName")
    } catch (e: Exception) {
        println("Error during network request: ${e.message}")
    }
}