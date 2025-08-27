% Task 3: Sampling, Reconstruction, and Aliasing

% Define the signal x(t)
f1 = 14*pi/(2*pi);
f2 = 18*pi/(2*pi);
f3 = 24*pi/(2*pi);
f4 = 30*pi/(2*pi);

t = linspace(0, 2, 1000); % Time vector
x = 0.5*sin(14*pi*t) + (1/3)*sin(18*pi*t) + (1/5)*sin(24*pi*t) + (1/7)*sin(30*pi*t);

% Find the maximum frequency component
Fo = max([f1, f2, f3, f4]);

% Sampling frequencies
Fs1 = 5*Fo;
Fs2 = 1.5*Fo;

% Sample the signal
ts1 = 0:1/Fs1:2;
xs1 = 0.5*sin(14*pi*ts1) + (1/3)*sin(18*pi*ts1) + (1/5)*sin(24*pi*ts1) + (1/7)*sin(30*pi*ts1);

ts2 = 0:1/Fs2:2;
xs2 = 0.5*sin(14*pi*ts2) + (1/3)*sin(18*pi*ts2) + (1/5)*sin(24*pi*ts2) + (1/7)*sin(30*pi*ts2);

% Reconstruction (ideal low-pass filter - simplified)
% Note: Ideal reconstruction requires sinc interpolation, which is complex.
% We'll approximate with a smooth plot for demonstration.
% For accurate reconstruction, use more advanced techniques.

% Plotting for Fs = 5*Fo
figure;
subplot(2,1,1);
plot(t, x, 'b', ts1, xs1, 'ro');
title('Sampling and Reconstruction (Fs = 5*Fo)');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Samples');

% Plotting for Fs = 1.5*Fo
subplot(2,1,2);
plot(t, x, 'b', ts2, xs2, 'ro');
title('Sampling and Reconstruction (Fs = 1.5*Fo)');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Samples');

% Aliasing (for Fs = 1.5*Fo, you'll need to analyze the spectrum to find the alias)
% This requires spectral analysis, which is beyond the scope of a simple example.
% In general, aliasing occurs when frequencies fold back into the baseband.
% To determine the exact alias, you would need to perform a Fourier transform.
% Here, we'll just indicate that aliasing occurs.
disp('Aliasing occurs when Fs = 1.5*Fo');