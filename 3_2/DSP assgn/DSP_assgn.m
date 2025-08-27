fs = 8000; % Sampling rate in Hz
Ts = 1/fs; 
D1 = 0; D2 = 5; D3 = 5;
C1 = 9; C2 = 1; C3 = 3;
% Bandpass filter specifications
Fcl = 1500 + D1 * D2 * D3; % Lower cut-off frequency
Fch = 2000 + D1 * D2 * D3; % Upper cut-off frequency
% Analog filter coefficients H(s) = 1/(1+s)
num = [1]; % Numerator coefficients
den = [1 1]; % Denominator coefficients
w1 = 2*pi*Fcl;
w2 = 2*pi*Fch;
% Pre-warped frequencies using bilinear transformation
W1 = (2/Ts)*tan(w1*Ts/2);
W2 = (2/Ts)*tan(w2*Ts/2);
% Bandpass transformation
W0 = sqrt(W1*W2);
bw = W2 - W1;
[num_bp, den_bp] = lp2bp(num, den, W0, bw);
% Convert analog filter to digital using Bilinear Transformation
[num_d, den_d] = bilinear(num_bp, den_bp, fs);
% Compute frequency response
[H, w] = freqz(num_d, den_d, 512, fs);
% Plot frequency response
figure;
plot(w, 20*log10(abs(H)), 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Frequency Response using Bilinear Transformation');
grid on;