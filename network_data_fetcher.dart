import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 要获取数据的网络地址
/// [directory] 保存文件的目录，默认为当前目录
/// 返回保存的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在获取网络数据: $url');
    
    // 设置请求头
    final headers = {
      'User-Agent': 'Dart/NetworkDataFetcher',
      'Accept': 'application/json',
    };
    
    // 获取网络数据
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode != 200) {
      throw Exception('获取网络数据失败: ${response.statusCode}');
    }
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer buffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

// 示例用法
void main() async {
  try {
    // 示例：获取一个公共网站的数据
    String url = 'https://httpbin.org/json';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('成功保存文件: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}