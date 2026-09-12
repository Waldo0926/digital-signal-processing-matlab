%% Run all Digital Signal Processing experiments
clear; close all; clc;

rootDir = fileparts(mfilename('fullpath'));
addpath(fullfile(rootDir, 'functions'));

scripts = {
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'fft_basics.m')
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'sampling_rate_comparison.m')
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'zero_padding.m')
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'signal_duration.m')
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'window_comparison.m')
    fullfile(rootDir, 'experiments', '01_fft_spectral_analysis', 'noise_analysis.m')
    fullfile(rootDir, 'experiments', '02_iir_vital_signs', 'iir_vital_sign_filtering.m')
    fullfile(rootDir, 'experiments', '02_iir_vital_signs', 'iir_order_comparison.m')
    fullfile(rootDir, 'experiments', '03_fir_vital_signs', 'fir_vital_sign_filtering.m')
    fullfile(rootDir, 'experiments', '03_fir_vital_signs', 'fir_vs_iir.m')
};

for i = 1:numel(scripts)
    fprintf('\n[%d/%d] Running %s\n', i, numel(scripts), scripts{i});
    run(scripts{i});
end

fprintf('\nAll experiments completed.\n');
