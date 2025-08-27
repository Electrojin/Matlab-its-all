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

[h,f] = freqz(num, den, 256);

figure(1)
subplot(211)
plot(f,abs(h)/max(abs(h)),'linewidth',2);
xlabel('Frequency(Hz)');ylabel('Magnitude Response');
subplot(212)
plot(f,angle(h)*180/pi,'linewidth',2);
xlabel('Frequency(Hz)');ylabel('Phase Response');
