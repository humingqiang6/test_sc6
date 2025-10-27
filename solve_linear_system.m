function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 解的信息结构体，包含解的状态

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 初始化信息结构体
    info = struct();
    
    % 检查矩阵A的性质
    [m, n] = size(A);
    info.rows = m;
    info.cols = n;
    info.condition_number = cond(A);
    
    % 检查矩阵是否为方阵
    if m == n
        % 方阵情况
        if det(A) == 0
            % 奇异矩阵
            info.status = 'singular_matrix';
            info.solution_type = 'no_unique_solution';
            x = [];
        else
            % 非奇异方阵，直接求解
            x = A \ b;
            info.status = 'unique_solution';
            info.solution_type = 'unique';
        end
    else
        % 非方阵情况，求最小二乘解
        if rank(A) == min(m, n)
            % 满秩情况
            if m > n
                % 超定系统（方程数多于未知数）
                x = A \ b;  % 最小二乘解
                info.status = 'least_squares_solution';
                info.solution_type = 'overdetermined';
            else
                % 欠定系统（方程数少于未知数）
                x = A \ b;  % 最小范数解
                info.status = 'minimum_norm_solution';
                info.solution_type = 'underdetermined';
            end
        else
            % 秩亏矩阵
            x = A \ b;  % MATLAB会给出最小二乘解
            info.status = 'rank_deficient';
            info.solution_type = 'least_squares';
        end
    end
    
    % 计算残差
    if ~isempty(x)
        info.residual = norm(A * x - b);
    else
        info.residual = NaN;
    end
    
    % 验证解的精度
    if ~isempty(x) && info.residual < 1e-10
        info.accuracy = 'high';
    elseif ~isempty(x) && info.residual < 1e-6
        info.accuracy = 'medium';
    elseif ~isempty(x)
        info.accuracy = 'low';
    else
        info.accuracy = 'none';
    end
end