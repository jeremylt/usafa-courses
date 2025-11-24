clear all
close all
clc
x = -10:1:10;
y = x.^2;
y1 = x.^3./3;
plot(x,y)
hold on
plot(x,y1)
y2 = x+2;
figure(2)
plot(x,y2)
