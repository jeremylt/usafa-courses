% Jeremy Thompson
% 02 Sep 2014
% Implement Adams-Bashforth 2

function [T, X] = MyAB2(dx, t_range, x_0, num_steps)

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

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% First step improved Euler
X(2, :) = X(1, :)' + dx(T(1), X(1, :))*h;
X(2, :) = X(1, :)' + (dx(T(1), X(1, :)) + dx(T(2), X(2, :)))/2*h;

% Implement Adams-Bashforth 2
for i = 3 : num_steps + 1,
    X(i, :) = X(i - 1, :)' + 3/2*h*dx(T(i - 1), X(i - 1, :)') - 1/2*h*dx(T(i - 2), X(i - 2, :)'); % Calculate next x
end