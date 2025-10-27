import java.io.PrintWriter
import scala.util.Random

// 定义表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个示例点
  val point = Point(3.5, 4.2)
  println(s"创建的点: $point")
  
  // 生成随机文件名
  val randomFileName = s"point_${scala.util.Random.nextLong().abs}.txt"
  
  // 将点信息写入文件
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
}