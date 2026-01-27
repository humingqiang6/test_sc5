import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件
Future<void> fetchAndSaveData(String url, {String? directory}) async {
  try {
    // 创建目录（如果指定）
    if (directory != null) {
      final dir = Directory(directory);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
    }

    // 生成随机文件名
    final random = Random();
    final fileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = directory != null 
        ? '${Directory.current.path}/$directory/$fileName'
        : '${Directory.current.path}/$fileName';

    print('正在从 $url 获取数据...');
    
    // 发起HTTP请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 解析响应数据
      final data = response.body;
      
      // 写入.dart文件
      final file = File(filePath);
      await file.writeAsString(data);
      
      print('成功！数据已保存到: $filePath');
      print('文件大小: ${data.length} 字节');
    } else {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

// 如果需要使用http包，需要先添加依赖：
// dart pub add http

void main() async {
  // 使用示例
  try {
    await fetchAndSaveData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: 'output' // 可选，指定输出目录
    );
  } catch (e) {
    print('程序执行失败: $e');
  }
}