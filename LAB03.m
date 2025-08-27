clc;
clear all;
close all;

v=[1 5 7 10 15 18];
p=[0.02 0.5 0.98 2 4.5 6.48];

A11=length(v);
A12=sum(v);
A21=sum(v);
A22=sum(v.^2);

B1=sum(p);
B2=sum(p.*v);

A=[A11,A12;A21,A22];
B=[B1;B2];

D=inv(A)*B;
R=exp(D(1))
N=D(2)