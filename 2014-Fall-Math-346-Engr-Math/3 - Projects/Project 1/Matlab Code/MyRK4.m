% Jeremy Thompson
% 02 Sep 2014
% Implement Runge-Kutta 4

function [T, X] = MyRK4(dx, t_range, x_0, num_steps)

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

K = zeros(4, max(Dims)); % k values

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% Implement Runge-Kutta 4
for i = 2 : num_steps + 1,
    K(1, :) = dx(T(i - 1), X(i - 1, :)); % Update K
    K(2, :) = dx(T(i - 1) + 1/2*h, X(i - 1, :) + 1/2*h*K(1, :));
    K(3, :) = dx(T(i - 1) + 1/2*h, X(i - 1, :) + 1/2*h*K(2, :));
    K(4, :) = dx(T(i - 1) + h, X(i - 1, :) + h*K(3, :));
    
    X(i, :) = X(i - 1, :) + 1/6*h*(K(1, :) + 2*K(2, :) + 2*K(3, :) + K(4, :)); % Calculate next x
end