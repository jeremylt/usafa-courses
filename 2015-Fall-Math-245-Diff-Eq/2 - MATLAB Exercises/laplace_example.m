clear all
close all
clc
syms t
laplace(t^2) % laplace is the command to take the laplace transform of a function
laplace(sin(3*t))
laplace(cos(2*t))
laplace(exp(4*t))