// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 一个简单的脚本来创建坐标点并保存到随机命名的文件
object CreatePointFile {
  def main(args: Array[String]): Unit = {
    import java.io.PrintWriter
    import scala.util.Random
    import java.io.File
    
    // 创建一个Point实例
    val point = Point(3.5, 7.2)
    
    // 生成随机文件名
    val randomFileName = s"point_${Random.nextInt(10000)}.txt"
    
    // 将坐标点信息写入随机命名的文件
    val writer = new PrintWriter(randomFileName)
    writer.write(s"Coordinate Point: $point\nX: ${point.x}\nY: ${point.y}")
    writer.close()
    
    println(s"坐标点已保存到文件: $randomFileName")
    println(s"坐标点内容: $point")
    
    // 验证文件内容
    val source = scala.io.Source.fromFile(randomFileName)
    val content = try source.mkString finally source.close()
    println(s"文件内容:\n$content")
  }
}