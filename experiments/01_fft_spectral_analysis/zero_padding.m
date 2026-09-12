%% Zero-padding
% Zero-padding increases the number of FFT frequency samples but does not
% improve the true frequency resolution determined by observation length.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 200;
durationSeconds = 3.7;  % intentionally non-integer cycles for leakage

t = 0:1/fs:durationSeconds - 1/fs;
x = 2*cos(2*pi*2*t) + 5*cos(2*pi*22.5*t) + 12*cos(2*pi*40*t);

nfftOriginal = numel(x);
nfftPadded = 2^nextpow2(8 * numel(x));

[f1, a1] = single_sided_spectrum(x, fs, nfftOriginal);
[f2, a2] = single_sided_spectrum(x, fs, nfftPadded);

figure('Name', 'Zero padding');
tiledlayout(2, 1);
nexttile;
plot(f1, a1, 'LineWidth', 1.1); grid on; xlim([0 60]);
title(sprintf('No zero padding (NFFT = %d)', nfftOriginal));
xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile;
plot(f2, a2, 'LineWidth', 1.1); grid on; xlim([0 60]);
title(sprintf('Zero padded (NFFT = %d)', nfftPadded));
xlabel('Frequency (Hz)'); ylabel('Amplitude');
