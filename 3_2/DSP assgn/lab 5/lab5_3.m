clear all;
close all;

Fs = 5000;
Ts = 1/Fs;
n = -20:20;
x = (sinc(100*n*Ts)).^2;
M = 501;
w = linspace(-pi, pi, M);
X = zeros(1, length(w));

for i1 = 1:M
    for i2 = 1:length(x)
        X(i1) = X(i1) + x(i2) * exp(-1i * w(i1) * n(i2));
    end
end

figure;
subplot(3, 1, 1);
stem(n, x, 'filled');
xlabel('n');
ylabel('x(n)');
title('Sampled Signal x(n) = sinc^2(100nT)');
grid on;

subplot(3, 1, 2);
plot(w, abs(X));
xlabel('Frequency (rad/sample)');
ylabel('|X(w)|');
title('Magnitude Spectrum of DTFT');
grid on;

subplot(3, 1, 3);
plot(w, angle(X)*180/pi);
xlabel('Frequency (rad/sample)');
ylabel('Phase (degrees)');
title('Phase Spectrum of DTFT');
grid on;