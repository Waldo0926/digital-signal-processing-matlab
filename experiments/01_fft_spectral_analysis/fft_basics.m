%% FFT basics
% Demonstrates how FFT length affects the frequency-grid density used to
% display a fixed 2 Hz sinusoid. Increasing NFFT does not create new
% information; it interpolates the sampled spectrum more densely.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 6;
durationSeconds = 20;
t = 0:1/fs:durationSeconds - 1/fs;
x = 2 * cos(2*pi*2*t);

fftLengths = [128, 256, 512, 1024];
figure('Name', 'FFT length comparison');
tiledlayout(2, 2);

for i = 1:numel(fftLengths)
    nfft = fftLengths(i);
    [f, amplitude] = single_sided_spectrum(x, fs, nfft);

    nexttile;
    plot(f, amplitude, 'LineWidth', 1.1);
    xlim([0 fs/2]);
    grid on;
    title(sprintf('NFFT = %d', nfft));
    xlabel('Frequency (Hz)');
    ylabel('Amplitude');
end
