clc;
clear all;
close all;


a=2;
b=9;
h=0.01;
x=a:h:b;
n=length(x);
f=(10*x-x.^2-8)-(10-x);
s=0;

for i=1:n

if((i==1) || (i==n))
    s=s+f(i);
else
    s=s+2*f(i);
end
end

I=(h/2)*s;
disp(I)