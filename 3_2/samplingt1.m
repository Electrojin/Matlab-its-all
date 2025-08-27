% Task 1: Sampling and Visualization

% Define the signal x(t)
f1 = 120*pi/(2*pi); % Frequency in Hz
f2 = 100*pi/(2*pi);
f3 = 150*pi/(2*pi);

t = linspace(0, 3*max([1/f1, 1/f2, 1/f3]), 1000); % Time vector for 3 cycles
x = 10*cos(120*pi*t) + 5*sin(100*pi*t + 30*pi/180) + 4*sin(150*pi*t + 45*pi/180);

% Find the maximum frequency component
Fo = max([f1, f2, f3]);

% Sampling frequencies
Fs1 = 4*Fo;
Fs2 = 2*Fo;
Fs3 = Fo;

% Sample the signal
ts1 = 0:1/Fs1:3*max([1/f1, 1/f2, 1/f3]);
xs1 = 10*cos(120*pi*ts1) + 5*sin(100*pi*ts1 + 30*pi/180) + 4*sin(150*pi*ts1 + 45*pi/180);

ts2 = 0:1/Fs2:3*max([1/f1, 1/f2, 1/f3]);
xs2 = 10*cos(120*pi*ts2) + 5*sin(100*pi*ts2 + 30*pi/180) + 4*sin(150*pi*ts2 + 45*pi/180);

ts3 = 0:1/Fs3:3*max([1/f1, 1/f2, 1/f3]);
xs3 = 10*cos(120*pi*ts3) + 5*sin(100*pi*ts3 + 30*pi/180) + 4*sin(150*pi*ts3 + 45*pi/180);

% Plot the results
figure;
subplot(3,1,1);
plot(t, x, 'b', ts1, xs1, 'ro');
title('Sampling at Fs = 4*Fo');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Samples');

subplot(3,1,2);
plot(t, x, 'b', ts2, xs2, 'ro');
title('Sampling at Fs = 2*Fo');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Samples');

subplot(3,1,3);
plot(t, x, 'b', ts3, xs3, 'ro');
title('Sampling at Fs = Fo');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original', 'Samples');