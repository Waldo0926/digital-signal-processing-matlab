function [t, signal, components] = generate_vital_sign_signal(fs, durationSeconds, noiseStd, randomSeed)
%GENERATE_VITAL_SIGN_SIGNAL Create a synthetic respiration/heartbeat signal.
%
% The model revisits the original coursework signal:
%   respiration fundamental: 0.3 Hz
%   respiration harmonics:    0.6 Hz and 0.9 Hz
%   heartbeat:                1.2 Hz
%
% A Gaussian noise term is added to provide a simple filtering benchmark.

    arguments
        fs (1,1) double {mustBePositive} = 100
        durationSeconds (1,1) double {mustBePositive} = 60
        noiseStd (1,1) double {mustBeNonnegative} = 2
        randomSeed (1,1) double {mustBeInteger} = 42
    end

    rng(randomSeed, 'twister');
    t = 0:1/fs:durationSeconds - 1/fs;

    components.respiration = 10 * cos(2*pi*0.3*t);
    components.respiration2 = 2.5 * cos(2*pi*0.6*t);
    components.respiration3 = 0.8 * cos(2*pi*0.9*t);
    components.heartbeat = 1.0 * cos(2*pi*1.2*t);
    components.noise = noiseStd * randn(size(t));

    signal = components.respiration + components.respiration2 + ...
        components.respiration3 + components.heartbeat + components.noise;
end
