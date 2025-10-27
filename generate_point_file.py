import random
import string
from datetime import datetime

def generate_random_filename(extension="txt"):
    """生成随机文件名"""
    timestamp = str(int(datetime.now().timestamp()))
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"point_{timestamp}_{random_string}.{extension}"

def create_point_file():
    """创建包含坐标点信息的随机命名文件"""
    # 模拟Scala的Point样例类的输出
    x = round(random.uniform(-100, 100), 2)
    y = round(random.uniform(-100, 100), 2)
    
    # 生成随机文件名
    filename = generate_random_filename("txt")
    
    # 写入坐标点信息到文件
    with open(filename, 'w') as f:
        f.write(f"// 模拟Scala样例类 Point 的实例\n")
        f.write(f"case class Point(x: Double, y: Double)\n")
        f.write(f"\nPoint({x}, {y})\n")
        f.write(f"X coordinate: {x}\n")
        f.write(f"Y coordinate: {y}\n")
        f.write(f"Distance from origin: {round(((x**2 + y**2)**0.5), 2)}\n")
    
    print(f"坐标点已保存到随机命名的文件: {filename}")
    print(f"坐标点内容: Point({x}, {y})")
    
    # 显示文件内容
    with open(filename, 'r') as f:
        content = f.read()
    print(f"\n文件内容:\n{content}")

if __name__ == "__main__":
    create_point_file()