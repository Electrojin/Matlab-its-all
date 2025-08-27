clc; clear all; close all;

omega0 = pi / 10; % Center frequency
omegaw = pi / 20; % Bandstop width

%% Zero Calculation
z1 = exp(1j * omega0);
z2 = exp(-1j * omega0);

%% Pole Calculation
r = 1 - omegaw / 2; % Pole radius
p1 = r * exp(1j * omega0);
p2 = r * exp(-1j * omega0);

%% Determine H(z)
num = poly([z1, z2]); % Numerator coefficients
den = poly([p1, p2]); % Denominator coefficients

[h, w] = freqz(num, den, 256);

figure(3);
plot(w / pi, abs(h), 'linewidth', 2);
xlabel('Normalized Frequency (\omega / \pi)'); ylabel('Magnitude Response');
title('Bandstop Filter Magnitude Response');

disp('Filter Coefficients:');
disp('Numerator (b):'); disp(num);
disp('Denominator (a):'); disp(den);