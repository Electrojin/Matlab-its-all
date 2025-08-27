clear all;
close all;

x1 = [1 1 2 3 5 8 13 1];
nx1 = 0:length(x1)-1;

x2 = [13 8 5 3 2 1 1];
nx2 = 0:length(x2)-1;

ny = min(nx1) + min(nx2) : max(nx1) + max(nx2);

[y, ny] = convolution_sum(x1, nx1, x2, nx2);

len = length(ny);

x3 = [x1, zeros(1, len-length(x1))];
x4 = [x2, zeros(1, len-length(x2))];

X = fft(x3, len);
Y = fft(x4, len);

Y = X.*Y;

y = ifft(Y);

subplot(4, 1, 1);
stem(ny, y);

subplot(4, 1, 2);
stem(ny, y);

subplot(4, 1, 3);
stem(ny, abs(Y));

subplot(4, 1, 4);
stem(ny, angle(Y)*180/pi);