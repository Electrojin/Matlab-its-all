clc; clear all; close all;

Fs = 5e3; % Sampling frequency
Fc = 1e3; % Cut-off frequency
M = 50;   % Filter order

% Normalized cut-off frequency
wn = 2 * Fc / Fs;

% Window functions and their properties from the table
windows = {@rectwin, @hamming, @hann, @blackman};
window_names = {'Rectangular', 'Hamming', 'Hanning', 'Blackman'};
stopband_attenuations = [21, 53, 44, 75]; % From table
transition_widths = [0.9/M, 3.3/M, 3.1/M, 5.5/M]; % From table
passband_ripples = [0.7416, 0.0194, 0.0546, 0.0017]; % From table

figure(1);
for i = 1:length(windows)
    window = windows{i}(M + 1); % Create the window
    a = fir1(M, wn, 'high', window); % Design the highpass filter

    N = 512; % Number of points for frequency response
    [h, f] = freqz(a, 1, N, Fs);

    subplot(2, 2, i);
    plot(f, 20 * log10(abs(h)), 'linewidth', 2);
    xlabel("Frequency (Hz)");
    ylabel("Magnitude (dB)");
    title(['Highpass Filter (', window_names{i}, ' Window)']);
    
    % Display relevant properties on the plot
    text(0.6*Fs, -20, ['Stopband Atten: ', num2str(stopband_attenuations(i)), ' dB']);
    text(0.6*Fs, -30, ['Passband Ripple: ', num2str(passband_ripples(i)), ' dB']);
    text(0.6*Fs, -40, ['Transition Width: ', num2str(transition_widths(i)*Fs), ' Hz']);
end

figure(2);
for i = 1:length(windows)
    window = windows{i}(M + 1); % Create the window
    a = fir1(M, wn, 'high', window); % Design the highpass filter

    N = 512; % Number of points for frequency response
    [h, f] = freqz(a, 1, N, Fs);

    subplot(2, 2, i);
    plot(f, unwrap(angle(h)) * 180 / pi, 'linewidth', 2);
    xlabel("Frequency (Hz)");
    ylabel("Phase (degrees)");
    title(['Highpass Filter (', window_names{i}, ' Window)']);
end