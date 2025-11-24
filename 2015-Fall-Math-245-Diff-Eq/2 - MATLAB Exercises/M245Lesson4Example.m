% Math 245 Lesson 4
% Jeremy Thompson
% 12 Aug 15

% Set up
clear
close all
clc

% Hello World
disp('Lesson 4 Example')

% Set up function and variables
f = @(x,y) x*y;
xval = linspace(-5,5,20);
yval = linspace(-4,4,20);

% Plot
dirfield(f, xval, yval)
grid on