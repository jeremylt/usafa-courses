%% Setup
clear all
format compact
clc
%#ok<*NOPTS>

%analytic solution from Mathematica
actual =  ...
    [
    2+18/exp(3),...
    71/exp(3)-cos(3)/2,...
    1/2*(8+369/exp(3)-2*cos(3)+sin(3))
    ];

%setup system of equations
f = @(t,x) ...
    [
    -x(1)+2;
    -2*x(1)-2*x(2)+x(3);
    -x(2)+sin(t)
    ];

%range of solution, initial conditions, number of steps
tRange = [0,3];
x0 = [20,0,9];
fewStep = 200;
moreStep = 400;

%each section uses the same procedure as Eulers Method

%% Eulers Method
[~,X] = MyPEuler(f,tRange,x0,fewStep);  %approximate the function
X = X(length(X),:);                     %store the low precision X(3)
[~,Xb] = MyPEuler(f,tRange,x0,moreStep);%approximate the function
disp('euler')
Xb = Xb(length(Xb),:);                  %store the higher precision X(3)
disp(Xb)
disp('euler error analysis')
disp((actual-X)./(actual-Xb))           %compute how much the error changes
fprintf('\n')

%% Improved Eulers Method
[~,X] = MyPImprovedEuler(f,tRange,x0,fewStep);
X = X(length(X),:);
[~,Xb] = MyPImprovedEuler(f,tRange,x0,moreStep);
disp('improved euler')
Xb = Xb(length(Xb),:);
disp(Xb)
disp('improved euler error analysis')
disp((actual-X)./(actual-Xb))
fprintf('\n')

%% RK4
[~,X] = MyPRK4(f,tRange,x0,fewStep);
X = X(length(X),:);
[~,Xb] = MyPRK4(f,tRange,x0,moreStep);
disp('RK4')
Xb = Xb(length(Xb),:);
disp(Xb)
disp('RK4 error analysis')
disp((actual-X)./(actual-Xb))
fprintf('\n')

%% Mystery 1
[~,X] = Mystery1(f,tRange,x0,fewStep);
X = X(length(X),:);
[~,Xb] = Mystery1(f,tRange,x0,moreStep);
disp('Mystery 1')
Xb = Xb(length(Xb),:);
disp(Xb)
disp('Mystery 1 error analysis')
disp((actual-X)./(actual-Xb))
fprintf('\n')

%% Mystery 2
[~,X] = Mystery2(f,tRange,x0,fewStep);
X = X(length(X),:);
[~,Xb] = Mystery2(f,tRange,x0,moreStep);
disp('Mystery 2')
Xb = Xb(length(Xb),:);
disp(Xb)
disp('Mystery 2 error analysis')
disp((actual-X)./(actual-Xb))
fprintf('\n')

%% ode45 check
ode45(f,tRange,x0)
[~,X] = ode45(f,tRange,x0);
X = X(length(X),:)
