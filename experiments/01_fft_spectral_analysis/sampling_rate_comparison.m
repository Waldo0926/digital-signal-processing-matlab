%% Sampling-rate comparison and aliasing
% The analog-style test signal contains 2 Hz, 22.5 Hz and 40 Hz tones.
% Sampling at 60 Hz aliases the 40 Hz component to 20 Hz. At 80 Hz, the
% 40 Hz tone lies exactly at Nyquist. At 200 Hz all components are below
% Nyquist and can be represented without aliasing.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

samplingRates = [60, 80, 200];
durationSeconds = 10;

figure('Name', 'Sampling rate comparison');
tiledlayout(numel(samplingRates), 1);

for i = 1:numel(samplingRates)
    fs = samplingRates(i);
    t = 0:1/fs:durationSeconds - 1/fs;
    x = 2*cos(2*pi*2*t) + 12*cos(2*pi*40*t) + 5*cos(2*pi*22.5*t);

    [f, amplitude] = single_sided_spectrum(x, fs);

    nexttile;
    plot(f, amplitude, 'LineWidth', 1.1);
    xlim([0 fs/2]);
    grid on;
    title(sprintf('Sampling rate = %d Hz, Nyquist = %.1f Hz', fs, fs/2));
    xlabel('Frequency (Hz)');
    ylabel('Amplitude');
end
