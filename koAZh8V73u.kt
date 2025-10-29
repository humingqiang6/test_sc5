import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 使用协程发起网络请求的函数
suspend fun makeNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    try {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("Content-Type", "application/json")
        connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")

        val responseCode = connection.responseCode
        println("发送GET请求到: $urlString")
        println("响应代码: $responseCode")

        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        reader.use { 
            it.lines().forEach { line -> 
                response.append(line).append("\n") 
            } 
        }

        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun main() = runBlocking {
    // 创建多个协程同时发起网络请求
    val urls = listOf(
        "https://httpbin.org/get",
        "https://httpbin.org/headers",
        "https://httpbin.org/user-agent"
    )

    println("开始发起网络请求...")

    // 使用async并发发起请求
    val deferredResults = urls.map { url ->
        async { makeNetworkRequest(url) }
    }

    // 等待所有请求完成
    val results = deferredResults.awaitAll()

    // 将结果保存到随机命名的文件
    results.forEachIndexed { index, result ->
        val randomFileName = "response_${(1000..9999).random()}.txt"
        withContext(Dispatchers.IO) {
            java.io.File(randomFileName).writeText(result)
            println("结果 $index 已保存到: $randomFileName")
        }
    }

    println("所有请求完成!")
}