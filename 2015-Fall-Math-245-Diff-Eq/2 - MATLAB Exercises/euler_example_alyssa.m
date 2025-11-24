% Euler's Formula
format short
x(1) = 0;
y(1) = .5;
f = @(x,y) x.^2+y.^2;
h = .000001;
change_x = 1;
iterations = change_x/h;
for n=1:iterations
    y(n+1)=y(n)+h*f(x(n),y(n));
    x(n+1)=x(n)+h;
end
display([x;y]')