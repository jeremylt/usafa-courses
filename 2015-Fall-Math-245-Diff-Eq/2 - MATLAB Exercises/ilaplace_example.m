clear all
close all
clc
syms s
ilaplace(2/(s^3)) % ilaplace is the command to take the inverse laplace transform of a function
ilaplace(3/(s^2+9))
ilaplace(s/(s^2+4))
ilaplace(1/(s-4))