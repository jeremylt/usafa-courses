%% dsolve example
dsolve('D2x + 16*x = 0','x(0)=0','x(pi/2)=0','t')
% D2y means take the second derivative of y
% Dy means take the first derivative of y
% D3y means take the third derivative of y
% Dny means take the nth derivative of y
% The quotes 'D2x+16x=0' make MATLAB interpret x as a dependent variable
% You can put initial conditions or boundary conditions after the ODE, but
% they are optional.  If you leave them out, you will get the general
% solution.
% The 't' defines t as an independent variable for the solution to the ODE
dsolve('D2x + 16*x = 0','x(0)=0','x(pi/8)=0','t') % Gives solution for the BVP with x(0)=0 and x(pi/8)=0
dsolve('D2x + 16*x = 0','x(0)=0','x(pi/2)=1','t') % Gives solution for the BVP with x(0)=0 and x(pi/2)=1
dsolve('D2x + 16*x = 0','t') % Gives the general solution