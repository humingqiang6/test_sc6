# 创建一个3x3的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A^T:")
display(A_transpose)

# 使用' operator也可以进行转置
A_transpose_alt = A'

println("\n使用'操作符的转置矩阵 A^T:")
display(A_transpose_alt)

# 创建一个随机矩阵并转置
B = rand(3, 4)
println("\n随机矩阵 B:")
display(B)

B_transpose = B'
println("\n随机矩阵 B 的转置:")
display(B_transpose)