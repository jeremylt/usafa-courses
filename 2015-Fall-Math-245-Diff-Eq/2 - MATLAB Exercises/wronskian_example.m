%% Wronskian Example
clear all
close all
clc
syms x % defines x as a symbolic variable
f1 = 1+x; f2 = x; f3 = x^2;  % this is our set of functions
ff1 = diff(f1,x); ff2 = diff(f2,x); ff3 = diff(f3,x);  % first derivative of each function
fff1 = diff(ff1,x); fff2 = diff(ff2,x); fff3 = diff(ff3,x); % second derivative of each function
W = [f1 f2 f3;
    ff1 ff2 ff3;
    fff1 fff2 fff3];
Wronskian = det(W) % If the determinant is 0, the set is linearly dependent
% If the determinant is not 0, the set of functions is linearly independen
a = simple(det(W));
if (a==0)
    display('The set of functions is linearly dependent.')
else
    display('The set of functions is linearly independent.')
end