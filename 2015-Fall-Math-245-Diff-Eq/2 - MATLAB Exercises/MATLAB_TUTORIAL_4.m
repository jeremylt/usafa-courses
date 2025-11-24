%%%% MATLAB TUTORIAL 4 %%%%
% Make sure you are on the editor tab (above) and hit the run/play symbol
% when you want to see this code executed.
clear all % Remember it is good to start with a clean slate :-)
close all
clc

%% HOW TO USE THE DSOLVE COMMAND

dsolve('D2y + 16*y = 0','y(0)=0','y(pi/2)=0','x')
% D2y means take the second derivative of y
% Dy means take the first derivative of y
% D3y means take the third derivative of y
% Dny means take the nth derivative of y
% The quotes 'D2x+16x=0' make MATLAB interpret x as a dependent variable.
% The '_' is called the character command or CHAR
% You can put initial conditions or boundary conditions after the ODE, but
% they are optional.  If you leave them out, you will get the general
% solution.
% The 'x' defines x as the independent variable for the solution to the ODE
dsolve('D2x + 16*x = 0','x(0)=0','x(pi/8)=0','t') 
% Gives solution for the BVP with boundary conditions x(0)=0 and x(pi/8)=0
dsolve('D2x + 16*x = 0','x(0)=0','Dx(0)=1','t') 
% Gives solution for the IVP with initial conditions x(0)=0 and x'(0)=1
dsolve('D2x + 16*x = 0','t') % Gives the general solution
clear all

%% HOW TO USE THE EZPLOT COMMAND

% Suppose we want to plot a SYMBOLIC function.  Then we need to use the
% ezplot() command as opposed to the plot() command because the plot()
% command only works with two vectors.

syms x % The independent variable must be defined symbolically before 
% using the ezplot() command.
ezplot(x^3) % This will plot the function f(x)=x^3 on a default interval of 
% MATLAB's choosing.
figure(2) % Opens a second figure so the next plot does not overwrite the 
% first plot
ezplot(x^3,[0,10]) % We can specify our own interval instead of letting 
% MATLAB choose.  This command will plot the function f(x)=x^3 over the 
% interval 0 < x < 10.
clear all

%% HOW TO USE FPRINTF

% The FPRINTF command is useful for combining a number or function along
% with text to display an answer.  % Suppose I solve for the maximum height
% and get:
max_height = 5; % Solved for max height and got 5
fprintf('\n The maximum height of the bridge is %f feet.',max_height)
% I just displayed a combination of text and numbers where %f is a place
% holder for the number I want to output amidst the text.  At the end of
% the command, I tell MATLAB what to put in for %f, in this case the value
% for max_height.
% NOTE: The \n is optional.  It tells MATLAB to put this sentence on a new
% line.

% Let's say I needed to display multiple answers in my sentence.
min_height = 2; % The minimum height of the bridge is 2 feet.
fprintf('\n The maximum height of the bridge is %f feet and the minimum height is %g feet.',max_height,min_height)
% This command will insert the values listed at the end for %f and %g in
% that respective order.
% NOTE: The \n is optional.  It tells MATLAB to put this sentence on a new
% line.
clear all

%% HOW TO USE THE DOUBLE COMMAND

% Sometimes MATLAB outputs an exact answer and you would prefer to have
% the approximate answer.  This is where the double command is helpful.
% Depending on how you use the FPRINTF command, it may be expecting a 
% decimal answer instead of an exact answer.  This is one example of when
% you would use the double command.

syms x % Defining x as a symbolic (free) variable so we can solve for it
solution = solve(log(x)==3,x) % Solving an equation for the variable x
% MATLAB has given us the exact answer, but suppose we want the decimal 
% approximation of the answer.
format short % Gives decimal approximations to four decimals
approx_solution = double(solution) % The double command does not literally 
% mean that it is multiplying the solution by 2.  It is approximating the 
% decimal form of the solution with DOUBLE PRECISION.
clear all

%% HOW TO PUT ANSWERS IN DIFFERENT FORMS

% MATLAB has different options on how to display answers.

format rational % Puts all answers in fraction form
A = [5 13; 1 4] % Defining A as a 2 x 2 matrix.
inv(A) % Computing the inverse of A
% Notice that by using the command "format rational", MATLAB has put all 
% answers in fraction form.  This can be extremely helpful if you are 
% looking for exact answers.
format short % Puts all answers in decimal form to the fourth decimal
inv(A) % Computing the inverse of A
% Notice that by using the command "format short", MATLAB has put all 
% answers in decimal form, rounded to the fourth decimal place.  
format long % Puts all answers in decimal form to the 15th decimal
inv(A) % Computing the inverse of A
% Notice that by using the command "format long", MATLAB has put all 
% answers in decimal form, rounded to the 15th decimal place.  
% This can be extremely helpful if you need to know your answers to more
% decimal places to reduce rounding error.
clear all

%% HOW TO TAKE AN IMPLICIT DERIVATIVE

% Suppose y is a function of x and we want to take the following derivative
% (d/dx)(x^2+y^2)
syms x y % I must define all variables, both dependent and independent
y = sym('y(x)'); % I am telling MATLAB to treat y as a function of x
diff(x^2+y^2,x) % Now I am simply taking the implicit derivative with 
% respect to x
% If I hadn't declared y as a function of x, when I executed the line
% diff(x^2+y^2,x), it would have treated y as a constant instead of a
% function, outputting 2*x as the answer instead of 2*x+2*y*y'.
clear all

%% HOW TO USE THE ASSUME AND LIMIT COMMANDS

% Suppose I want to take the limit of exp(-s*t) as t goes to infinity.
% Well this answer depends entirely on whether the parameter s is positive
% or not.
syms s t % Defining s as a variable parameter and t as my independent 
% variable
assume(s>0) % This tells MATLAB to assume that s is positive
limit(exp(-s*t),t,Inf) % This tells MATLAB to take the limit of exp(-s*t) 
% as t goes to infinity.
clear all

%% HOW TO TAKE DEFINITE AND IMPROPER INTEGRALS

% Suppose we want to take the integral of y=x^2+4 from a=0 to b=2
syms x % Defining x as the independent variable
y = x^2+4; % Defining y as a function of x
int(y,x,0,2) % This tells MATLAB to take the integral of y with respect to 
% x on the interval (0,2)

% Improper integrals are similar
syms s t b % Defining s as a parameter and t as the independent variable
assume(s>0) % Assume that the parameter s is positive
limit(int(5*exp(-s*t),t,0,b),b,Inf) % Integrate the function exp(-s*t) with respect to 
% t from 0 to infinity, which is an improper integral
clear all



%% HOW TO USE THE LAPLACE AND ILAPLACE COMMANDS

% The laplace() command is used to laplace transform a function of t to a
% function of s using Definition 4.1.1 in the book.
syms t % defines t as the independent variable
laplace(t^2) % Takes the laplace transform of t^2
laplace(sin(3*t)) % Takes the laplace transform of sin(3t)
laplace(exp(4*t)) % Takes the laplace transform of exp(4t)

% The ilapace() command is used to take the inverse laplace transform of a
% function of s and output a function of t
syms s % Defines s as the independent variable
ilaplace(2/(s^3)) % Takes the inverse laplace transform of 2/(s^3)
ilaplace(3/(s^2+9)) % Takes the inverse laplace transform of 3/(s^2+9)
ilaplace(1/(s-4)) % Takes the inverse laplace transform of 1/(s-4)

clear all
