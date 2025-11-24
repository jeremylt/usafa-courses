% Jeremy Thompson
% 02 Sep 2014
% Implement Runge-Kutta 3

function [T, X] = MyRK3(dx, t_range, x_0, num_steps)

% Variables

% - Input
% dx - Differential equation that we want to solve
% x_0 - Initial value of x
% t_range - Time Range [t_0, t_f]
% t_0 - Initial value of t
% t_f - Final value of t (when we want to stop)
% num_steps - The number of steps we want our algorithm to take

% - Output
% T - Vector of time values
% X - Vector of approximate x values (our numerical solution to the DE)

% Set-Up
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims)); % x approximations
X(1, :) = x_0; % Set the first x value to the given x_0

K = zeros(3, max(Dims)); % k values

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% Implement Runge-Kutta 3
for i = 2 : num_steps + 1,
    K(1, :) = dx(T(i - 1), X(i - 1, :)); % Update K
    K(2, :) = dx(T(i - 1) + 2/3*h, X(i - 1, :) + 2/3*h*K(1, :));
    K(3, :) = dx(T(i - 1) + 2/3*h, X(i - 1, :) + 2/3*h*K(2, :));
    
    X(i, :) = X(i - 1, :) + 1/8*h*(2*K(1, :) + 3*K(2, :) + 3*K(3, :)); % Calculate next x
end