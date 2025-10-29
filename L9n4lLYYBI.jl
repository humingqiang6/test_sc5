# Julia程序：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建另一个示例矩阵（2x4）
matrix2 = [10 20 30 40;
           50 60 70 80]

println("\n第二个矩阵:")
display(matrix2)

# 对第二个矩阵进行转置
transposed_matrix2 = transpose(matrix2)

println("\n第二个矩阵的转置:")
display(transposed_matrix2)

# 使用'符号进行转置（另一种语法）
println("\n使用'符号进行转置:")
matrix3 = [1 2;
           3 4;
           5 6]
println("原始矩阵3:")
display(matrix3)

println("转置后的矩阵3:")
display(matrix3')