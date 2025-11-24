% Spring 2015 Math 346 Project 2 Solution
% Capt Thompson

% -------------------- Part 2.2 --------------------


% Set-up
clear;
clc;
close all hidden;

% Build matrix
lmax = 21;
mmax = 51;
nmax = 2009;
U1 = zeros(nmax,lmax,mmax);

% Initial tempature
x = linspace(0,2,mmax);
y = linspace(0,5,lmax);
[X,Y] = meshgrid(x,y);
U1(1,:,:) = X.*Y.*(X-2).*(Y-5);

% Set up for loop
h = x(2);
k = 0.999*h^2/(4*9);

% Iterate heat equation
for n = 2 : nmax,% Steps in time
    U1(n,2:end-1,2:end-1) = 9*k/h^2*(U1(n-1,1:end-2,2:end-1)+U1(n-1,3:end,2:end-1)+U1(n-1,2:end-1,1:end-2)+U1(n-1,2:end-1,3:end)-4*U1(n-1,2:end-1,2:end-1))+U1(n-1,2:end-1,2:end-1);
end

% Initial Temperature
a(:,:) = U1(1,:,:);
mina = min(min(a));
maxa = max(max(a));

% Steady State Temperature
z1(:,:) = U1(end,:,:);

% Plot Results
% Initial Temperature
surfc(X,Y,a);
axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
title('2D Heat Equation - Neumann Boundary Conditions - Initial Temperature');
xlabel('x'); ylabel('y');

% Steady State Temperature
figure(2);
surfc(X,Y,z1);
axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
title('2D Heat Equation - Neumann Boundary Conditions - Steady State Temperature');
xlabel('x'); ylabel('y');


% -------------------- Part 2.4 --------------------


% Set-up

% Build matrix
U2 = zeros(nmax,lmax,mmax);

% Initial tempature
U2(1,:,:) = X.*Y.*(X-2).*(Y-5);

% Iterate heat equation
for n = 2 : nmax,% Steps in time
    % Interior
    U2(n,2:end-1,2:end-1) = 9*k/h^2*(U2(n-1,1:end-2,2:end-1)+U2(n-1,3:end,2:end-1)+U2(n-1,2:end-1,1:end-2)+U2(n-1,2:end-1,3:end)-4*U2(n-1,2:end-1,2:end-1))+U2(n-1,2:end-1,2:end-1);
    
    % Bottom
    U2(n,2:end-1,1) = 9*k/h^2*(U2(n-1,1:end-2,1)+U2(n-1,3:end,1)+U2(n-1,2:end-1,end-1)+U2(n-1,2:end-1,2)-4*U2(n-1,2:end-1,1))+U2(n-1,2:end-1,1);
    
    % Left
    U2(n,1,2:end-1) = 9*k/h^2*(U2(n-1,end-1,2:end-1)+U2(n-1,2,2:end-1)+U2(n-1,1,1:end-2)+U2(n-1,1,3:end)-4*U2(n-1,1,2:end-1))+U2(n-1,1,2:end-1);
    
    % Top
    U2(n,2:end-1,end) = U2(n,2:end-1,1);
    
    % Right
    U2(n,end,2:end-1) = U2(n,1,2:end-1);
    
    % Corners
    U2(n,1,1) = 9*k/h^2*(U2(n-1,end,1)+U2(n-1,2,1)+U2(n-1,1,end)+U2(n-1,1,2)-4*U2(n-1,1,1))+U2(n-1,1,1);
    U2(n,1,end) = U2(n,1,1);
    U2(n,end,1) = U2(n,1,1);
    U2(n,end,end) = U2(n,1,1);
end

% Steady State Temperature
z2(:,:) = U2(end,:,:);

% Plot Results
% Initial Temperature
figure(3);
surfc(X,Y,a);
axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
title('2D Heat Equation - Periodic Boundary Conditions - Initial Temperature');
xlabel('x'); ylabel('y');

% Steady State Temperature
figure(4);
surfc(X,Y,z2);
axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
title('2D Heat Equation - Periodic Boundary Conditions - Steady State Temperature');
xlabel('x'); ylabel('y');


% -------------------- Part 2.6 --------------------


% Set-up
R = 5/(2*pi);
r = 1/pi;

u = linspace(0,2*pi,mmax);
v = linspace(0,2*pi,lmax);
[U,V] = meshgrid(u,v);

Xt = (R + r*cos(V)).*cos(U); 
Yt = (R + r*cos(V)).*sin(U);
Zt = r*sin(V);

% Plot Results
% Initial Temperature
figure(5);
surf(Xt,Yt,Zt,a);
axis equal; caxis([mina,maxa]); colorbar;
title('2D Heat Equation - Periodic Boundary Conditions - Initial Temperature');
xlabel('x'); ylabel('y');

% Steady State Temperature
figure(6);
surf(Xt,Yt,Zt,z2);
axis equal; caxis([mina,maxa]); colorbar;
title('2D Heat Equation - Periodic Boundary Conditions - Steady State Temperature');
xlabel('x'); ylabel('y');


% -------------------- Animation --------------------


% Ask to annimate
askani = input('View animated solutions? (y/n) ','s');
while (~strcmp(askani,'y') && ~strcmp(askani,'n')),
    askani = input('View animated solutions? (y/n) ','s');
end

if askani == 'n',
    % -------------------- Clean-up --------------------
    
    % Ask to clear-up
    askclean = input('Clean-up all plots and data? (y/n) ','s');
    while (~strcmp(askani,'y') && ~strcmp(askani,'n')),
        askclean = input('Clean-up all plots and data? (y/n) ','s');
    end
    
    if askclean == 'y',
        clear;
        clc;
        close all hidden;
    end
    return
end

% Set up animation
reruns = 1;
fps = 100;
nframes = floor(nmax/10);

% Animated Plot 1
figure(7)
Frames1 = moviein(nframes);
for n = 1 : nframes,
    % Get the next graph
    temp(:,:) = U1(10*(n-1)+1,:,:);
    surfc(X,Y,temp);
    axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
    title('2D Heat Equation - Neumann Boundary Conditions');
    xlabel('x'); ylabel('y');
    
    % Add to the movie
    Frames1(:,n) = getframe;
end

movie(Frames1,reruns,fps);

% Animated Plot 2
Frames2 = moviein(nframes);
for n = 1 : nframes,
    % Get the next graph
    temp(:,:) = U2(10*(n-1)+1,:,:);
    surfc(X,Y,temp);
    axis([x(1),x(end),y(1),y(end),mina,maxa,mina,maxa]); colorbar;
    title('2D Heat Equation - Periodic Boundary Conditions');
    xlabel('x'); ylabel('y');
    
    % Add to the movie
    Frames2(:,n) = getframe;
end

movie(Frames2,reruns,fps);

% Animated Plot 3
Frames3 = moviein(nframes);
for n = 1 : nframes,
    % Get the next graph
    temp(:,:) = U2(10*(n-1)+1,:,:);
    surf(Xt,Yt,Zt,temp);
    axis equal; caxis([mina,maxa]); colorbar;
    title('2D Heat Equation - Periodic Boundary Conditions');
    xlabel('x'); ylabel('y');
    
    % Add to the movie
    Frames3(:,n) = getframe;
end

movie(Frames3,reruns,fps);
close(gcf);

% -------------------- Clean-up --------------------

% Ask to clean-up
askclean = input('Clean-up all plots and data? (y/n) ','s');
while (~strcmp(askani,'y') && ~strcmp(askani,'n')),
    askclean = input('Clean-up all plots and data? (y/n) ','s');
end

if askclean == 'y',
    clear;
    clc;
    close all hidden;
end