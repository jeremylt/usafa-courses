% Jeremy Thompson
% 03 Sep 2014
% This file tests Mystery1.p and Mystery2.p

% First we will test on a 1D system
disp('1D System')
disp(' ')

% - Set-up
clear
clc
dx = @(t,x) x;


% - Compute actual
T = transpose(linspace(0, 2, 6));
X_actual = exp(T);

% - Print Outputs
disp('Actual')
disp('Time, Actual')
disp([T, X_actual])


% - Compute approxmation with ode45
% [T, X_M1] = ode45(function, [t_0, t_f], x_0)
[T, X_ode45] = ode45(dx, [0, 2], 1);

% - Print Outputs
disp('ode45')
disp('Time, ode45')
disp([T, X_ode45])


% - Compute approxmation with Mystery 1
% [T, X_M1] = Mystery1(function, [t_0, t_f], x_0, num_steps)
[T, X_M1] = Mystery1(dx, [0, 2], 1, 5);

% - Print Outputs
disp('Mystery 1')
disp('Time, Mystery 1')
disp([T, X_M1])


% - Compute approxmiation with Mystery 2
% [T, X_M1] = Mystery2(function, [t_0, t_f], x_0, num_steps)
[T, X_M2] = Mystery2(dx, [0, 2], 1, 5);

% - Print Outputs
disp('Mystery 2')
disp('Time, Mystery 2')
disp([T, X_M2])



% Next we will test on a 2D system
disp('2D System')
disp(' ')


% - Set-up
dx = @(t, x) [2*t*x(1); x(2)];
% Note, the function is defined as a column vector!


% - Compute actual
T = transpose(linspace(0, 2, 6));
X_actual = [exp(T.^2), exp(T)];

% - Print Outputs
disp('Actual')
disp('Time, Actual')
disp([T, X_actual])


% - Compute approxmation with ode45
% [T, X_M1] = ode45(function, [t_0, t_f], x_0)
[T, X_ode45] = ode45(dx, [0, 2], [1, 1]);


% - Print Outputs
disp('ode45')
disp('Time, ode45')
disp([T, X_ode45])


% - Compute approxmation with Mystery 1
% [T, X_M1] = Mystery1(function, [t_0, t_f], x_0, num_steps)
[T, X_M1] = Mystery1(dx, [0, 2], [1, 1], 5);


% - Print Outputs
disp('Mystery 1')
disp('Time, Mystery 1')
disp([T, X_M1])


% - Compute approxmiation with Mystery 2
% [T, X_M1] = Mystery2(function, [t_0, t_f], x_0, num_steps)
[T, X_M2] = Mystery2(dx, [0, 2], [1, 1], 5);


% - Print Outputs
disp('Mystery 2')
disp('Time, Mystery 2')
disp([T, X_M2])