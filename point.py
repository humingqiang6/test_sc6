import random
import string
import os

# 定义表示坐标点的类（类似Scala的样例类）
class Point:
    def __init__(self, x: float, y: float):
        self.x = x
        self.y = y

    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

def generate_random_filename(prefix="point", extension=".txt"):
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"{prefix}_{random_part}{extension}"

def save_point_to_file(point: Point, directory: str = "."):
    """将点保存到随机命名的文件中"""
    filename = generate_random_filename()
    filepath = os.path.join(directory, filename)
    
    with open(filepath, 'w') as f:
        f.write(str(point))
    
    return filepath

# 创建一个示例点
point = Point(3.5, 4.2)
print(f"创建的点: {point}")

# 保存到随机命名的文件
saved_file = save_point_to_file(point, "/workspace")
print(f"坐标点已保存到文件: {saved_file}")

# 验证文件内容
with open(saved_file, 'r') as f:
    content = f.read()
    print(f"文件内容: {content}")