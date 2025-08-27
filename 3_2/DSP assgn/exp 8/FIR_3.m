clc; clear all; close all;

f_pass1 = 200; % Lower passband frequency
f_pass2 = 300; % Upper passband frequency
Fs = 2000; % Sampling frequency

%% Pre-warp Frequencies
omega_pass1 = 2 * Fs * tan(pi * f_pass1 / Fs);
omega_pass2 = 2 * Fs * tan(pi * f_pass2 / Fs);

%% Bandwidth and Center Frequency
BW = omega_pass2 - omega_pass1;
omega0 = sqrt(omega_pass1 * omega_pass2);

%% Prototype Lowpass Filter
[num_lp, den_lp] = butter(1, 1, 'low', 's'); % Analog Butterworth lowpass

%% Bandpass Transformation
[num_bp, den_bp] = lp2bp(num_lp, den_lp, omega0, BW);

%% Bilinear Transformation
[num_z, den_z] = bilinear(num_bp, den_bp, Fs);

%% Frequency Response Plotting (Adapted from Provided Code)
N = 512; % Number of points for frequency response
[h, f] = freqz(num_z, den_z, N, Fs);

figure(4);
subplot(211);
plot(f, 20*log10(abs(h)), 'linewidth', 2); % Magnitude in dB
xlabel("Frequency (Hz)");
ylabel("Magnitude (dB)");
title('Bandpass Filter Magnitude Response');
subplot(212);
plot(f, unwrap(angle(h)), 'linewidth', 2); % Unwrapped phase
xlabel("Frequency (Hz)");
ylabel("Angle (radians)");
title('Bandpass Filter Phase Response');

disp('Filter Coefficients:');
disp('Numerator (b_z):'); disp(num_z);
disp('Denominator (a_z):'); disp(den_z);