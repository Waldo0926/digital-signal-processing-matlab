%% Observation-duration comparison
% Longer observation intervals provide finer true frequency resolution.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 200;
durations = [1, 5, 20];
frequencies = [22.5, 23.0];
amplitudes = [1.0, 0.8];

figure('Name', 'Signal duration comparison');
tiledlayout(numel(durations), 1);

for i = 1:numel(durations)
    durationSeconds = durations(i);
    t = 0:1/fs:durationSeconds - 1/fs;
    x = amplitudes(1)*cos(2*pi*frequencies(1)*t) + ...
        amplitudes(2)*cos(2*pi*frequencies(2)*t);

    [f, amplitude] = single_sided_spectrum(x, fs);

    nexttile;
    plot(f, amplitude, 'LineWidth', 1.1);
    xlim([20 26]); grid on;
    title(sprintf('Duration = %g s (nominal resolution %.3f Hz)', ...
        durationSeconds, 1/durationSeconds));
    xlabel('Frequency (Hz)'); ylabel('Amplitude');
end
