clc;
clear all;
close all;

h=0.01;
x=[0:h:2*pi];
y=(abs(log(x.^x).*sin(exp(x))).^0.5);

for i=2:length(x)-1
    dy(i-1)=(y(i+1)-y(i-1))/2*h;
end

subplot(2,1,1)
plot(x,y)

xnew=x(2:length(x)-1);
subplot(2,1,2)
plot(xnew,dy)