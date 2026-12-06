%% IIR order comparison
% Shows how Butterworth order changes the respiration low-pass response.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 100;
[t, x] = generate_vital_sign_signal(fs, 60, 2, 42);
orders = [2, 4, 6, 10];
cutoffHz = 0.5;

figure('Name', 'IIR order comparison');
tiledlayout(2, 2);

for i = 1:numel(orders)
    order = orders(i);
    [z, p, k] = butter(order, cutoffHz/(fs/2), 'low');
    [sos, g] = zp2sos(z, p, k);
    y = filtfilt(sos, g, x);

    [f, amplitude] = single_sided_spectrum(y, fs);
    nexttile;
    plot(f, amplitude, 'LineWidth', 1.1);
    xlim([0 2]); grid on;
    title(sprintf('Butterworth order %d', order));
    xlabel('Frequency (Hz)'); ylabel('Amplitude');
end
