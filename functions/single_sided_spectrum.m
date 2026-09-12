function [f, amplitude] = single_sided_spectrum(x, fs, nfft)
%SINGLE_SIDED_SPECTRUM Compute a normalized one-sided amplitude spectrum.
%
%   [f, amplitude] = single_sided_spectrum(x, fs)
%   [f, amplitude] = single_sided_spectrum(x, fs, nfft)
%
% The amplitude normalization uses the original signal length so that
% zero-padding changes spectral sampling density without artificially
% changing peak magnitude.

    arguments
        x (1,:) double
        fs (1,1) double {mustBePositive}
        nfft (1,1) double {mustBeInteger, mustBePositive} = 2^nextpow2(numel(x))
    end

    signalLength = numel(x);
    spectrum = fft(x, nfft) / signalLength;

    if rem(nfft, 2) == 0
        oneSided = spectrum(1:nfft/2 + 1);
        amplitude = abs(oneSided);
        if numel(amplitude) > 2
            amplitude(2:end-1) = 2 * amplitude(2:end-1);
        end
        f = (0:nfft/2) * (fs / nfft);
    else
        lastBin = (nfft + 1) / 2;
        oneSided = spectrum(1:lastBin);
        amplitude = abs(oneSided);
        if numel(amplitude) > 1
            amplitude(2:end) = 2 * amplitude(2:end);
        end
        f = (0:lastBin-1) * (fs / nfft);
    end
end
