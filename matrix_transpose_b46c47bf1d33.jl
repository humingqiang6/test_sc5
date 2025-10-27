# Julia程序：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个2x4的矩阵作为另一个例子
matrix2 = [1 2 3 4;
           5 6 7 8]

println("\n第二个矩阵:")
display(matrix2)

# 对第二个矩阵进行转置
transposed_matrix2 = matrix2'
println("\n第二个矩阵的转置:")
display(transposed_matrix2)

# 演示其他矩阵操作
println("\n原始矩阵的维度: ", size(matrix))
println("转置矩阵的维度: ", size(transposed_matrix))
