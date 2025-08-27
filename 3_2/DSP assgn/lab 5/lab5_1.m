% i) show the reconstructed signal from its samples for m = 0.5, 1 and 3.

m_values = [0.5, 1, 3];
figure(5);
for i = 1:length(m_values)
    m = m_values(i);
    [k, c] = dtfs_analysis(m, n, x)
    t_remax = T/2;
    t_re = -t_remax:dt:t_remax;
    n_re = t_re/dt;
    x_re = dtfs_reconstruction(c, k, n_re, N);
    subplot(3, 1, i);
    plot(t_re, real(x_re), 'Linewidth', 2);
    title(['Reconstructed Signal for m = ', num2str(m)]);
    xlabel('Time (seconds)');
    ylabel('x(t)');
end

% ii) Show the spectrum for m = 1 and 3. What do you observe?

m_values_spectrum = [1, 3];
figure(6);
for i = 1:length(m_values_spectrum)
    m = m_values_spectrum(i);
    [k, c] = dtfs_analysis(m, n, x);
    subplot(2, 2, 2*i-1);
    stem(k, abs(c), 'Linewidth', 2);
    title(['|Ck| for m = ', num2str(m)]);
    xlabel('k');
    ylabel('|Ck|');
    subplot(2, 2, 2*i);
    stem(k, angle(c)*180/pi, 'Linewidth', 2);
    title(['Angle Ck for m = ', num2str(m)]);
    xlabel('k');
    ylabel('Angle (degrees)');
end

% iii) Show the reconstructed signal from its samples for tremax = T and 3T. What difference do you observe in each case?
tremax_values = [T, 3*T];
figure(7);
for i = 1:length(tremax_values)
    t_remax = tremax_values(i);
    t_re = -t_remax:dt:t_remax;
    n_re = t_re/dt;
    m = 1; % or any m value
    [k,c] = dtfs_analysis(m,n,x);
    x_re = dtfs_reconstruction(c, k, n_re, N);
    subplot(2, 1, i);
    plot(t_re, real(x_re), 'Linewidth', 2);
    title(['Reconstructed Signal for t_remax = ', num2str(t_remax/T), 'T']);
    xlabel('Time (seconds)');
    ylabel('x(t)');
end