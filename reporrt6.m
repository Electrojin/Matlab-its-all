clc;
clear all;
close all;

h=0.01;
t=0:h:4;

y(1)=2;

f=@(t,j)(117-j*20000)/10*10^-3;

for i=1:length(t)-1
    y(i+1)=y(i)+h*f(t(i),y(i));
end;
plot(t,y);