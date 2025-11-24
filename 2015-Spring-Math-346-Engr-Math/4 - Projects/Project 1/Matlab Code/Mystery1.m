function [T, X] = Mystery1(dx, t_range, x_0, num_steps)
% Set-Up
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims)); % x approximations
X(1, :) = x_0; % Set the first x value to the given x_0

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% First two steps improved Euler
X(2, :) = X(1, :)' + dx(T(1), X(1, :))*h;
X(2, :) = X(1, :)' + (dx(T(1), X(1, :)) + dx(T(2), X(2, :)))/2*h;

X(3, :) = X(2, :)' + dx(T(2), X(2, :))*h;
X(3, :) = X(2, :)' + (dx(T(2), X(2, :)) + dx(T(3), X(3, :)))/2*h;

% Implement Adams-Bashforth 2
for i = 4 : num_steps + 1,
    X(i, :) = X(i - 1, :)' + h*(23/12*dx(T(i - 1), X(i - 1, :)') - 4/3*dx(T(i - 2), X(i - 2, :)') + 5/12*dx(T(i - 3), X(i - 3, :))); % Calculate next x
end