% Mystery Function 1

function [T, X] = Mystery1(dx, t_range, x_0, num_steps)
t_0 = t_range(1);
t_f = t_range(2);
T = transpose(linspace(t_0, t_f, num_steps + 1));

Dims = size(x_0);

X = zeros(num_steps + 1, max(Dims));
X(1, :) = x_0;

K = zeros(3, max(Dims));

h = T(2) - T(1);

for i = 2 : num_steps + 1,
    K(1, :) = dx(T(i - 1), X(i - 1, :));
    K(2, :) = dx(T(i - 1) + 2/3*h, X(i - 1, :) + 2/3*h*K(1, :));
    K(3, :) = dx(T(i - 1) + 2/3*h, X(i - 1, :) + 2/3*h*K(2, :));
    
    X(i, :) = X(i - 1, :) + 1/8*h*(2*K(1, :) + 3*K(2, :) + 3*K(3, :));
end