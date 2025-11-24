% In this script we will test Euler, Improved Euler, and RK 4

% Given: x' = [2*t*x(1), x(2)]

% Want: Numerically solve the DE and compare to known solution

% Solve:

% - Set-Up
clear
clc

dx = @(t, x) 2*t*x(1);

% - Euler's Method
[T, X_EA] = Test1(dx, [0, 2], 1, 5);
try
    [T, X_E] = MyEuler(dx, [0, 2], 1, 5);
catch err
    X_E = -X_EA;
    disp('Eulers Method not yet implemented.')
    disp(' ')
end

% - Improved Euler's Method
[T, X_IEA] = Test2(dx, [0, 2], 1, 5);
try
    [T, X_IE] = MyImprovedEuler(dx, [0, 2], 1, 5);
catch err
    X_IE = -X_IEA;
    disp('Improved Eulers Method not yet implemented.')
    disp(' ')
end

% - KR4 Method
[T, X_RK4A] = Test3(dx, [0, 2], 1, 5);
try
    [T, X_RK4] = MyRK4(dx, [0, 2], 1, 5);
catch err
    X_RK4 = -X_RK4A;
    disp('Runge-Kutta 4 not yet implemented.')
    disp(' ')
end

% - Compare
disp('-- Test Function 1 --')
disp(' ')
disp('- Eulers Method -')
if X_EA == X_E
    disp('PASS')
else
    disp('FAIL')
end
disp(' ')
disp('- Improved Eulers Method -')
if X_IEA == X_IE
    disp('PASS')
else
    disp('FAIL')
end
disp(' ')
disp('- Runge-Kutta 4 -')
if X_RK4A == X_RK4
    disp('PASS')
else
    disp('FAIL')
end
disp(' ')
disp(' ')

% Lets try that again with a different function


% - Set-Up
dx = @(t, x) [2*t*x(1); x(2)];
% Note, the function is defined as a column vector!

% - Euler's Method
[T, X_EA] = Test1(dx, [0, 2], [1, 1], 10);
try
    [T, X_E] = MyEuler(dx, [0, 2], [1, 1], 10);
catch err
    X_E = -X_EA;
    disp('Systems of Equations not implemented for your Eulers Method yet')
    disp(' ')
end

% - Improved Euler's Method
[T, X_IEA] = Test2(dx, [0, 2], [1, 1], 10);
try
    [T, X_IE] = MyImprovedEuler(dx, [0, 2], [1, 1], 10);
catch err
    X_IE = -X_IEA;
    disp('Systems of Equations not implemented for your Improved Eulers Method yet')
    disp(' ')
end

% - KR4 Method
[T, X_RK4A] = Test3(dx, [0, 2], [1, 1], 10);
try
    [T, X_RK4] = MyRK4(dx, [0, 2], [1, 1], 10);
catch err
    X_RK4 = -X_RK4A;
    disp('Systems of Equations not implemented for your Runge-Kutta 4 yet')
    disp(' ')
end

% - Compare
disp('-- Test Function 2 --')
disp(' ')
disp('- Eulers Method -')
if X_EA == X_E
    disp('PASS')
else
    disp('FAIL')
end
disp(' ')
disp('- Improved Eulers Method -')
if X_IEA == X_IE
    disp('PASS')
else
    disp('FAIL')
end
disp(' ')
disp('- Runge-Kutta 4 -')
if X_RK4A == X_RK4
    disp('PASS')
else
    disp('FAIL')
end

% Clean Up
clear