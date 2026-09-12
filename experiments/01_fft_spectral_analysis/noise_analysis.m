%% Gaussian-noise experiment
% Compares a clean multitone signal with the same signal after adding
% white Gaussian noise.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

rng(42, 'twister');
fs = 200;
durationSeconds = 5;
t = 0:1/fs:durationSeconds - 1/fs;

clean = 2*cos(2*pi*2*t) + 5*cos(2*pi*22.5*t) + 12*cos(2*pi*40*t);
noisy = clean + randn(size(t));

[f1, a1] = single_sided_spectrum(clean, fs);
[f2, a2] = single_sided_spectrum(noisy, fs);

figure('Name', 'Noise analysis');
tiledlayout(2, 1);
nexttile;
plot(f1, a1, 'LineWidth', 1.1); xlim([0 60]); grid on;
title('Clean signal'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile;
plot(f2, a2, 'LineWidth', 1.1); xlim([0 60]); grid on;
title('Signal + Gaussian noise'); xlabel('Frequency (Hz)'); ylabel('Amplitude');
