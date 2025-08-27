
% Applying different windows
N_fir = 50; % Filter order for FIR design
Wn = [Fcl Fch] / (fs/2); % Normalized bandpass range
f_stop_low = (1000 + D1 * D2 * D3); % Lower stopband frequency 1500Hz
f_stop_high = (2500 + C1 * C2 * C3); % Upper stopband frequency
Ws = [f_stop_low f_stop_high] / (fs/2);
fir_hamming = fir1(N_fir, Ws, 'bandpass', hamming(N_fir+1));
fir_hanning = fir1(N_fir, Ws, 'bandpass', hanning(N_fir+1));
fir_blackman = fir1(N_fir, Ws, 'bandpass', blackman(N_fir+1));
% Compute frequency responses
[H_hamming, w] = freqz(fir_hamming, 1, 512, fs);
[H_hanning, ~] = freqz(fir_hanning, 1, 512, fs);
[H_blackman, ~] = freqz(fir_blackman, 1, 512, fs);
% Plot frequency responses
figure;
plot(w, 20*log10(abs(H_hamming)), 'r', 'LineWidth', 1.5); hold on;
plot(w, 20*log10(abs(H_hanning)), 'g', 'LineWidth', 1.5);
plot(w, 20*log10(abs(H_blackman)), 'b', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Comparison of Different Windowing Techniques');
legend('Hamming', 'Hanning', 'Blackman');
grid on;