clear all
close all
clc
% This example is the Eulers Method on the lesson 7 power point:
% dy/dx = 1/4 * x^2 * y , y(0)=1 , x=0 to 3 with step size h=0.5.
f = @(x,y) (1./4).*x.^2.*y; % Defining the slope function dy/dx
ytrue = @(x) exp(x.^3./12); % Defining the solution function found by hand
% using separation of variables
ndisplay(1)= 0; % Initializing the first n value to zero 
x(1) = 0; y(1) = 1; % Initializing so y(0)=1
actual(1) = ytrue(x(1)); % Initializing the first actual solution value
abserr(1) = abs(actual(1)-y(1)); % Initializing the first absolute error
% (which is zero)
pererr(1) = abserr(1)/abs(actual(1))*100; % Initializing the first percent rel err
% (which is also zero)
h = .5; % Setting step size
iterations = (3-x(1))/h; % Calculating how many iterations to get to x=3
for n=1:iterations
   ndisplay(n+1)=n;
   x(n+1)=x(n)+h; % Stepping forward the independent variable by step size
   y(n+1)=y(n)+h*f(x(n),y(n)); % Calculating next approximation using
   % Euler's method
   actual(n+1)=ytrue(x(n+1)); % Calculating the actual solution value
   abserr(n+1)=abs(actual(n+1)-y(n+1)); % Calculating absolute error
   pererr(n+1)=abserr(n+1)/abs(actual(n+1))*100; % Calculating percent rel error
end % Ending the FOR loop
fprintf('\n dy/dx = 1/4 * x^2 * y , y(0)=1 , Eulers method for x=0 to 3 with step size h=0.5 \n')
fprintf('\n       n         x         y      Actual  Abs. Err.  Percent Err. \n')
% Creating a header for the table
display([ndisplay;x;y;actual;abserr;pererr]') % Creating a tables for all the values
% using a matrix. The apostrophe performs a transpose, making the table
% vertical instead of horizontal.
