% Mystery Function 2

function [T, X] = Mystery2(dx, t_range, x_0, num_steps)
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1));

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims));
X(1, :) = x_0;

h = T(2) - T(1);

X(2, :) = X(1, :)' + dx(T(1), X(1, :))*h;
X(2, :) = X(1, :)' + (dx(T(1), X(1, :)) + dx(T(2), X(2, :)))/2*h;

for i = 3 : num_steps + 1,
    X(i, :) = X(i - 1, :)' + 3/2*h*dx(T(i - 1), X(i - 1, :)) - 1/2*h*dx(T(i - 2), X(i - 2, :));
end