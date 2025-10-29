import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

// 模拟网络请求的协程函数
suspend fun fetchDataFromNetwork(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/get") // 示例API
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin App")

        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        reader.use { it.lines().forEach { line -> response.append(line).append("\n") } }

        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val deferredResponse = async { fetchDataFromNetwork() }
    
    // 等待结果
    val result = deferredResponse.await()
    
    println("网络请求结果:")
    println(result)
    
    // 保存结果到文件
    val fileName = "network_response_${(1000..9999).random()}.txt"
    kotlinx.coroutines.withContext(Dispatchers.IO) {
        java.io.File(fileName).writeText(result)
        println("结果已保存到文件: $fileName")
    }
}