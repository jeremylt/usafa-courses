%%%% MATLAB TUTORIAL 5 %%%%
% Make sure you are on the editor tab (above) and hit the run/play symbol
% when you want to see this code executed.
clear all % Remember it is good to start with a clean slate :-)
close all
clc

%% HOW TO SET UP A MATRIX AND USE BASIC MATRIX COMMANDS

% Suppose we want to set up the following matrix in MATLAB:
% A = 1  -1   0
%     3   0   2
%     1   1   1
A = [1,-1,0;3,0,2;1,1,1] % Elements of the same row can be separated by 
% commas.  If we want to go to the next row, we need to use a semicolon ;
A = [1 -1 0; 3 0 2; 1 1 1] % Elements of the same row can also be 
% separated by spaces instead of commas.  We still need to use semicolons 
% to separat rows.

transpose(A) % This command takes the transpose of matrix A

inv(A) % This command takes the inverse of matrix A, PROVIDED that the 
% matrix A is nonsingular

det(A) % This command takes the determinant of matrix A

% There are some other ways to define matrices besides using brackets []
B = rand(3,3) % This will create B as a 3 x 3 matrix where the elements of 
% B are chosen randomly
C = rand(2,4) % This will create C as a 2 x 4 matrix where the elements of 
% C are chosen randomly
D = eye(4,4) % This will create D as a 4 x 4 identity matrix
E = zeros(5,2) % This will create E as a 5 x 2 matrix where all the 
% elements are zeros
F = ones(2,3) % This will create F as a 2 x 3 matrix where all the 
% elements are ones

A*B % This command performs matrix multiplication.  NOTE: The 
% multiplication B*A would not produce the same result in general!

A + B % This command performs matrix addition

A - B % This command performs matrix subtraction

2*A + 3*B % This command performs matrix addition and scalar multiplication
clear all

%% HOW TO PUT AN AUGMENTED MATRIX IN REDUCED ROW-ECHELON FORM (RREF)

% Suppose we want to set up the augmented matrix for the following system:
% 2x1 + 6x2 + x3 = 7
% x1 + 2x2 - x3 = -1
% 5x1 + 7x2 - 4x3 = 9

A = [2 6 1 7; 1 2 -1 -1; 5 7 -4 9] % %This is the augmented matrix

rref(A) % This command puts the augmented matrix in reduced row-echelon 
% form (RREF)

% By inspection, we can deduce what the solution is:
% x1 = 10
% x2 = -3
% x3 = 9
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

%% HOW TO USE THE SOLVE COMMAND TO FIND MULTIPLE ROOTS

% Suppose we want to solve a characteristic equation m^2+m-6=0
syms m % I defined m as a variable so I can use it in the solve command
roots = solve(m^2+m-6==0,m) % I stored the two roots of the equation in a 
% vector m
roots(1) % This will output my first root
roots(2) % This will output my second root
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

%% HOW TO USE MATRICES TO SOLVE A LINEAR SYSTEM OF EQUATIONS

% We can use matrices to solve for multiple constants at once.
% Suppose we want to solve for the following unknown constants:
% -8a=0
% -8b+8d=0
% 2a-8c+4e=0
% -8d=1
% -8a-8e=0
% -4b+2d-8f=-3

% Instead of using a bunch of substitutions, we can set up a matrix.
% This matrix will represent the left side of the equation
% Each row represents an equation
% Each column represents an unknow constant
%     a  b  c  d  e  f
A = [-8, 0, 0, 0, 0, 0; % -8a=0
      0,-8, 0, 8, 0, 0; % -8b+8d=0
      2, 0,-8, 0, 4, 0; % 2a-8c+4e=0
      0, 0, 0,-8, 0, 0; % -8d=1
     -8, 0, 0, 0,-8, 0; % -8a-8e=0
      0,-4, 0, 2, 0,-8]; % -4b+2d-8f=-3
% NOTE: You do not need to put the rows on separate lines or put spaces
% after commas for MATLAB to understand how to construct matrices.
% This next matrix will represent the right side of the equation
B = [0; % -8A=0
     0; % -8B+8D=0
     0; % 2A-8C+4E=0
     1; % -8D=1
     0; % -8A-8E=0
    -3]; % -4B+2D-8F=-3
% We have now set up the matrix equation A*X=B where X is the vector
% containing the unknown constants, which we want to solve for.
% X = [a;
%      b;
%      c;
%      d;
%      e;
%      f];
% To solve for X, we need to multiply both sides by the inverse of A
format rational % This will put all answers in fraction form, which is 
% helpful if we are looking for exact answers.
X = inv(A)*B % This will output a vector representing the unknown constants
% So then we see that 
% a = 0
% b = -0.125
% c = 0
% d = -0.125
% e = 0
% f = 0.4063
clear all
