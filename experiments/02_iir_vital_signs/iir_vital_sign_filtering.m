%% Butterworth IIR filtering of a synthetic vital-sign signal
% This replaces the mislabeled FIR implementation in the original IIR lab
% with actual Butterworth IIR filters.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 100;
[t, x] = generate_vital_sign_signal(fs, 60, 2, 42);

filterOrder = 4;
respirationCutoff = 0.5;
heartbeatCutoff = 1.0;
heartbeatBand = [1.0 1.5];

[zLow, pLow, kLow] = butter(filterOrder, respirationCutoff/(fs/2), 'low');
[sosLow, gLow] = zp2sos(zLow, pLow, kLow);

[zHigh, pHigh, kHigh] = butter(filterOrder, heartbeatCutoff/(fs/2), 'high');
[sosHigh, gHigh] = zp2sos(zHigh, pHigh, kHigh);

[zBand, pBand, kBand] = butter(filterOrder, heartbeatBand/(fs/2), 'bandpass');
[sosBand, gBand] = zp2sos(zBand, pBand, kBand);

respiration = filtfilt(sosLow, gLow, x);
highpassed = filtfilt(sosHigh, gHigh, x);
heartbeat = filtfilt(sosBand, gBand, x);

[fRaw, aRaw] = single_sided_spectrum(x, fs);
[fResp, aResp] = single_sided_spectrum(respiration, fs);
[fHeart, aHeart] = single_sided_spectrum(heartbeat, fs);

figure('Name', 'IIR vital-sign filtering');
tiledlayout(3, 2);

nexttile; plot(t, x); xlim([0 20]); grid on;
title('Raw signal - time domain'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fRaw, aRaw); xlim([0 2]); grid on;
title('Raw signal - spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile; plot(t, respiration); xlim([0 20]); grid on;
title('IIR low-pass: respiration'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fResp, aResp); xlim([0 2]); grid on;
title('Respiration spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile; plot(t, heartbeat); xlim([0 20]); grid on;
title('IIR band-pass: heartbeat'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fHeart, aHeart); xlim([0 2]); grid on;
title('Heartbeat spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

fprintf('High-pass branch retained for comparison: %d samples.\n', numel(highpassed));
