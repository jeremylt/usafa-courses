function [T, X] = Test2(dx, t_range, x_0, num_steps)
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1)); % Time

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims)); % x approximations
X(1, :) = x_0; % Set the first x value to the given x_0

h = T(2) - T(1); % Step size

for i = 2 : num_steps + 1,
    X(i, :) = X(i - 1, :)' + dx(T(i - 1), X(i - 1, :))*h; % Predict
    X(i, :) = X(i - 1, :)' + (dx(T(i - 1), X(i - 1, :)) + dx(T(i), X(i, :)))/2*h; % Correct
end