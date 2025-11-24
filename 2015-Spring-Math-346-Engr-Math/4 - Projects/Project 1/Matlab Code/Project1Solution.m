% Jeremy Thompson
% 03 Sep 2014
% Solution code to Project 1

% Set-Up
clear
clc
syms x(t) y(t) z(t)
disp('Project 1')
disp('---------------------------------------------------------------------------')
disp(' ')

dx1 = @(t, x) [-1, 0, 0; -2, -2, 1; 0, -1, 0]*[x(1); x(2); x(3)] + [2; 0; sin(t)];
x1_0 = [20, 0, 9];
[x1, y1, z1] = dsolve('Dx == -x + 2', 'Dy == -2*x - 2*y + z', 'Dz == -y + sin(t)', 'x(0) = 20', 'y(0) = 0', 'z(0) = 9', 't');
x1 = inline(x1, 't');
y1 = inline(y1, 't');
z1 = inline(z1, 't');

dx2 = @(t, x) [3, 0, -2; 0, -3, -2; 3, 3, 0]*[x(1); x(2); x(3)] + [0; 9*sin(t); cos(t)];
x2_0 = [20, 0, 9];
[x2, y2, z2] = dsolve('Dx == 3*x - 2*z', 'Dy == -3*y - 2*z + 9*sin(t)', 'Dz == 3*x + 3*y + cos(t)', 'x(0) = 20', 'y(0) = 0', 'z(0) = 9');
x2 = inline(x2, 't');
y2 = inline(y2, 't');
z2 = inline(z2, 't');

dx3 = @(t, x) [x(2)*(x(3) - 1 + x(1)^2) + 0.87*x(1); x(1)*(3*x(2) + 1 - x(1)^2) + 0.87*x(2); -2*x(3)*(1.1 + x(1)*x(2))];
x3_0 = [-1, 0, 0.5];





% Numerical Methods for Function 1
disp('Function 1')
disp('--------------------------------------------------')
disp(' ')

% Actual
X_actual = [x1(3); y1(3); z1(3)];
disp('Actual')
disp('-------------------------')
disp([5, X_actual'])
disp(' ')

% - Euler's Method
[~, X1_E_20] = MyEuler(dx1, [0, 3], x1_0, 20);
[T, X1_E_40] = MyEuler(dx1, [0, 3], x1_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X1_E_40(end, :)])
disp('Error')
disp(abs(norm(X1_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_E_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Improved Euler's Method
[~, X1_IE_20] = MyImprovedEuler(dx1, [0, 3], x1_0, 20);
[T, X1_IE_40] = MyImprovedEuler(dx1, [0, 3], x1_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X1_IE_40(end, :)])
disp('Error')
disp(abs(norm(X1_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_IE_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Runge-Kutta 4
[~, X1_RK4_20] = MyRK4(dx1, [0, 3], x1_0, 20);
[T, X1_RK4_40] = MyRK4(dx1, [0, 3], x1_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X1_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X1_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 1
[~, X1_M1_20] = Mystery1(dx1, [0, 3], x1_0, 20);
[T, X1_M1_40] = Mystery1(dx1, [0, 3], x1_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X1_M1_40(end, :)])
disp('Error')
disp(abs(norm(X1_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_M1_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 2
[~, X1_M2_20] = Mystery2(dx1, [0, 3], x1_0, 20);
[T, X1_M2_40] = Mystery2(dx1, [0, 3], x1_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X1_M2_40(end, :)])
disp('Error')
disp(abs(norm(X1_M2_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_M2_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_M2_20(end, :)' - X_actual))/norm(X_actual)*100))





% Numerical Methods for Function 2
disp('Function 2')
disp('--------------------------------------------------')
disp(' ')
 
% Actual
X_actual = [x2(10); y2(10); z2(10)];
disp('Actual')
disp('-------------------------')
disp([10, X_actual'])
disp(' ')
 
% - Euler's Method
[~, X2_E_20] = MyEuler(dx2, [0, 10], x2_0, 20);
[T, X2_E_40] = MyEuler(dx2, [0, 10], x2_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X2_E_40(end, :)])
disp('Error')
disp(abs(norm(X2_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_E_20(end, :)' - X_actual))/norm(X_actual)*100))
 
% - Improved Euler's Method
[~, X2_IE_20] = MyImprovedEuler(dx2, [0, 10], x2_0, 20);
[T, X2_IE_40] = MyImprovedEuler(dx2, [0, 10], x2_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X2_IE_40(end, :)])
disp('Error')
disp(abs(norm(X2_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_IE_20(end, :)' - X_actual))/norm(X_actual)*100))
 
% - Runge-Kutta 4
[~, X2_RK4_20] = MyRK4(dx2, [0, 10], x2_0, 20);
[T, X2_RK4_40] = MyRK4(dx2, [0, 10], x2_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X2_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X2_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))
 
% - Mystery 1
[~, X2_M1_20] = Mystery1(dx2, [0, 10], x2_0, 20);
[T, X2_M1_40] = Mystery1(dx2, [0, 10], x2_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X2_M1_40(end, :)])
disp('Error')
disp(abs(norm(X2_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_M1_20(end, :)' - X_actual))/norm(X_actual)*100))
 
% - Mystery 2
[~, X2_M2_20] = Mystery2(dx2, [0, 10], x2_0, 20);
[T, X2_M2_40] = Mystery2(dx2, [0, 10], x2_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X2_M2_40(end, :)])
disp('Error')
disp(abs(norm(X2_M2_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_M2_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_M2_20(end, :)' - X_actual))/norm(X_actual)*100))





% Numerical Methods for Function 3
disp('Function 3')
disp('--------------------------------------------------')
disp(' ')
 
% Actual
[~, X_actual_vector] = ode45(dx3, [0, 3], x3_0);
X_actual = X_actual_vector(end, :);
disp('Actual')
disp('-------------------------')
disp([5, X_actual])
disp(' ')
 
% - Euler's Method
[~, X5_E_20] = MyEuler(dx3, [0, 3], x3_0, 20);
[T, X5_E_40] = MyEuler(dx3, [0, 3], x3_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X5_E_40(end, :)])
disp('Error')
disp(abs(norm(X5_E_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_E_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_E_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Improved Euler's Method
[~, X5_IE_20] = MyImprovedEuler(dx3, [0, 3], x3_0, 20);
[T, X5_IE_40] = MyImprovedEuler(dx3, [0, 3], x3_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X5_IE_40(end, :)])
disp('Error')
disp(abs(norm(X5_IE_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_IE_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_IE_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Runge-Kutta 4
[~, X5_RK4_20] = MyRK4(dx3, [0, 3], x3_0, 20);
[T, X5_RK4_40] = MyRK4(dx3, [0, 3], x3_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X5_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X5_RK4_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_RK4_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_RK4_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Mystery 1
[~, X5_M1_20] = Mystery1(dx3, [0, 3], x3_0, 20);
[T, X5_M1_40] = Mystery1(dx3, [0, 3], x3_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X5_M1_40(end, :)])
disp('Error')
disp(abs(norm(X5_M1_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_M1_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_M1_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Mystery 2
[~, X5_M2_20] = Mystery2(dx3, [0, 3], x3_0, 20);
[T, X5_M2_40] = Mystery2(dx3, [0, 3], x3_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X5_M2_40(end, :)])
disp('Error')
disp(abs(norm(X5_M2_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_M2_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_M2_20(end, :) - X_actual))/norm(X_actual)*100))