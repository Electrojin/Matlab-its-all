clc; clear all; close all;

Fs = 500; % Sampling frequency
f_notch = 50; % Notch frequency
BW = 10; % Bandwidth (3 dB)

%% Zero Calculation
theta_notch = 2 * pi * (f_notch / Fs); % Angle corresponding to notch frequency
z1 = exp(1j * theta_notch);
z2 = exp(-1j * theta_notch);

%% Pole Calculation
r = 1 - (BW / Fs) * pi; % Pole radius (adjust for bandwidth)
p1 = r * exp(1j * theta_notch);
p2 = r * exp(-1j * theta_notch);

%% Pole-Zero Plot (Optional)
% zplane([z1, z2]', [p1, p2]');

%% Determine H(z)
num = poly([z1, z2]); % Numerator coefficients
den = poly([p1, p2]); % Denominator coefficients

[h, f] = freqz(num, den, 256, Fs);

figure(1);
subplot(211);
plot(f, abs(h), 'linewidth', 2);
xlabel('Frequency (Hz)'); ylabel('Magnitude Response');
title('Notch Filter Magnitude Response');
subplot(212);
plot(f, angle(h) * 180 / pi, 'linewidth', 2);
xlabel('Frequency (Hz)'); ylabel('Phase Response');
title('Notch Filter Phase Response');

%% Input Signal and Filtering
t = 0:1/Fs:1;
x = 2 * cos(60 * pi * t) + cos(100 * pi * t);
xn = x(1:length(t)); % Sampled signal

y = filter(num, den, xn); % Filter the signal

figure(2);
subplot(211);
plot(t, xn);
title('Input Signal');
xlabel('Time (s)'); ylabel('Amplitude');
subplot(212);
plot(t, y);
title('Output Signal (Notch Filtered)');
xlabel('Time (s)'); ylabel('Amplitude');