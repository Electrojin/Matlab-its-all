% Define the signal x(t)
f1 = 250*pi/(2*pi);
f2 = 200*pi/(2*pi);

t = linspace(-10/min([f1, f2]), 10/min([f1, f2]), 1000); % Time vector for visualization
x = 10*cos(250*pi*t + 60*pi/180) + 5*sin(200*pi*t + 75*pi/180);

% Determine an appropriate sampling frequency (at least 2*max frequency)
Fs = 2*max([f1, f2]);

% Sample the signal
n = -10:10;
ts = n/Fs;
xs = 10*cos(250*pi*ts + 60*pi/180) + 5*sin(200*pi*ts + 75*pi/180);

% Upsample by a factor of 3
upsampled_xs = upsample(xs, 3);

% Downsample by a factor of 4
downsampled_xs = downsample(upsampled_xs, 4);

% Plot the results
figure;
subplot(5,1,1);
plot(t, x);

subplot(5,1,2);
stem(ts, xs);

subplot(5,1,3);
stem(n, xs);
subplot(5,1,4);
stem(0:length(upsampled_xs)-1, upsampled_xs);
subplot(5,1,5);
stem(0:length(downsampled_xs)-1, downsampled_xs);
