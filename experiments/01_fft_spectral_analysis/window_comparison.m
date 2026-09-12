%% Window-function comparison
% Compares rectangular, Hann, Hamming and Blackman windows using a tone
% that does not complete an integer number of cycles in the observation
% interval. The experiment highlights the sidelobe/main-lobe trade-off.

close all; clc;

fs = 200;
durationSeconds = 1.0;
t = 0:1/fs:durationSeconds - 1/fs;
x = cos(2*pi*22.35*t);

windowNames = {'Rectangular', 'Hann', 'Hamming', 'Blackman'};
windows = {
    ones(size(x)), ...
    hann(numel(x))', ...
    hamming(numel(x))', ...
    blackman(numel(x))'
};

nfft = 8192;
figure('Name', 'Window comparison');
tiledlayout(2, 2);

for i = 1:numel(windows)
    w = windows{i};
    xw = x .* w;
    coherentGain = sum(w);
    spectrum = abs(fft(xw, nfft)) / coherentGain;
    spectrum = spectrum(1:nfft/2+1);
    spectrum(2:end-1) = 2*spectrum(2:end-1);
    f = (0:nfft/2)*(fs/nfft);
    spectrumDb = 20*log10(max(spectrum, 1e-8));

    nexttile;
    plot(f, spectrumDb, 'LineWidth', 1.1);
    xlim([15 30]); ylim([-100 5]); grid on;
    title(windowNames{i});
    xlabel('Frequency (Hz)'); ylabel('Amplitude (dB)');
end
