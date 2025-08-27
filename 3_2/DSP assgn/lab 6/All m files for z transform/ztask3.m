clc;        % Clear the command window
clear all;  % Clear all variables from the workspace
close all;  % Close all open figures

num = [2 16 44 56 32];      % Define the numerator coefficients of the transfer function
den = [3 3 -15 18 -12];    % Define the denominator coefficients of the transfer function

[r, p, k] = residuez(num, den); % Calculate the partial fraction expansion

zplane(num, den); % Generate and plot the pole-zero plot

freqz(num, den); % Generate and plot the frequency response