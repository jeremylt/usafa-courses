% Jeremy Thompson
% 03 Sep 2014
% Solution code to Project 1

% Set-Up
clear
clc
disp('Project 1')
disp('---------------------------------------------------------------------------')
disp(' ')

dx1 = @(t, x) [3, 1, -1; 1, 1, -1; 1, -1, 1]*[x(1); x(2); x(3)] + [2; 0; cos(t)];
x1_0 = [20, 0, 9];
x1 = @(t) [1/30*(-20 + exp(2*t)*(282 + 341*exp(t)) - 3*cos(t) + 3*sin(t)); 1/90*(-350 + 341*exp(3*t) - 60*t + 9*cot(t) + 27*sin(t)); 1/90*(-350 + 846*exp(2*t) + 341*exp(3*t) - 60*t - 27*cos(t) + 45*sin(t))];

dx2 = @(t, x) [3, -1, 2; 3, -1, 6; -2, 2, -2]*[x(1); x(2); x(3)] + [0; 9; sin(t)];
x2_0 = [20, 0, 9];
x2 = @(t) [1/680*(765 - 4575*exp(-4*t) + 17442*exp(2*t) - 32*cos(t)  -144*sin(t)); 3/680*(-255 - 4575*exp(-4*t) + 4862*exp(2*t) - 32*cos(t) - 144*sin(t)); 1/340*(-765 + 4575*exp(-4*t) - 714*exp(2*t) - 36*cos(t) + 8*sin(t))];

dx3 = @(t, x) [-1, 0, 0; -2, -2, 1; 0, -1, 0]*[x(1); x(2); x(3)] + [2; 0; sin(t)];
x3_0 = [20, 0, 9];
x3 = @(t) [2 + 18*exp(-t); 1/2*exp(-t)*(1 + t*(-61 + 36*t) - exp(t)*cos(t)); 1/2*exp(-t)*(12 + 11*t + 36*t^2 + exp(t)*(8 - 2*cos(t) + sin(t)))];

dx4 = @(t, x) [4, 0, 1; 0, 2, 1; -4, 2, 0]*[x(1); x(2); x(3)] + [0; 9*sin(t); cos(t)];
x4_0 = [20, 0, 9];
x4 = @(t) [1/39*(-156 - 55*cos(t) + 28*sin(t) + exp(3*t)*(991*cos(t) + 470*sin(t))); 1/39*(exp(3*t)*(470*cos(t) - 991*sin(t)) - 2*(156 + 79*cos(t) + 34*sin(t))); 1/39*(624 + (248 - 521*exp(3*t))*cos(t) - 3*(19 + 487*exp(3*t))*sin(t))];

dx5 = @(t, x) [(x(3) - x(4)*cos(x(1) - x(2)))/(1 + sin(x(1) - x(2))^2); (x(4) - x(3)*cos(x(1) - x(2)))/(1 + sin(x(1) - x(2))^2); -sin(x(1)) - x(3)*x(4)*sin(x(1) - x(2))/(1 + sin(x(1) - x(2))^2) + (x(3)^2 - 2*x(3)*x(4)*cos(x(1) - x(2)) + x(4)^2)*sin(2*(x(1) - x(2)))/(1 + sin(x(1) - x(2))^2)^2; -sin(x(2)) + x(3)*x(4)*sin(x(1) - x(2))/(1 + sin(x(1) - x(2))^2) - (x(3)^2 - 2*x(3)*x(4)*cos(x(1) - x(2)) + x(4)^2)*sin(2*(x(1) - x(2)))/(1 + sin(x(1) - x(2))^2)^2];
x5_0 = [pi, pi, 0.5, 0];


% Numerical Methods for Function 1
disp('Function 1')
disp('--------------------------------------------------')
disp(' ')

% Actual
X_actual = x1(1);
disp('Actual')
disp('-------------------------')
disp([1, X_actual'])
disp(' ')

% - Euler's Method
[~, X1_E_20] = MyEuler(dx1, [0, 1], x1_0, 20);
[T, X1_E_40] = MyEuler(dx1, [0, 1], x1_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X1_E_40(end, :)])
disp('Error')
disp(abs(norm(X1_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_E_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Improved Euler's Method
[~, X1_IE_20] = MyImprovedEuler(dx1, [0, 1], x1_0, 20);
[T, X1_IE_40] = MyImprovedEuler(dx1, [0, 1], x1_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X1_IE_40(end, :)])
disp('Error')
disp(abs(norm(X1_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_IE_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Runge-Kutta 4
[~, X1_RK4_20] = MyRK4(dx1, [0, 1], x1_0, 20);
[T, X1_RK4_40] = MyRK4(dx1, [0, 1], x1_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X1_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X1_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 1
[~, X1_M1_20] = Mystery1(dx1, [0, 1], x1_0, 20);
[T, X1_M1_40] = Mystery1(dx1, [0, 1], x1_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X1_M1_40(end, :)])
disp('Error')
disp(abs(norm(X1_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X1_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X1_M1_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 2
[~, X1_M2_20] = Mystery2(dx1, [0, 1], x1_0, 20);
[T, X1_M2_40] = Mystery2(dx1, [0, 1], x1_0, 40);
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
X_actual = x2(1);
disp('Actual')
disp('-------------------------')
disp([1, X_actual'])
disp(' ')

% - Euler's Method
[~, X2_E_20] = MyEuler(dx2, [0, 1], x2_0, 20);
[T, X2_E_40] = MyEuler(dx2, [0, 1], x2_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X2_E_40(end, :)])
disp('Error')
disp(abs(norm(X2_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_E_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Improved Euler's Method
[~, X2_IE_20] = MyImprovedEuler(dx2, [0, 1], x2_0, 20);
[T, X2_IE_40] = MyImprovedEuler(dx2, [0, 1], x2_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X2_IE_40(end, :)])
disp('Error')
disp(abs(norm(X2_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_IE_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Runge-Kutta 4
[~, X2_RK4_20] = MyRK4(dx2, [0, 1], x2_0, 20);
[T, X2_RK4_40] = MyRK4(dx2, [0, 1], x2_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X2_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X2_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 1
[~, X2_M1_20] = Mystery1(dx2, [0, 1], x2_0, 20);
[T, X2_M1_40] = Mystery1(dx2, [0, 1], x2_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X2_M1_40(end, :)])
disp('Error')
disp(abs(norm(X2_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X2_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X2_M1_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 2
[~, X2_M2_20] = Mystery2(dx2, [0, 1], x2_0, 20);
[T, X2_M2_40] = Mystery2(dx2, [0, 1], x2_0, 40);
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
X_actual = x3(1);
disp('Actual')
disp('-------------------------')
disp([1, X_actual'])
disp(' ')

% - Euler's Method
[~, X3_E_20] = MyEuler(dx3, [0, 1], x3_0, 20);
[T, X3_E_40] = MyEuler(dx3, [0, 1], x3_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X3_E_40(end, :)])
disp('Error')
disp(abs(norm(X3_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X3_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X3_E_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Improved Euler's Method
[~, X3_IE_20] = MyImprovedEuler(dx3, [0, 1], x3_0, 20);
[T, X3_IE_40] = MyImprovedEuler(dx3, [0, 1], x3_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X3_IE_40(end, :)])
disp('Error')
disp(abs(norm(X3_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X3_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X3_IE_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Runge-Kutta 4
[~, X3_RK4_20] = MyRK4(dx3, [0, 1], x3_0, 20);
[T, X3_RK4_40] = MyRK4(dx3, [0, 1], x3_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X3_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X3_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X3_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X3_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 1
[~, X3_M1_20] = Mystery1(dx3, [0, 1], x3_0, 20);
[T, X3_M1_40] = Mystery1(dx3, [0, 1], x3_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X3_M1_40(end, :)])
disp('Error')
disp(abs(norm(X3_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X3_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X3_M1_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 2
[~, X3_M2_20] = Mystery2(dx3, [0, 1], x3_0, 20);
[T, X3_M2_40] = Mystery2(dx3, [0, 1], x3_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X3_M2_40(end, :)])
disp('Error')
disp(abs(norm(X3_M2_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X3_M2_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X3_M2_20(end, :)' - X_actual))/norm(X_actual)*100))


% Numerical Methods for Function 4
disp('Function 4')
disp('--------------------------------------------------')
disp(' ')

% Actual
X_actual = x4(1);
disp('Actual')
disp('-------------------------')
disp([1, X_actual'])
disp(' ')

% - Euler's Method
[~, X4_E_20] = MyEuler(dx4, [0, 1], x4_0, 20);
[T, X4_E_40] = MyEuler(dx4, [0, 1], x4_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X4_E_40(end, :)])
disp('Error')
disp(abs(norm(X4_E_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X4_E_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X4_E_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Improved Euler's Method
[~, X4_IE_20] = MyImprovedEuler(dx4, [0, 1], x4_0, 20);
[T, X4_IE_40] = MyImprovedEuler(dx4, [0, 1], x4_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X4_IE_40(end, :)])
disp('Error')
disp(abs(norm(X4_IE_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X4_IE_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X4_IE_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Runge-Kutta 4
[~, X4_RK4_20] = MyRK4(dx4, [0, 1], x4_0, 20);
[T, X4_RK4_40] = MyRK4(dx4, [0, 1], x4_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X4_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X4_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X4_RK4_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X4_RK4_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 1
[~, X4_M1_20] = Mystery1(dx4, [0, 1], x4_0, 20);
[T, X4_M1_40] = Mystery1(dx4, [0, 1], x4_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X4_M1_40(end, :)])
disp('Error')
disp(abs(norm(X4_M1_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X4_M1_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X4_M1_20(end, :)' - X_actual))/norm(X_actual)*100))

% - Mystery 2
[~, X4_M2_20] = Mystery2(dx4, [0, 1], x4_0, 20);
[T, X4_M2_40] = Mystery2(dx4, [0, 1], x4_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X4_M2_40(end, :)])
disp('Error')
disp(abs(norm(X4_M2_40(end, :)' - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X4_M2_40(end, :)' - X_actual))/norm(X_actual)*100)/(abs(norm(X4_M2_20(end, :)' - X_actual))/norm(X_actual)*100))


% Numerical Methods for Function 5
disp('Function 5')
disp('--------------------------------------------------')
disp(' ')
 
% Actual
[~, X_actual_vector] = ode45(dx5, [0, 1], x5_0);
X_actual = X_actual_vector(end, :);
disp('Actual')
disp('-------------------------')
disp([1, X_actual])
disp(' ')
 
% - Euler's Method
[~, X5_E_20] = MyEuler(dx5, [0, 1], x5_0, 20);
[T, X5_E_40] = MyEuler(dx5, [0, 1], x5_0, 40);
disp('Eulers Method')
disp('-------------------------')
disp([T(end, :), X5_E_40(end, :)])
disp('Error')
disp(abs(norm(X5_E_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_E_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_E_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Improved Euler's Method
[~, X5_IE_20] = MyImprovedEuler(dx5, [0, 1], x5_0, 20);
[T, X5_IE_40] = MyImprovedEuler(dx5, [0, 1], x5_0, 40);
disp('Improved Eulers Method')
disp('-------------------------')
disp([T(end, :), X5_IE_40(end, :)])
disp('Error')
disp(abs(norm(X5_IE_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_IE_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_IE_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Runge-Kutta 4
[~, X5_RK4_20] = MyRK4(dx5, [0, 1], x5_0, 20);
[T, X5_RK4_40] = MyRK4(dx5, [0, 1], x5_0, 40);
disp('Runge-Kutta 4')
disp('-------------------------')
disp([T(end, :), X5_RK4_40(end, :)])
disp('Error')
disp(abs(norm(X5_RK4_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_RK4_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_RK4_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Mystery 1
[~, X5_M1_20] = Mystery1(dx5, [0, 1], x5_0, 20);
[T, X5_M1_40] = Mystery1(dx5, [0, 1], x5_0, 40);
disp('Mystery 1')
disp('-------------------------')
disp([T(end, :), X5_M1_40(end, :)])
disp('Error')
disp(abs(norm(X5_M1_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_M1_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_M1_20(end, :) - X_actual))/norm(X_actual)*100))
 
% - Mystery 2
[~, X5_M2_20] = Mystery2(dx5, [0, 1], x5_0, 20);
[T, X5_M2_40] = Mystery2(dx5, [0, 1], x5_0, 40);
disp('Mystery 2')
disp('-------------------------')
disp([T(end, :), X5_M2_40(end, :)])
disp('Error')
disp(abs(norm(X5_M2_40(end, :) - X_actual))/norm(X_actual)*100)
disp('Factor')
disp((abs(norm(X5_M2_40(end, :) - X_actual))/norm(X_actual)*100)/(abs(norm(X5_M2_20(end, :) - X_actual))/norm(X_actual)*100))