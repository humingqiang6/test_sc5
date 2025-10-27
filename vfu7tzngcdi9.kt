import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client")
            
            val responseCode = connection.responseCode
            println("Response Code: $responseCode")
            
            val response = if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                reader.use { it.readText() }
            } else {
                "Error: HTTP $responseCode"
            }
            
            connection.disconnect()
            response
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 使用协程发起多个并发网络请求
     */
    suspend fun performMultipleRequests() {
        println("发起多个并发网络请求...")
        
        val urls = listOf(
            "https://httpbin.org/get",
            "https://httpbin.org/headers",
            "https://jsonplaceholder.typicode.com/posts/1"
        )
        
        // 使用async发起并发请求
        val deferredResults = urls.map { url ->
            async { performNetworkRequest(url) }
        }
        
        // 等待所有请求完成
        val results = deferredResults.awaitAll()
        
        results.forEachIndexed { index, result ->
            println("请求 $index 结果: ${result.take(200)}...") // 只显示前200个字符
        }
    }
}

/**
 * 主函数
 */
suspend fun main() {
    val networkExample = NetworkRequestWithCoroutines()
    
    println("开始网络请求示例...")
    
    // 发起单个网络请求
    println("\n1. 单个网络请求示例:")
    val singleResult = networkExample.performNetworkRequest("https://httpbin.org/get")
    println("单个请求结果: ${singleResult.take(200)}...")
    
    // 发起多个并发请求
    println("\n2. 多个并发网络请求示例:")
    networkExample.performMultipleRequests()
    
    println("\n网络请求示例完成!")
}

// 如果需要在非协程上下文中运行，可以使用runBlocking
fun mainBlocking() {
    runBlocking {
        main()
    }
}