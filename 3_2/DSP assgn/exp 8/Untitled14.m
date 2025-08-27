clc; clear all; close all;

omega0 = pi / 10; % Center frequency
omegaw = pi / 20; % Bandstop width

%% Zero Calculation
z1 = exp(1j * omega0);
z2 = exp(-1j * omega0);

%% Pole Calculation
r = 1 - omegaw / 2;
p1 = r * exp(1j * omega0);
p2 = r * exp(-1j * omega0);

%% Determine H(z)
num = poly([z1, z2]);
den = poly([p1, p2]);

%% Frequency Response Plotting (Adapted from Provided Code)
N = 512; % Number of points for frequency response
[h, w] = freqz(num, den, N); % No Fs needed for normalized frequency

figure(3);
subplot(211);
plot(w / pi, 20*log10(abs(h)), 'linewidth', 2); % Magnitude in dB
xlabel("Normalized Frequency (\omega / \pi)");
ylabel("Magnitude (dB)");
title('Bandstop Filter Magnitude Response');
subplot(212);
plot(w / pi, unwrap(angle(h)), 'linewidth', 2); % Unwrapped phase
xlabel("Normalized Frequency (\omega / \pi)");
ylabel("Angle (radians)");
title('Bandstop Filter Phase Response');

disp('Filter Coefficients:');
disp('Numerator (b):'); disp(num);
disp('Denominator (a):'); disp(den);