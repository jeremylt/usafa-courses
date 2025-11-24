function df = rigid(t,f)
df = zeros(2,1);
df(1) = f(1)*(1-.1*f(1)-.05*f(2));
df(2) = f(2)*(1.7-.1*f(2)-.15*f(1));