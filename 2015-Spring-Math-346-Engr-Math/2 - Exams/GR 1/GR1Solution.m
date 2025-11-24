% GR 1 Solution
clear
clc

% Version A
dx = @(t,x) [2, 1, 6; 0, 2, 5; 0, 0, 2]*[x(1); x(2); x(3)] + [exp(t); exp(2*t); t*exp(2*t)];
x0 = [1; 2; 3];

[~,x1st] = MyEuler(dx,[0,0.25],x0,1);
[~,x1] = MyImprovedEuler(dx,[0,0.25],x0,1);
[~,x2st] = MyEuler(dx,[0.25,0.5],x1(2,:),1);
[~,x2] = MyImprovedEuler(dx,[0.25,0.5],x1(2,:),1);

disp('Version A')
disp('Table 1')
disp([x0,x1st(2,:)',x1(2,:)'])
disp('Table 2')
disp([x1(2,:)',x2st(2,:)',x2(2,:)'])

% Version B
dx = @(t,x) [2, 1, 6; 0, 2, 5; 0, 0, 2]*[x(1); x(2); x(3)] + [exp(t); exp(2*t); t*exp(2*t)];
x0 = [3; 2; 1];

[~,x1st] = MyEuler(dx,[0,0.25],x0,1);
[~,x1] = MyImprovedEuler(dx,[0,0.25],x0,1);
[~,x2st] = MyEuler(dx,[0.25,0.5],x1(2,:),1);
[~,x2] = MyImprovedEuler(dx,[0.25,0.5],x1(2,:),1);

disp('Version B')
disp('Table 1')
disp([x0,x1st(2,:)',x1(2,:)'])
disp('Table 2')
disp([x1(2,:)',x2st(2,:)',x2(2,:)'])