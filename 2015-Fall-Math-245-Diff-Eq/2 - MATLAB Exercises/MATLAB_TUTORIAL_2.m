%%%% MATLAB TUTORIAL 2 %%%%
% Make sure you are on the editor tab (above) and hit the run/play symbol
% when you want to see this code executed.
clear all % Remember it is good to start with a clean slate :-)
close all
clc

%% HOW TO CODE "FOR LOOPS"

% If you need to repeat the same type of calculation several or even
% hundreds of times, it makes sense to write an algorithm to do it for you
% rather than typing thousands of lines of code.

% EXAMPLE #1
x = 0; % Before calculations begin, I am going to define my variable.
% So the starting value of x will be zero.
% for n=1:100 is how you start any for loop.  I am using n as my counter 
% but you can use i or any other letter you prefer.  In this 
% case I am going to perform this calculation 100 times before ending my loop.
% I can perform whatever number of calculations I want, it doesn't have to
% be 100.
for n=1:100 
    x = .5*x+1; % This is the calculation I will repeat 100 times.
    % Notice that the previous value of x is replaced each time.
end % Type end when you have established all the calculations you want to accomplish
disp(x) % This will display my final x value when 100 calculations have been completed.
clear all

% EXAMPLE #2
% Instead of replacing my variable everytime, I can keep them as a running
% list by using a vector.
x(1) = 0; % This means that I am now defining x as a vector.  x(1) means the first value of my vector x.
% NOTE: x(0) does not make sense to MATLAB because the zeroeth element of a
% vector does not exist.
% So this means the first value in my vector x will be 0.
for n=1:10 % This time I will perform my calculations 10 times.
    x(n+1)=.5*x(n)+1; % Remember, n is my counter, which represents what # calculation I am on.
    % This is a similar calculation to the previous example, except I am
    % creating a new value in the x vector each time instead of replacing
    % the last one.
end
disp(x) % Since x is a vector, this will display ALL the values of x. 
clear all

% EXAMPLE #3
% Sometimes you may need to perform more than one calculation each time in
% your loop.
x(1) = 2; % I am defining the first value of the vector x to be 2.
y(1) = 2; % I am defining the first value of the vector y to be 2.
f = @(x,y) x-y; % I want to define a function where I can input both x 
% and y at the same time, so I use the function handle from Tutorial #1.
for n=1:20 % I will perform my calculations 20 times.
    x(n+1) = x(n)+.5; % I want the value of x to increase .5 every time.
    y(n+1) = y(n)+.5*f(x(n),y(n)); % Notice that I am inputting the current 
    % values of x and y at the nth spot in their vectors into the function f which I previously defined.
    % This for loop will perform two calculations for each cycle for a
    % total of 20 cycles.
end
display([x;y]') % Remember, display() is a useful command to show the results of your calculations.
% So in this case I want to display a matrix with both the x and y vector, but the
% apostrophe ' changed x and y from row vectors to column vectors.  I chose
% that because it will be easier to read in the command window.
% To see how to input matrices, look at TUTORIAL #1.
clear all

%% HOW TO CODE "WHILE LOOPS"

% When the number of calculations you want to perform in your loop is not a
% preset number, but dependent on something else happening, you will want
% to use a WHILE LOOP instead of a FOR LOOP.

% EXAMPLE #4
% Let's say I want to perform a calculation on x as long as x is positive
x = 50; % Let's make x initially equal to 50.
while x>0 % As long as x is greater than zero, the calculation below will continue to be performed.
    x = x-9; % For each cycle of the loop, this calculation will be performed.
end % We end the WHILE LOOP the same way as the FOR LOOP.
disp(x) % I will display the final value of x.
clear all

% EXAMPLE #5
% Let's say we want to find the root of the polynomial x^3 -2x - 5 using
% interval bisection (a common root-finding method).
a = 0; fa = -Inf; % We start out knowing that our root is somewhere between 0 and 3.
b = 3; fb = Inf;
while b-a > eps*b % If the size of our interval b-a is too big, our root is not close enough and we need to keep going.
   x = (a+b)/2; % We guess that our root lies halfway between our endpoints.
   fx = x^3-2*x-5; % We need to know what the function value is at our new guess.
   if fx == 0 % If the function value at our guess is exactly zero, then we're done, we've found the root!!!
      break % If we've found the root, we can break for this loop altogether, we're done.
   elseif sign(fx) == sign(fa) % If the sign at f(x) is the same as fa, 
       % which was initially negative, then we'll move our left endpoint a to our new guess x.
       % We will also let fa=fx since they were the same sign anyways.
      a = x; fa = fx;
   else % If the sign at f(x) is the same as fb, which was positive, then we will move the right endpoint b to x
       % and let fb=fx since they are the same sign.
      b = x; fb = fx;
   end % This end is not ending the WHILE LOOP, it is ending the if, elseif, else statements which provided us our 
   % three possible cases.
end % This end actually ends the WHILE LOOP.
disp(x) % This will show us our approximate root x.

%% THE ODE45 SOLVER

% MATLAB has a built-in numerical solver called ode45. It works for most ODEs 
% and is more computationally efficient than Euler’s method; it does this by 
% varying the stepsize (i.e., reducing/increasing h to achieve about the same 
% accuracy at each time step.)  

% Let's say we want to estimate y(0.5) given that y' = y^2 + t^2 and y(0)=1
tspan = [0 .5]; % We want to start our estimation at t=0 and end at t=0.5
y0 = 1; % Our initial condition is y(0)=1
[T,Y] = ode45(@(t,y) y.^2+t.^2,tspan,y0); % The first term inside the ode45 
% solver should be the differential equation.  The next should be the 
% time-span and the last should be the initial condition.
plot(T,Y) % This will show what my estimated solution looks like.

% HOW TO USE ODE45 WITH A SYSTEM OF EQUATIONS SUCH AS IN 2.9.13
system = @(t,f) [f(1)*(1-.1*f(1)-.05*f(2));f(2)*(1.7-.1*f(2)-.15*f(1))];
% This command sets up two different equations:
% dx/dt = f(1)*(1-.1*f(1)-.05*f(2)) where f(1) represents x and f(2)
% represents y
% dy/dt = f(2)*(1.7-.1*f(2)-.15*f(1))where f(1) represents x and f(2)
[T,F] = ode45(system,[0 100],[1 1])
% This will create the data points for your two functions x(t) and y(t)
% The [0 100] is the time span
% The [1 1] specifies [x(0) y(0)] respectively
plot(T,F)
% This will plot both x(t) and y(t) on the same graph

% ALTERNATE WAY TO SOLVE A SYSTEM OF EQUATIONS
% To solve a SYSTEM OF EQUATIONS numerically using ode45, you must first
% use a function file to create the system of equations.  See the file
% "rigid.m" under course materials on the course website that creates the 
% system of equation for 2.9.13 from the book.  Then you may use your rigid 
% function file like this:
[T,F] = ode45(@rigid,[0 100],[1 1]);
% This will create the data points for your two functions x(t) and y(t)
% The [0 100] is the time span
% The [1 1] specifies [x(0) y(0)] respectively
plot(T,F)
% This will plot both x(t) and y(t) on the same graph
