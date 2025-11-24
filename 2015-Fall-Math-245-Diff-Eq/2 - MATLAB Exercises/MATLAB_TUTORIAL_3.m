%%%% MATLAB TUTORIAL 3 %%%%
% Make sure you are on the editor tab (above) and hit the run/play symbol
% when you want to see this code executed.
clear all % Remember it is good to start with a clean slate :-)
close all
clc

%% HOW TO TAKE DERIVATIVES AND INTEGRALS

% Suppose we want to take the derivative of f(x)=x^3+2x^2-4x+1
syms x % First we need to define the independent variable in our function
% as a symbolic (free) variable.
f = x^3+2*x^2-4*x+1; % Then we define our function using x
% NOTE: I do not need dots here since x is not a vector
diff(f,x) % This command will take the derivative of f with respect to x
diff(f,x,2) % This command will take the second derivative of f with 
% respect to x
diff(f,x,3) % This command will take the third derivative of f with 
% respect to x

% Suppose we want to take the integral of the same function
int(f,x) % This command will take the integral of f with respect to x
clear all % I just cleared the variable x and the function f
% NOTE: MATLAB leaves off the constant of integration (+ C) when performing
% the int() command.  You should put the + C back into your work by hand.

% Suppose we want to take partial derivatives of a multivariable function
syms x y % This defines both x and y as symbolic variables
f = x^2+y^2; % I just defined f as a function of x and y
% NOTE: I do not need dots since x and y are not vectors
diff(f,x) % This command will take the partial derivative of f with respect
% to x
diff(f,y) % This command will take the partial derivative of f with respect
% to y

% The command is similar for integrals
int(f,x) % This command will integrate f with respect to x
int(f,y) % This command will integrate f with respect to y
clear all

%% HOW TO TAKE THE DETERMINANT OF A MATRIX

% Suppose we want to take the determinant of the following matrix:
% A = [e^(4x), e^(3x);       Notice that the bottom two functions
%      4e^(4x),3e^(3x)];     are the derivatives of the top two functions
% First we will set up the top two functions
syms x % I need to define x as a variable
f1 = exp(4*x); % I do not need dots since x is not a vector
f2 = exp(3*x);
A = [f1,        f2;          % This will define my matrix as seen above
    diff(f1,x), diff(f2,x)];
det(A) % The command det() will take the determinant of the matrix A
clear all

%% HOW TO USE MATRICES TO SOLVE MULTIPLE EQUATIONS

% We can use matrices to solve for multiple constants at once.
% Suppose we want to solve for the following unknown constants:
% -8A=0
% -8B+8D=0
% 2A-8C+4E=0
% -8D=1
% -8A-8E=0
% -4B+2D-8F=-3

% Instead of using a bunch of substitutions, we can set up a matrix.
% This matrix will represent the left side of the equation
% Each row represents an equation
% Each column represents an unknown constant
%     A  B  C  D  E  F
M = [-8, 0, 0, 0, 0, 0; % -8A=0
      0,-8, 0, 8, 0, 0; % -8B+8D=0
      2, 0,-8, 0, 4, 0; % 2A-8C+4E=0
      0, 0, 0,-8, 0, 0; % -8D=1
     -8, 0, 0, 0,-8, 0; % -8A-8E=0
      0,-4, 0, 2, 0,-8]; % -4B+2D-8F=-3
% NOTE: You do not need to put the rows on separate lines or put spaces
% after commas for MATLAB to understand how to construct matrices.
% This next matrix will represent the right side of the equation
Q = [0; % -8A=0
     0; % -8B+8D=0
     0; % 2A-8C+4E=0
     1; % -8D=1
     0; % -8A-8E=0
    -3]; % -4B+2D-8F=-3
% We have now set up the matrix equation M*X=Q where X is the vector
% containing the unknown constants, which we want to solve for.
% X = [A;
%      B;
%      C;
%      D;
%      E;
%      F];
% To solve for X, we need to multiply both sides by the inverse of M
format rational % This will put all answers in fraction form, which is 
% helpful if we are looking for exact answers.
X = M\Q % This will output a vector representing the unknown constants
format short % This will put all answers in decimal form to the 4th decimal
X = inv(M)*Q % This is an alternative way to find X using the inverse 
% command.  We will learn more about matrix inverses in Chapter 8. 
% So then we see that 
% A = 0
% B = -0.125
% C = 0
% D = -0.125
% E = 0
% F = 0.4063
clear all

%% HOW TO USE THE SOLVE COMMAND TO FIND MULTIPLE ROOTS

% Suppose we want to solve a characteristic equation m^2+m-6=0
syms m % I defined m as a variable so I can use it in the solve command
roots = solve(m^2+m-6==0,m) % I stored the two roots of the equation in a 
% vector called roots
roots(1) % This will output my first root
roots(2) % This will output my second root
clear all

%% HOW TO USE THE DOUBLE COMMAND

syms x % Defining x as a symbolic (free) variable so we can solve for it
solution = solve(log(x)==3,x) % Solving an equation for the variable x
% MATLAB has given us the exact answer, but suppose we want the decimal 
% approximation of the answer.
format short % Gives decimal approximations to four decimals
approx_solution = double(solution) % The double command does not literally 
% mean that it is multiplying the solution by 2.  It is approximating the 
% decimal form of the solution with DOUBLE PRECISION.
clear all

%% HOW TO USE THE IF ELSEIF ELSE COMMAND

% Suppose we pick a number at random.  If the resulting number is positive,
% I want to display that I have a positive number, but if the result is
% negative, I want to display that my number is negative.
number = random('Normal',0,1,1,1) % I am picking one random number from the 
% normal distriubution with a mean of 0 and a standard deviation of 1.
% I need to divide my situation into 3 possible cases:
% A: The number could be exactly zero
% B: The number could be positive
% C: The number could be negative (this is the only possibility if the
% first two are not true)
if number==0 % I am defining my first possibility
    disp('My number is zero.') % If the IF statement is true, I want to 
    % state that the number is zero.
elseif number>0 % This is case two, which we will assign to the else if 
    % statement because we still have one more possibility
    disp('My number is positive.')
else % Since there is only one option left I just use the else command
    disp('My number is negative.')
end % This ends the IF ELSEIF ELSE three case scenario
% NOTE: You can have multiple elseif's (or none) depending on how many
% cases there are in your scenario.
clear all

%% HOW TO USE THE SOLVE COMMAND FOR MULTIPLE EQUATIONS

% Suppose we wanted to solve for c1 and c2 given a set of boundary 
% conditions:
% y = c1*exp(x)*cos(x) + c2*exp(x)*sin(x)
% y(0)=1, y(pi/2)=1
syms c1 c2 x
% I need to define c1 and c2 as symbolic variables because I will be
% solving for them.  I need to define x as a symbolic variable because it
% is the variable in my function.
y = c1*exp(x)*cos(x)+c2*exp(x)*sin(x);
% I just defined my function y.  NOTE: I did not need the "." because x is
% not a vector.
[Sc1,Sc2]=solve(subs(y,0)==1,subs(y,pi/2)==1)
% This will output the solution for c1 as Sc1 and the solution for c2 as
% Sc2.  In the solve command, I simply listed both equations with a comma
% in between.  The subs() command is short for substitute.  subs(y,x,pi)
% means substitute into the function y the value of pi for x.  I need the
% double = since that is the syntax that the solve command is expecting.
% Looking at the results, I see that c1=1 and c2=exp(-pi/2).
% So then my final solution is 
% y = (1)*exp(x)*cos(x) + exp(-pi/2)*exp(x)*sin(x)
particular_solution = Sc1*exp(x)*cos(x)+Sc2*exp(x)*sin(x)
% This will output my particular solution with the values for c1 and c2
% plugged in.
clear all

%% HOW TO USE EZPLOT TO PLOT A SYMBOLIC FUNCTION

% The command plot(x,y) is only supposed to be used on vectors (one input
% vector and one output vector with the same number of elements).  On the 
% other hand, the command ezplot(f) is meant to be used on symbolic 
% functions.
syms x % We must first define a symbolic variable if we want to create a 
% symbolic function.
f = x^2 % We have now defined f(x)=x^2 as a symbolic function.  This is not
% like the function handle f = @(x) x.^2, which is meant to accept vector 
% or matrix inputs.  Notice that we do not need the x.^2 for the symbolic 
% function since we are not dealing with vectors.
ezplot(f) % Unlike plot(x,y), ezplot only needs one input, the symbolic 
% function itself
% NOTE: The command ezplot chooses a default interval, in this case [-6,6]
ezplot(f,[0,6]) % Suppose we want to choose our own interval to plot over,
% in this case the interval [0,6].  We can do that by adding an optional 
% second input to the command ezplot.
clear all

%% HOW TO USE THE SIMPLIFY COMMAND

syms x % Defining x as a symbolic (free) variable
% Sometimes answers can appear much more complicated than they really are.
% For example, suppose you saw the answer below appear in your command 
% window:
ans = 3*x^2 + 4*x^3*((sin(x))^2+(cos(x))^2) - 3*x^4*x^(-2) - 4*x^3
% It turns out that there is a much simpler version of this answer. 
% If we were trying to simplify the answer on paper, we would use whatever
% algebra techniques or trig identities we could remember.  In MATLAB, you
% just use the simplify() command
simplify(ans) % MATLAB will use algebra and trig identities to rearrange 
% the answer in the simplest format possible
% Notice that our answer was equivalent to zero!
ans = 3*x^2 + 4*x^3*((sin(x))^2+(cos(x))^2) - 3*x^4*x^(-2) - 4*x^3
simple(ans) % This is an alternate command to simplify.  The good thing 
% about it is that it actually shows the algebra steps in between and tries
% to explain somewhat how MATLAB got its simplified answer
clear all
