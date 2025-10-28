% 高级示例：使用 solve_linear_system 函数处理不同类型的线性方程组

fprintf('=== 示例 1: 二元线性方程组 ===\n');
% 方程组：
% 3x + 2y = 7
% x - y = 1
A1 = [3, 2; 1, -1];
b1 = [7; 1];
x1 = solve_linear_system(A1, b1);

fprintf('\n=== 示例 2: 三元线性方程组 ===\n');
% 方程组：
% 2x + y + z = 8
% x - y + 2z = 5
% 3x + 2y - z = 1
A2 = [2, 1, 1; 1, -1, 2; 3, 2, -1];
b2 = [8; 5; 1];
x2 = solve_linear_system(A2, b2);

fprintf('\n=== 示例 3: 奇异矩阵（接近奇异）===\n');
% 接近奇异的矩阵
A3 = [1, 2; 2, 4.0001];  % 接近线性相关的行
b3 = [3; 6];
x3 = solve_linear_system(A3, b3);

fprintf('\n=== 示例 4: 超定方程组（最小二乘解）===\n');
% 超定方程组 (3个方程，2个未知数)
A4 = [1, 1; 2, 1; 1, 2];
b4 = [1; 3; 2];
x4 = solve_linear_system(A4, b4);