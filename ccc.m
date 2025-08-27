clc;
close all;
clear all;
x1=0:0.1:2*pi
x2=0:0.1:4*pi
y1=sin(x1)
y2=cos(x2)
subplot(1,2,1)
plot(x1,y1)
subplot(1,2,2)
plot(x2,y2) 