%%%% MATLAB EXERCISE 1 %%%% 
%{
Below are problems for you to complete and submit.  All problems referenced
by section and page number are from "Advanced Engineering Mathematics" 5th 
edition by Zill and Wright.  
%}

% If you need help, see MATLAB TUTORIAL 1, use the help command and/or the
% doc command.  The MATHSOFT.COM website is a great place to seek help as 
% well.  If you still need more help, see your instructor.  Appropriately
% document all sources of help.

% REQUIRED: You MUST comment your code to recieve credit ont he problem.  
% The comments you make display your understanding of the problem and the 
% process/method you are using to solve the problem. 

% Unless directed otherwise, you may use any commands that you are 
% familiar with that will answer the problem CORRECTLY.  However, you must
% demonstrate your understanding of the code you used through adequate 
% commenting.

% When you are ready to turn in your work, go to the publish tab and
% publish as a PDF.  You will submit this PDF to your instructor.  
% Failure to submit the assignment as a .pdf file will result in an 
% automatic reduction of 25% for not following directions.  You will save 
% the assignment in the following format:

% Lastname_Firstname_MatLab#_Section
%
% For example: Cadet Joseph Smith in section T3A would save his first
% Matlab assignment as Smith_Joseph_MatLab1_T3A

%% Problem #1
% Consider Section 1.1 problem #21 page 10 of Zill & Wright and perform the 
% following:
%
% A. Plot the solution function P(t) with c1 = 3 on the time interval 
%    [0,20].
%
% B. Use the AXIS command to ONLY display your results with time values
%    from 0 seconds to 10 seconds and population values from .5 to 1.2. 
%    
% C. Use some sort of display command to state what the solution interval
%    is for the given solution.
%
% NOTE: You may not use the command ezplot() to answer this question!

%%%% TYPE CODE HERE %%%%

%%
clear all
close all
clc

figure(1)
C1 = 3;
t = 0:.01:20;
P = (C1.*(exp(t)))./(1+(C1.*(exp(t))));
plot(t,P)
axis([0 10 .5 1.2])

clear t 
syms t
PUndefined(t) = (1+(3*(exp(t))))
undefined = solve(PUndefined(t)==0,t)
disp('Since the solution represents a population at a specific time,')
disp('the solution is defined on the interval from [0,Inf)')
%% Problem #2
% Consider Section 1.2 problem #2 pg 16 of Zill & Wright and perform the 
% following:
%
% A. Use the SOLVE command and the SUBS command to solve for the unknown 
%    constant, C1, given the inital condition specified in the problem.
%    Ensure you DO NOT suppress the output of the solved constant.
%
% B. Plot the solution function y(x), given your initial condition, 
%    on the interval [-1.5,6].  Use the "AXIS auto" command instead of 
%    specifying values of the axes as you did in problem #1.
%
% C. Use some sort of display command to state what the solution interval
%    is for the given solution.
% 
% NOTE: You may not use the command ezplot() to answer this question!
%%%% TYPE CODE HERE %%%%
clear all
clc

syms y(x,c1)
y(x)=1./(1+c1.*exp(-x))
Sc1 = solve(subs(y,x,-1)==2,c1)

y2(x)=1./(1+Sc1.*exp(-x))
x=-1.5:.01:6;
figure(2)
plot(x,y2(x))
axis auto
clear x 
syms x
undefined = solve(1+Sc1.*exp(-x)==0,x);
disp(' the solution is defined on the interval from [-log(2*exp(1)),Inf)')
%% Problem #3
% Consider Section 1.2 problem #8 pg 16 of Zill & Wright.
%
% A. Use the SOLVE, DIFF and the SUBS command to solve for the unknown 
%    constants, C1 and C2, given the inital condition specified in the 
%    problem. Ensure you DO NOT suppress the output of the solved 
%    constants.
%
% B. Plot the solution function, x(t), with the stated inital conditions:
%    x(pi/2) = 0 and x'(pi/2) = 1  on the interval [0,pi].
%
% C. Use some sort of display command to state what the solution interval
%    is for the given solution.
%
% NOTE: You may not use the command ezplot() to answer this question!
%%%% TYPE CODE HERE %%%%
clear all
clc

syms x(t,c1,c2)
x(t)=(c1*cos(t)) + (c2*sin(t))

[Sc1,Sc2] = solve(subs(diff(x),t,pi/2)==1,subs(x,t,pi/2)==0,c1,c2)

x2(t)=(Sc1*cos(t)) + (Sc2*sin(t))
t=0:.01:2*pi;
figure(3)
plot(t,x2(t))
axis auto
disp('the solution is defined on the interval from (-Inf,Inf)')
%% Problem #4
% Reference Section 1.3 problem #17 pg 26 and the discussion of "Falling
% Bodies and Air Resistance" on page 23 of Zill & Wright.  
%
%  A. Construct a first order differential equation to model the velocity 
%     at time, v(t), of a 10 kilogram body falling through the air.  Assume 
%     the body initially begins its fall from rest, v(0) = 0, and that
%     the air resistance is proportional to the square of the velocity. 
%     (Assume gravity is constant at 9.8 m/s). 
%
%  B. Write MatLab code to solve for the the equilibrium points for this
%     ODE and ensure the outputs are NOT suppressed.  
%  
%  C. Plot a direction (slope) field for the given differential equation
%     with the axis of the slope field set as follows, time [0,10] and
%     velocity [0,20].
%
%  D. Assume the soln to the above ODE, with given initial conditions is:
%     v(t) = -(7*2^(.5)*(exp(-(7*2^(.5)*t)/5)-1))/(exp(-(7*2^(.5)*t)/5)+1)
%     Plot the solution curve as an overlay of the direction field you
%     plotted in part C.  Your will need to use the "HOLD on" and 
%     "HOLD off" commands.
%  
% NOTE: The m-file dirfield.m under course materials on the course website 
% may serve as a good starting place.
% Use some sort of display command to state what the solution interval is.
% NOTE: You may not use the command ezplot() to answer this question!
%%%% TYPE CODE HERE %%%%
clear all
format short
syms v
m = 10
g = 9.8
k = 1
dv(v) = g-((k/m)*v^2)

EquilV = double(solve(dv==0,v))


f=@(t,v) (49/5) - v^2/10
figure(4)
dirfield(f,0:1:10,0:1:20)
hold on
syms t
solution(t) = dsolve('Dv - (49/5) + v^2/10 = 0', 'v(0)=0', 't')

t=0:.01:10;
plot(t,solution(t))
hold off

%% Problem #5
% Consider Section 2.2 problem #6 pg 40 of Zill & Wright.
% 
%  A.  Plot a direction (slope) field for the given differential equation.  
% 
%  B.  Write code to solve this problem using seperation of variables 
%      (hint: solve the left-hand side and right-hand side seperately and 
%      them combine them to form the solution.  Don't forget about the 
%      arbitrary constant!)
%
%  C.  On three seperate figures, overlay on the direction field of the ODE
%      from part A the solution curve corresponding to the following 
%      initial conditions: 
%           1. y(0) = 1 
%           2. y(1) = 2 
%           3. y(2) = -1
%      Use the LEGEND command to display the specific solution of each 
%      plot on it's respective graph. 
%
%  D.  Use the TITLE command to display the interval of solution
%      for each of the soultions/graphs in part C.
%
% NOTE: You may not use the command ezplot() to answer this question!
% NOTE: The m-file dirfield.m under course materials on the course website 
% may serve as a good starting place.
%%%% TYPE CODE HERE %%%%
clear all
clc

format short
g=@(x,y) -2*x*y^2
figure (5)
dirfield(g,-5:.5:5,-5:.5:5)


syms x y c
LHS = 1/y^2
part1 = int(LHS,y)

RHS = -2*x
part2 = int(RHS,x)
part2wC = part2 + c
soln = solve(part1==part2wC, y)


% for y(0)=1
C1 = solve(subs(soln,x,0)==1)
soln1 = subs(soln,c,C1)
y1(x) = 1/(x^2 + 1)

% for y(1)=2
C2 = solve(subs(soln,x,1)==2)
soln2 = subs(soln,c,C2)
y2(x) = 1/(x^2 - 1/2)

% for y(2)=-1
C3 = solve(subs(soln,x,2)==-1)
soln3 = subs(soln,c,C3)
y3(x) = 1/(x^2 - 5)

figure(6)
dirfield(g,-5:.5:5,-5:.5:5)
hold on
x=-10:.01:10;
plot(x,y1(x))
hold off
hleg1 = legend('dirfield','dirfield','y(x) = 1/(x^2 + 1)');
title('for IC of y(0) = 1')

figure(7)
dirfield(g,-5:.5:5,-5:.5:5)
hold on
x=-10:.01:10;
plot(x,y2(x))
hold off
hleg2 = legend('dirfield','dirfield','y(x) = 1/(x^2 - 1/2)');
title('for IC of y(1) = 2')

figure(8)
dirfield(g,-5:.5:5,-5:.5:5)
hold on
x=-10:.01:10;
plot(x,y3(x))
hold off
hleg3 = legend('dirfield','dirfield','y(x) = 1/(x^2 - 5)');
title('for IC of y(2) = -1')

