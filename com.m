% PCM with 60% Duty Cycle Simulation (Improved Code)

% Parameters
fs = 1000;      % Sampling frequency (Hz)
f_signal = 10; % Signal frequency (Hz)
T = 1;          % Total time (seconds)
t = 0:1/fs:T;   % Time vector
signal = sin(2*pi*f_signal*t); % Analog signal (sine wave)

% PCM Encoding
n_bits = 3;     % Number of bits for quantization
levels = 2^n_bits; % Number of quantization levels
min_val = min(signal);
max_val = max(signal);
quantized_signal = round((signal - min_val) / (max_val - min_val) * (levels - 1)); % Quantization
binary_signal = dec2bin(quantized_signal, n_bits); % Binary encoding

% Line Coding (NRZ-L with 60% Duty Cycle)
bit_rate = fs * n_bits; % Bit rate
bit_duration = 1 / bit_rate;
duty_cycle = 0.6; % 60% duty cycle

pcm_signal = [];
pcm_time = []; % Time vector for the PCM signal
current_time = 0;

for i = 1:length(binary_signal)
    for j = 1:n_bits
        bit = str2double(binary_signal(i, j));

        high_duration = bit_duration * duty_cycle;
        low_duration = bit_duration * (1 - duty_cycle);

        if bit == 1
            pcm_signal = [pcm_signal, ones(1, round(high_duration * fs)), zeros(1, round(low_duration * fs))];
            pcm_time = [pcm_time, current_time + (0:1/fs:(high_duration - 1/fs)), current_time+high_duration + (0:1/fs:(low_duration-1/fs))];
            current_time = current_time + bit_duration;
        else
            pcm_signal = [pcm_signal, zeros(1, round(bit_duration * fs))];
            pcm_time = [pcm_time, current_time + (0:1/fs:(bit_duration-1/fs))];
            current_time = current_time + bit_duration;
        end
    end
end

% Plotting
figure;

subplot(3, 1, 1);
plot(t, signal);
title('Analog Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3, 1, 2);
stairs(t, quantized_signal); % Using stairs to better represent quantized signal
title('Quantized Signal');
xlabel('Time (s)');
ylabel('Quantization Level');

subplot(3, 1, 3);
plot(pcm_time, pcm_signal);
title('PCM Signal (NRZ-L, 60% Duty Cycle)');
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-0.5, 1.5]); % Set y-axis limits for binary signal