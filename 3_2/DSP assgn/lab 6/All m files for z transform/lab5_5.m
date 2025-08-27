% application_fft_mod_demod.m
% DSB-SC Modulation and demodulation using FFT

clear all;
close all;

to = 0.1; % duration of the sinc function
ts = 0.001; % sampling period
fc1 = 250; % carrier frequency 1
fc2 = 750; % carrier frequency 2
fs = 1/ts; % sampling frequency
t1 = -to/2:ts:to/2; % time axis for message signals

m1 = sinc(100*t1); % message signal 1
m2 = (sinc(100*t1)).^2; % message signal 2

c1 = cos(2*pi*fc1*t1); % carrier signal 1
c2 = cos(2*pi*fc2*t1); % carrier signal 2

% Modulation
u1 = m1.*c1; % DSB-AM modulated signal 1
u2 = m2.*c2; % DSB-AM modulated signal 2
y = u1 + u2; % multiplexed modulated signal

N = 1024; % FFT bin size

M1 = fft(m1, N); % N-point DFT of message signal 1
M1 = M1/fs; % scaling
M2 = fft(m2, N); % N-point DFT of message signal 2
M2 = M2/fs; % scaling
U1 = fft(u1, N); % N-point DFT of modulated signal 1
U1 = U1/fs; % scaling
U2 = fft(u2, N); % N-point DFT of modulated signal 2
U2 = U2/fs; % scaling
Y = fft(y, N); % N-point DFT of multiplexed signal
Y = Y/fs; % scaling

% Visualizing modulated spectrum
fn = (0:1/N:1-1/N)*fs-fs/2; % Frequency axis for spectrum
figure(1)

subplot(5,1,1), plot(fn, abs(fftshift(M1)), 'LineWidth', 2); % showing message spectrum
title('Spectrum of message 1');

subplot(5,1,2), plot(fn, abs(fftshift(U1)), 'LineWidth', 2); % showing the modulated spectrum
title('Spectrum of the modulated signal-1');

subplot(5,1,3), plot(fn, abs(fftshift(M2)), 'LineWidth', 2); % showing message spectrum
title('Spectrum of the message signal-2');

subplot(5,1,4), plot(fn, abs(fftshift(U2)), 'LineWidth', 2); % showing the modulated spectrum
title('Spectrum of the modulated signal-2');

subplot(5,1,5), plot(fn, abs(fftshift(Y)), 'LineWidth', 2); % Showing the modulated spectrum
title('Spectrum of the multiplexed modulated signal');