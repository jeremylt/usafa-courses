%%%% MATLAB TUTORIAL 1 %%%%
% Make sure you are on the editor tab (above) and hit the run/play symbol
% when you want to see this code executed.
%% HOW TO USE COMMENTS
% In MATLAB the percent symbol, %, is used to create comments
%{  
A block of comments can be inserted using the %{ ... %} symbols.
All of the material typed within the block is considered a comment and
is ignored by the compiler.  
Notice that you can go under File :: Preferences... in the main MATLAB 
window and change fonts, colors, etc.
%}

% IMPORTANT: In all of your MATLAB Exercises, you will be graded not only on the
% correctness of your code, but also on the clearness of your comments that
% explain what your code is doing and why you chose the commands you did.
% To organize your code into different problems or into different sections
% of a problem, you can use the double percent sign, seen below.

%% THIS IS WHAT A NEW SECTION LOOKS LIKE
% Notice how the comments under the double percent sign are in bold script.
% When you use the publish tab (look up) to turn in your work, having your code
% organized in sections will make your work neat, easy to read, and
% easy to grade.

%% CLEARING THE WORK SPACE FOR A NEW PROBLEM
% The CLEAR ALL command clears the values of all of the variables in the
% workspace.
clear all  

% The CLOSE ALL command closes any open graphs or figures.
close all

% The CLC command clears the entire command window.
clc

% It is a good practice to always use these three commands at the start of
% a new problem to clear your work space unless you have a specific reason 
% to keep some figures or variables from a previous problem or section.

%% THE HELP COMMAND
% Use the HELP command for a description of any MATLAB command.
% For example type "help linspace" in the command window and you will see a 
% new tab with information and example code using this command.
help linspace

%% THE DOC COMMAND
% The doc command is very similar to the help command, except it will bring 
% up a new window instead of a new tab, which can be helpful to click back
% and forth between.
doc linspace

%% SOME BASIC COMMANDS

% Use LINSPACE() to create a row vector of equally spaced points.
% In this case the vector is a row vector with 11 entries including 0 and 1
xPlt = linspace(0,1,10)  

% Use ' at the end of a vector or matrix to TRANSPOSE it (flip it).
xPlt'  
% xPlt was a row vector, which has been transposed into a column vector.  
 
% NOTE: The output to the screen is "ans = ..."
% When a variable name is not used and information is output on the screen, 
% then the variable is automatically named "ans"
yPlt = xPlt'
%Since we have now named the output column vector, the command window shows
%"yPlt = ..." instead of "ans = ..."

% Use ; to SUPPRESS the OUTPUT of a command
yPlt = xPlt';
% This command will still create the vector yPlt, but you will not see the
% results in the command window.  You can still use the newly created yPlt
% vector for other operations or plotting.  Notice that it still shows up
% in the variable window.  Suppressing outputs is extremely helpful in
% keeping your command window free of unnecessary clutter, especially when
% you are creating vectors or matrices with thousands of elements.  You
% really don't need to see all of that for every operation.

% How to input a matrix in MATLAB:
% A = 0 1 3
%     2 4 6
%     7 2 1
% In order to type the above matrix, I start with brackets  (A = []).
A = [0,1,3;2,4,6;7,2,1]
% Notice that elements of the same row are separated by commas,
% and the different rows are separated by semicolons.
% If I don't need to see all the elements, try suppressing the output.
B = [3,5;7,10];
% You can see in the variable window that a new 2x2 matrix has been
% created, you simply don't see it on the command window.

% Use the DISP() command to display output to the screen.
disp('This is a test of the display command, i.e. disp()')
disp(xPlt')  % In this case, no variable name is assigned

clear all
syms x % syms x will define x as a symbolic variable if I want to solve an 
% equation with x, differentiate a function with x or integrate a function 
% with x
solve(x^2+x+6==0,x)
% The solve command will solve an equation for whatever variable is at the
% end after the comma, in this case x.
% NOTE: In the solve command, you must use double equal signs for your
% equation.

%% PLOTTING
% A principle use of MATLAB is visualization.  During the course you will routinely
% use MATLAB to plot data.  It is critical to remember that MATLAB's primary 
% method for inputing and outputing information is via vectors and matrices

% Use the dot operator to perform multiplication/division on each individual element
% of a vector or matrix.
% EXAMPLE: [1 -2 3 -4].^2 = [1 4 9 16] and [1 -2 3 -4].*[5 -6 7 -8] = [5 12 21 32]
% EXAMPLE: [8 16 9 6]./2 = [4 8 4.5 3]
% Notice the dot operator is used for elementwise computation. 
% Meanwhile, [1 -2 3 -4]*[5 -6 7 -8] gives an error because MATLAB is trying 
% to multiply the two vectors together as a whole instead of multiplying 
% the individual elements of each vector.
xPlt = linspace(0,1,10)  
yPlt = xPlt.^2  % yPlt is assiged the values of xPlt squared
% errorPlt = xPlt^2  %  If you uncomment this line (delete the %), an error will occur.
% because 1x4 cannot multiply with 1x4.

% Use the PLOT() command to create a graph of an output vector vs an input
% vector.
plot(xPlt,yPlt)
% Notice that the two vectors must be row vectors of the same size, in this
% case xPlt and yPlt both have 11 elements.  The first vector listed will
% be treated as the input vector while the last vector will be treated as
% the output vector.

% Use FIGURE() to open a new window for graphing without writing over the
% previous open window.  We already have an open figure from the previous
% plot command, so let's open a second figure.
figure(2)  

% Again, use the HELP command, i.e. type "help plot" in the command window
% for more information and examples.  You will see that there are many
% different options available with the PLOT command.
plot(xPlt,yPlt,'r:','linewidth',3)
% Here we changed the color of the curve to red and changed the thickness
% of the curve to 3.

% You can change the range and domain of the plot using the 
% axis([xMin,xMax,yMin,yMax]) command.
figure(3)
plot(xPlt,yPlt);
axis([0,0.5,0,1]);
% Now we have restricted our view to 0 < x < 0.5 and 0 < y < 1

close all
% This just closed all open figures, including figures 1, 2 and 3

% If I want to plot two curves on the same figure, I need to use the
% command HOLD ON 
% Alternatively, plot(x1,y1,x2,y2) will plot y1 vs x1 AND y2 vs x2 on the
% same graph.
zPlt = xPlt.^3 % I defined a new output vector as the cube of xPlt by using the dot command
plot(xPlt,yPlt)
hold on % This will ensure that we are still plotting on the same open figure without overwriting any previous plots
plot(xPlt,zPlt)
hold off % Now any new plots will be overwritten on top of the existing plots since we didn't open a new figure
plot(xPlt,yPlt,'b') % Notice how the only curve on our open figure is the blue 
% curve that we just plotted, which overwrote everything else that was previously plotted.

%{  
The symbol @() is used to define functions using variables.  These functions can be 
evaluated at particular numeric values.  This formulation is very handy for graphing
and numerical computing.
%}  
f = @(x) x.^2;  % Note the use of .^ for elementwise powers
fAt2 = f(2)  % The function evaluated at 2, i.e. f(2)
fAt3 = f(3)
figure(2)
plot(xPlt,f(xPlt),'k')  % A plot of f at all of the points in the vector xPlt

% The symbol @() can be used to create functions with multiple variables
g = @(x,y) x.*cos(y);  % Note the use of .* for elementwise multiplication
g(1,pi)  % "pi" is the MATLAB constant for 3.14159265...
figure(3)
plot(xPlt,g(xPlt,0),xPlt,g(xPlt,1),xPlt,g(xPlt,2))  % Multiple plots on the same axis
%{ 
NOTE!  Within the definition of a function you want to use elementwise multiplication
and division.  This is not necessary for addition/subraction since MATLAB already 
assumes addition and subtraction are done elementwise.  Thus, you want to use
.*  ./  .^   when defining a function using @().
%}

%% HOW TO TAKE DERIVATIVES AND INTEGRALS

% Suppose we want to take the derivative of f(x)=x^3+2x^2-4x+1
syms x % First we need to define the independent variable in our function
% as a symbolic (free) variable.
f = x^3+2*x^2-4*x+1; % Then we define our function using x
% NOTE: I do not need dots here since x is not a vector
diff(f,x) % This command will take the derivative of f with respect to x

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