clear
clc

disp('Example 1 - Eulers Method')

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

dx = @(t, x) t*x^2 - x/t;
x_0 = 1;
t_range = [1, 1.5];
num_steps = 10;

% Set-Up
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

X = zeros(num_steps + 1); % x approximations
X(1) = x_0; % Set the first x value to the given x_0

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% Implement Euler's Method
for i = 2 : num_steps + 1,
    X(i) = X(i - 1) + dx(T(i - 1), X(i - 1))*h;
end

% Output
disp('t')
disp(T)
disp('x')
disp(X)

disp('Example 1 - Improved Eulers Method')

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

dx = @(t, x) t*x^2 - x/t;
x_0 = 1;
t_range = [1, 1.5];
num_steps = 10;

% Set-Up
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

X = zeros(num_steps + 1); % x approximations
X(1) = x_0; % Set the first x value to the given x_0

h = T(2) - T(1); % Step size
% Note: h = delta T = T(i) - T(i - 1) = T(2) - T(1)

% Implement Euler's Method
for i = 2 : num_steps + 1,
    X(i) = X(i - 1) + dx(T(i - 1), X(i - 1))*h; % Predict
    X(i) = X(i - 1) + (dx(T(i - 1), X(i - 1)) + dx(T(i), X(i)))/2*h; % Correct
end

% Output
disp('t')
disp(T)
disp('x')
disp(X)