% Math 245 Lesson 3
% Jeremy Thompson
% 12 Aug 15

% Set up
clear
close all
clc

% Hello World
disp('Hello World')

% Set up function and variables
f = @(x,y) 2*x*y/(x^2-9);
xval = linspace(-5,5,20);
yval = linspace(-5,5,20);

% Plot
dirfield(f, xval, yval)