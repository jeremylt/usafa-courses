function [T, X] = Mystery2(dx, t_range, x_0, num_steps)
% Set-Up
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims)); % x approximations
X(1, :) = x_0; % Set the first x value to the given x_0

K = zeros(6, max(Dims)); % k values

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% Implement Runge-Kutta 4
for i = 2 : num_steps + 1,
    K(1, :) = dx(T(i - 1), X(i - 1, :)); % Update K
    K(2, :) = dx(T(i - 1) + 1/4*h, X(i - 1, :) + 1/4*h*K(1, :));
    K(3, :) = dx(T(i - 1) + 3/8*h, X(i - 1, :) + 3/32*h*K(1, :) + 9/32*h*K(2, :));
    K(4, :) = dx(T(i - 1) + 12/13*h, X(i - 1, :) + 1932/2197*h*K(1, :) - 7200/2197*h*K(2, :) + 7296/2197*h*K(3, :));
    K(5, :) = dx(T(i - 1) + h, X(i - 1, :) + 439/216*h*K(1, :) - 8*h*K(2, :) + 3690/513*h*K(3, :) - 845/4104*h*K(4, :));
    K(6, :) = dx(T(i - 1) + 1/2*h, X(i - 1, :) - 8/27*h*K(3, :) + 2*h*K(2, :) - 3544/2565*h*K(3, :) + 1859/4104*h*K(4, :) - 11/40*h*K(5, :));
    
    X(i, :) = X(i - 1, :) + 16/135*h*K(1, :) + 6656/12825*h*K(3, :) + 28561/56430*h*K(4, :) - 9/50*h*K(5, :) + 2/55*h*K(6, :); % Calculate next x
end