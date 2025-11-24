% Jeremy L Thompson - 31 Jan 2014 %
% A Simple Graphing Demo Showing the Importance of Understanding Limits and
% Continuity %

clear;
clc;

a = 50;

x = linspace(-5, 5, a);
y = linspace(-5, 5, a);

[X, Y] = meshgrid(x, y);

Z1 = 1 ./ (-X .^ 2 - Y .^ 2);
Z2 = X + Y;

subplot(1, 2, 1)
surf(X, Y, Z1)
subplot(1, 2, 2)
surf(X, Y, Z2)