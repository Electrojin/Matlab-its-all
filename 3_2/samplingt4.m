% Task 4: Reconstruction using interp1

% Define the signal x(t)
f1 = 14*pi/(2*pi);
f2 = 18*pi/(2*pi);
f3 = 24*pi/(2*pi);
f4 = 30*pi/(2*pi);

t = linspace(0, 2, 1000); % Time vector for original signal
x = 0.5*sin(14*pi*t) + (1/3)*sin(18*pi*t) + (1/5)*sin(24*pi*t) + (1/7)*sin(30*pi*t);

% Find the maximum frequency component
Fo = max([f1, f2, f3, f4]);

% Sampling frequency
Fs = 5*Fo; % Using 5*Fo as in Task 3(i) for good reconstruction

% Sample the signal
ts = 0:1/Fs:2;
xs = 0.5*sin(14*pi*ts) + (1/3)*sin(18*pi*ts) + (1/5)*sin(24*pi*ts) + (1/7)*sin(30*pi*ts);

% Reconstruction using interp1
t_interp = linspace(0, 2, 1000); % Time vector for interpolation
x_interp = interp1(ts, xs, t_interp, 'spline'); % Using spline interpolation

% Plot the results
figure;
plot(t, x, 'b', t_interp, x_interp, 'r--');
title('Reconstruction using interp1 (Spline)');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Reconstructed (interp1)');