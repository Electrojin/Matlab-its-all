clc;clear all;close all;

% Designing a high pass filter from an analog low pass filter
% using bilinear transform

Fc1 = 200; % Cut-off frequency
Fc2 = 300;
Fs = 2000; % Sampling frequency
Ts = 1/Fs; % Sampling period

% Filter pre-warped frequency calculation
wd1 = 2*pi*Fc1; % Digital frequency
wa1 = 2/Ts*tan(wd1*Ts/2); % pre-warped frequency
wd2 = 2*pi*Fc2;
wa2 = 2/Ts*tan(wd2*Ts/2);

% analog filter coefficients H(s) = 1/(1+s)
num = [1]; % numerator coefficients 
den = [1 1]; % denominator coefficients
wo= sqrt(wa1*wa2);
w=abs(wa1-wa2);

% filter transformation from low pass to high pass
[A, B] = lp2bs(num, den, wo,w); 
[a, b] = bilinear(A, B, Fs); % Bilinear Transformation

% Frequency response
N = 512; % FFT point number
[hz, f] = freqz(a, b, N, Fs); % computing frequency response
phi = 180*unwrap(angle(hz))/pi; % Unwarping the phase angle
subplot(211)
plot(f, abs(hz), 'linewidth', 2);
ylabel("Magnitude Response");xlabel("Frequency(Hz)");
subplot(212)
plot(f, phi, 'linewidth', 2);
ylabel("Phase Response"); xlabel("Frequency(Hz)");


