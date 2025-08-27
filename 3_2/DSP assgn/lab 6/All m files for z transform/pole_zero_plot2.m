clc;
clear all;
close all;


%Pole-zero plot using the poles and zeros

b = [1 1.16180 1]; % numerator
a = [1 -1.5161 0.878]; % denominator
% finding zeros and poles using roots
z = roots(b); % zeros
p = roots(a); % poles

zplane(z,p);