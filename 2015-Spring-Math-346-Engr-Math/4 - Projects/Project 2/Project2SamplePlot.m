% Spring 2015 Math 346 Project 2 Sample Plot
% Capt Thompson


% -------------------- Part 2.6 --------------------


% Set-up
u = linspace(0,2*pi,25);
v = linspace(0,pi,45);
[U,V] = meshgrid(u,v);

X = 9*cos(U).*sin(V); 
Y = 9*sin(U).*sin(V);
Z = 9*cos(V);

heat = U.*V;
minh = min(min(heat));
maxh = max(max(heat));

% Plot Results
figure(1);
surf(X,Y,Z,heat);
axis equal; caxis([minh,maxh]); colorbar;
title('Heat on a Sphere');
xlabel('x'); ylabel('y');