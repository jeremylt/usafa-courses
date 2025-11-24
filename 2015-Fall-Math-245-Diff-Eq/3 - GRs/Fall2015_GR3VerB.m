%% Problem 1 ver A
clear all
close all
clc
 
syms t

A = [exp(2*t) -exp(3*t); exp(2*t) exp(3*t)]

inv(A)

det(A)

%% Problem 1 ver B
close all
clc
 
syms a

A = [3 a; -4 2]

inv(A)

INVA = simplify(inv(A))
invA = expand(inv(A))

det(A)

badb = solve(det(A)==0,a)

%% Problem 2 ver A

clear all
clc
close all

A = sym([-1 3 0; 
    1 -2 1; 
    0 1 2])

Aaug0 = [A, eye(3)]

rref(Aaug0)

inv(A)


%% Problem 2 ver B

clear all
clc
close all

A = sym([1 -3 0; 
    2 1 3; 
    0 2 1])

Aaug0 = [A, eye(3)]

rref(Aaug0)

inv(A)

%% Problem 3 ver A
clear all
close all
clc

A = [-6 5; -5 4]

syms lambda
lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)

K1 = [1;1]

Aug2 = [A-lambda(1)*eye(2), K1]
rref(Aug2)

%% Problem 3 ver B
clear all
close all
clc

A = [-1 3; -3 5]

syms lambda
lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)

K1 = [1;1]

Aug2 = [A-lambda(1)*eye(2), K1]
rref(Aug2)

%% Problem 4 ver A
clear all
close all
clc
syms lambda a b

A = [-1 2; -1 -3]

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
%% Problem 4 ver B
clear all
close all
clc
syms lambda a b

A = [-1 5; -1 -3]

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
%% Problem 5 ver A
clear all
close all
clc
format rat
% part a
syms lambda 

A = [2 2; 1 3]

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
K1 = [-2;1]

Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
K2 = [1;1]
syms c1 c2 t
Xc = c1*K1*exp(lambda(1)*t) + c2*K2*exp(lambda(2)*t)

% part b
syms a1 a2 b1 b2
Ft = [2;3]*exp(5*t) + [5;1]
%Ft = [1;2]*exp(5*t) + [1;1]
YPG = [a2;b2]*exp(5*t) + [a1;b1]

LHS = diff(YPG,t);
RHS = A*YPG + Ft;

0 == RHS-LHS

[A2,B2,A1,B1] = solve(2 - 3*a2 + 2*b2==0, 2*a1 + 2*b1 + 5==0, 3 + a2 - 2*b2 ==0, a1 + 3*b1 + 1==0, a2, b2, a1, b1) 


coeffA = [-3 2 0 0;
          0 0 2 2;
          1 -2 0 0;
          0 0 1 3]
B = [-2;-5;-3;-1]

inv(coeffA)*B

%% Problem 5 ver B
clear all
close all
clc
syms lambda a b
format rat

A = [1 2; 4 3]

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
K1 = [1/2;1]
Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
K2 = [-1;1]
syms c1 c2 t
Xc = c1*K1*exp(lambda(1)*t) + c2*K2*exp(lambda(2)*t)

%%
% part b
syms A1 B1 C1 D1 t
Ft = [3;2]*exp(6*t) + [1;5]

YPG = [A1;B1]*exp(6*t) + [C1;D1]

LHS = diff(YPG,t);
RHS = A*YPG + Ft;

0 == (RHS-LHS)
%%
[A1,B1,C1,D1] = solve(C1 + 2*D1 + 1 == 0, 3 - 5*A1 + 2*B1 == 0, 4*C1 + 3*D1 + 5 == 0, 2 + 4*A1 - 3*B1== 0, A1, B1, C1, D1) 


coeffA = [0 0 1 2;
          -5 2 0 0;
          0 0 4 3;
          4 -3 0 0]
B = [-1;-3;-5;-2]

format rat
inv(coeffA)*B





%% Problem 6 ver A
%% prob 1
clear all
close all
clc
syms lambda
format rat

A = [-5 3; -7 4] % stable spiral

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
%% prob 2
clear all
close all
clc
syms lambda
format rat

A = [4 -5; 5 -4] % center

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
%% Problem 6 ver B
%% prob 1
clear all
close all
clc
syms lambda
format rat

A = [-1 3; -3 5] % degenerate unstable

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
%% prob 2
clear all
close all
clc
syms lambda
format rat

A = [3 5; -3 5] % unstable spiral

lambda = solve(det(A-lambda*eye(2))==0)

Aug1 = [A-lambda(1)*eye(2), zeros(2,1)]
rref(Aug1)
Aug2 = [A-lambda(2)*eye(2), zeros(2,1)]
rref(Aug2)
%% Problem 7 ver A

clear all
close all
clc
syms lambda a b c1 c2 t

K1 = [1;1]
K2 = [-1;1]

X1 = K1*exp(2*t)
X2 = K2*exp(3*t)

Xc = c1*X1 + c2*X2

phi = [X1,X2]
det(phi)

F = [1;2]*exp(-t)

Umatint = inv(phi)*F

UMAT = simplify(int(Umatint,t))
Xp = phi*UMAT

Xg = Xc + Xp
%% Problem 7 ver B

clear all
close all
clc
syms lambda a b c1 c2 t

K1 = [1;1]
K2 = [-1;1]

X1 = K1*exp(2*t)
X2 = K2*exp(4*t)

Xc = c1*X1 + c2*X2

phi = [X1,X2]
det(phi)

F = [2;1]*exp(-t)

Umatint = inv(phi)*F

UMAT = simplify(int(Umatint,t))
Xp = phi*UMAT

Xg = Xc + Xp