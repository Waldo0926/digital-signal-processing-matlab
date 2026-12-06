%% FIR versus IIR comparison
% Compares filters targeting the 1.0-1.5 Hz heartbeat band. The IIR filter
% achieves a sharp response with a much lower order; the linear-phase FIR
% design uses many more coefficients.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 100;
[t, x] = generate_vital_sign_signal(fs, 60, 2, 42);
heartbeatBand = [1.0 1.5];

% IIR design (zero-pole-gain to second-order sections for numerical stability)
[iirZ, iirP, iirK] = butter(4, heartbeatBand/(fs/2), 'bandpass');
[iirSos, iirG] = zp2sos(iirZ, iirP, iirK);
yIir = filtfilt(iirSos, iirG, x);

% FIR design
firOrder = 600;
firB = fir1(firOrder, heartbeatBand/(fs/2), 'bandpass', hamming(firOrder+1));
yFir = filtfilt(firB, 1, x);

[fRaw, aRaw] = single_sided_spectrum(x, fs);
[fIir, aIir] = single_sided_spectrum(yIir, fs);
[fFir, aFir] = single_sided_spectrum(yFir, fs);

figure('Name', 'FIR vs IIR');
tiledlayout(2, 2);

nexttile;
plot(fRaw, aRaw, 'LineWidth', 1.0); xlim([0 2]); grid on;
title('Raw spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile;
plot(fIir, aIir, 'LineWidth', 1.0); hold on;
plot(fFir, aFir, '--', 'LineWidth', 1.0); xlim([0 2]); grid on;
legend('Butterworth IIR', 'Hamming FIR', 'Location', 'best');
title('Filtered spectra'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile;
plot(t, yIir); xlim([0 15]); grid on;
title('IIR heartbeat estimate'); xlabel('Time (s)'); ylabel('Amplitude');

nexttile;
plot(t, yFir); xlim([0 15]); grid on;
title('FIR heartbeat estimate'); xlabel('Time (s)'); ylabel('Amplitude');

fprintf('IIR structure: %d second-order sections (%d SOS coefficients + 1 gain)\n', size(iirSos, 1), numel(iirSos));
fprintf('FIR coefficient count: %d\n', numel(firB));
