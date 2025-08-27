clc; clear all; close all;

Fs = 1e3; % Sampling frequency
f_pass1 = 150; % Lower passband frequency
f_pass2 = 250; % Upper passband frequency
transition_width = 50; % Transition width
passband_ripple = 0.05; % Passband ripple (dB)
stopband_attenuation = 50; % Stopband attenuation (dB)

% Normalized frequencies
wn1 = 2 * f_pass1 / Fs;
wn2 = 2 * f_pass2 / Fs;

% Window Selection (Based on Table):
% We need a window with at least 50 dB stopband attenuation and low passband ripple.
% Hamming window (53 dB stopband, 0.0194 dB ripple) is a suitable choice.
M = round(3.3 * Fs / transition_width); % Estimated order from table

% Design the Hamming window
window = hamming(M + 1);

% Design the bandpass filter
a = fir1(M, [wn1, wn2], 'bandpass', window);

% Frequency response
N = 512;
[h, f] = freqz(a, 1, N, Fs);

% Magnitude response
figure(3);
subplot(211);
plot(f, 20 * log10(abs(h)), 'linewidth', 2);
xlabel("Frequency (Hz)");
ylabel("Magnitude (dB)");
title('FIR Bandpass Filter (Hamming Window)');

% Phase response
subplot(212);
plot(f, unwrap(angle(h)) * 180 / pi, 'linewidth', 2);
xlabel("Frequency (Hz)");
ylabel("Phase (degrees)");

