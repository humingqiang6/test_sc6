import kotlinx.coroutines.*
import java.io.File
import java.net.URL

// 简单的网络请求示例，使用Kotlin协程
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 示例网络请求 - 获取GitHub API数据
            val url = URL("https://api.github.com/users/octocat")
            val connection = url.openConnection()
            connection.setRequestProperty("User-Agent", "Kotlin-App")
            val response = connection.getInputStream().bufferedReader().readText()
            response
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 使用协程发起网络请求
    val result = async { fetchDataFromNetwork() }
    
    // 等待结果并打印
    val data = result.await()
    println("网络请求结果:")
    println(data)
    
    // 保存结果到随机命名的.kt文件
    val randomFileName = "NetworkResult_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    file.writeText("// 网络请求结果保存于: ${System.currentTimeMillis()}\n")
    file.appendText("val networkResponse = \"\"\"$data\"\"\"\n")
    
    println("结果已保存到文件: $randomFileName")
}