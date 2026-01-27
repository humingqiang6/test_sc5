# 使用 Shard 包管理器的 Crystal 示例代码

# 定义 Shard 依赖
shard "http" do
  version "~> 1.0"
end

# 引入 HTTP 模块
require "http"

# 定义一个简单的 HTTP 客户端类
class HttpExample
  def initialize(url : String)
    @url = url
  end

  # 发送 GET 请求
  def get_request
    response = HTTP::Client.get(@url)
    
    puts "状态码: #{response.status_code}"
    puts "响应长度: #{response.body.bytesize} 字节"
    puts "\n前100个字符:"
    puts response.body[0..99]
    
    response
  rescue e : HTTP::Client::Error | Socket::Error
    puts "请求失败: #{e.message}"
    nil
  end
end

# 主程序入口
if __FILE__ == $PROGRAM_NAME
  puts "=== Crystal Shard 包管理器示例 ===\n"
  
  # 使用示例：获取 httpbin.org 的响应
  example = HttpExample.new("https://httpbin.org/get")
  example.get_request
  
  puts "\n=== 完成 ==="
end
