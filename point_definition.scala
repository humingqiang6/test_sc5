// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
  
  def distanceTo(other: Point): Double = {
    math.sqrt(math.pow(x - other.x, 2) + math.pow(y - other.y, 2))
  }
}

// 伴生对象，可以包含相关方法
object Point {
  def apply(x: Double, y: Double): Point = new Point(x, y)
  
  // 创建原点
  def origin: Point = Point(0.0, 0.0)
}