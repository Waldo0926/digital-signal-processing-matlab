%% Hamming-window FIR filtering of a synthetic vital-sign signal
% A substantially higher FIR order than the original coursework is used
% because the target cutoffs are very low relative to a 100 Hz sample rate.

close all; clc;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', '..', 'functions'));

fs = 100;
[t, x] = generate_vital_sign_signal(fs, 60, 2, 42);

firOrder = 600;
respirationCutoff = 0.5;
heartbeatBand = [1.0 1.5];

bResp = fir1(firOrder, respirationCutoff/(fs/2), 'low', hamming(firOrder+1));
bHeart = fir1(firOrder, heartbeatBand/(fs/2), 'bandpass', hamming(firOrder+1));

respiration = filtfilt(bResp, 1, x);
heartbeat = filtfilt(bHeart, 1, x);

[fRaw, aRaw] = single_sided_spectrum(x, fs);
[fResp, aResp] = single_sided_spectrum(respiration, fs);
[fHeart, aHeart] = single_sided_spectrum(heartbeat, fs);

figure('Name', 'FIR vital-sign filtering');
tiledlayout(3, 2);

nexttile; plot(t, x); xlim([0 20]); grid on;
title('Raw signal - time domain'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fRaw, aRaw); xlim([0 2]); grid on;
title('Raw signal - spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile; plot(t, respiration); xlim([0 20]); grid on;
title('FIR low-pass: respiration'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fResp, aResp); xlim([0 2]); grid on;
title('Respiration spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');

nexttile; plot(t, heartbeat); xlim([0 20]); grid on;
title('FIR band-pass: heartbeat'); xlabel('Time (s)'); ylabel('Amplitude');
nexttile; plot(fHeart, aHeart); xlim([0 2]); grid on;
title('Heartbeat spectrum'); xlabel('Frequency (Hz)'); ylabel('Amplitude');
