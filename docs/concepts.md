# DSP Concepts Used in This Repository

This note summarizes the ideas exercised by the code. It is intentionally a concise study reference rather than a copy of the original course notes.

## Sampling and aliasing

For a band-limited signal with highest frequency `f_max`, a sampling rate above `2 * f_max` is required to avoid aliasing under the classical Nyquist-Shannon condition. Frequencies above Nyquist fold into the observable baseband.

The sampling-rate experiment deliberately uses a 40 Hz tone:

- `fs = 60 Hz`: Nyquist is 30 Hz, so 40 Hz aliases to 20 Hz.
- `fs = 80 Hz`: 40 Hz lies exactly at Nyquist.
- `fs = 200 Hz`: all test tones are below Nyquist.

## DFT and FFT

The discrete Fourier transform maps a finite sequence from the time domain to sampled frequency-domain coefficients. The FFT is an efficient family of algorithms for computing the DFT, typically reducing arithmetic complexity from `O(N^2)` to `O(N log N)`.

## Zero-padding

Appending zeros before an FFT creates a denser set of frequency samples. It makes the plotted spectrum look smoother and can help estimate peak locations, but it does **not** increase the physical frequency resolution of the recorded signal. Resolution is fundamentally tied to the observation duration.

## Observation duration

A rough spectral-bin spacing is `Delta f = fs / N = 1 / T`, where `T` is the observation duration. Longer observations can therefore separate closer frequency components.

## Spectral leakage and windows

If an observation does not contain an integer number of cycles, energy leaks into nearby DFT bins. Window functions trade main-lobe width against sidelobe suppression:

- Rectangular: narrow main lobe, high sidelobes.
- Hann/Hamming: lower sidelobes with a wider main lobe.
- Blackman: stronger sidelobe suppression with a still wider main lobe.

## FIR and IIR filters

### FIR

Finite impulse response filters depend on a finite set of current/past input samples. Symmetric FIR coefficients can provide exact linear phase, but narrow transitions at low normalized frequencies often require many coefficients.

### IIR

Infinite impulse response filters use feedback and can achieve a sharp magnitude response with much lower order. Their phase response is generally nonlinear unless compensated or processed with a zero-phase method such as `filtfilt` for offline analysis.

## Synthetic vital-sign signal

The filtering experiments use a synthetic signal with:

- 0.3 Hz respiration fundamental,
- 0.6 Hz and 0.9 Hz respiration harmonics,
- 1.2 Hz heartbeat component,
- additive Gaussian noise.

This mirrors the structure of the original coursework while using corrected filter implementations and a longer observation interval for clearer frequency analysis.

## Z-transform, causality and stability

These were also part of the original DSP course. The Z-transform is useful for representing discrete-time systems and transfer functions. For rational LTI systems, causality and stability depend on pole locations and the region of convergence. They are documented here as course context but are not yet implemented as standalone experiments in this repository.
