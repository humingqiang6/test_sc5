% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 方程组：
% 2x + y = 3
% x - y = 0

% 定义系数矩阵 A 和常数向量 b
A = [2, 1; 1, -1];
b = [3; 0];

% 调用函数求解
x = solve_linear_system(A, b);

% 验证解
fprintf('验证: A*x = \n');
disp(A*x);
fprintf('原始 b = \n');
disp(b);