# Digital Signal Processing in MATLAB

[![Type](https://img.shields.io/badge/Type-Coursework-2563eb?style=for-the-badge)](#)
[![Tech](https://img.shields.io/badge/Tech-MATLAB-7c3aed?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-MIT-16a34a?style=for-the-badge)](LICENSE)


**English** · [中文](README.zh-CN.md)

A cleaned and modernized collection of MATLAB experiments covering **FFT-based spectral analysis, sampling and aliasing, zero-padding, spectral leakage, window functions, Gaussian noise, FIR/IIR filtering, and synthetic vital-sign processing**.

This repository revisits Digital Signal Processing coursework completed during earlier undergraduate study. Instead of publishing the original reports, the experiments have been **rewritten into reproducible code**, corrected where necessary, and organized as a compact technical portfolio project.

## Highlights

- FFT and one-sided spectrum analysis
- Sampling-rate comparison with a concrete aliasing example
- Zero-padding vs. true frequency resolution
- Observation-duration experiments
- Rectangular, Hann, Hamming and Blackman window comparison
- Gaussian-noise effects in the frequency domain
- Corrected **Butterworth IIR** implementation for the original IIR lab
- Hamming-window **FIR** filtering
- FIR vs. IIR comparison on the same synthetic respiration/heartbeat signal

## Representative results

### Sampling rate and aliasing

![Sampling-rate comparison](figures/fft_sampling_rates.png)

The 40 Hz component aliases when sampled at 60 Hz, lies at Nyquist for 80 Hz, and is represented normally at 200 Hz.

### Window functions and spectral leakage

![Window comparison](figures/window_comparison.png)

Different windows trade main-lobe width for sidelobe suppression.

### Vital-sign filtering with IIR

![IIR vital-sign filtering](figures/vital_signal_iir.png)

A synthetic signal combines a 0.3 Hz respiration component, respiration harmonics, a 1.2 Hz heartbeat component and Gaussian noise.

### FIR vs. IIR

![FIR vs IIR](figures/fir_vs_iir.png)

The comparison illustrates a central DSP trade-off: IIR filters can achieve narrow transitions with much lower order, while FIR designs can offer linear-phase structure at the cost of more coefficients.

## Repository structure

```text
digital-signal-processing-matlab/
├── experiments/
│   ├── 01_fft_spectral_analysis/
│   ├── 02_iir_vital_signs/
│   └── 03_fir_vital_signs/
├── functions/
│   ├── generate_vital_sign_signal.m
│   └── single_sided_spectrum.m
├── figures/
├── docs/
│   └── concepts.md
├── run_all.m
├── README.md
└── README.zh-CN.md
```

## Experiments

| Area | Script | What it demonstrates |
| --- | --- | --- |
| FFT | `fft_basics.m` | FFT-length / frequency-grid behavior |
| Sampling | `sampling_rate_comparison.m` | Nyquist condition and aliasing |
| FFT | `zero_padding.m` | Spectral interpolation vs. physical resolution |
| FFT | `signal_duration.m` | Resolution improvement from longer observations |
| Windows | `window_comparison.m` | Leakage and window trade-offs |
| Noise | `noise_analysis.m` | Gaussian noise in the spectrum |
| IIR | `iir_vital_sign_filtering.m` | Butterworth filtering of respiration/heartbeat components |
| IIR | `iir_order_comparison.m` | Effect of IIR filter order |
| FIR | `fir_vital_sign_filtering.m` | Windowed FIR filtering of the same signal |
| Comparison | `fir_vs_iir.m` | FIR/IIR complexity and response comparison |

## Requirements

- MATLAB R2019b or newer is recommended.
- Signal Processing Toolbox is required for `butter`, `fir1`, `filtfilt`, and window functions.

The scripts use local `arguments` blocks in helper functions, so older MATLAB releases may require replacing those validation blocks with conventional input checks.

## Run

Clone the repository, open MATLAB in the repository root, and run:

```matlab
run_all
```

You can also run any script independently from the `experiments/` folders.

## Corrections made during the rebuild

The original coursework was useful as a learning record, but several implementation details were not suitable for a public technical portfolio. The rebuilt version therefore:

- fixes incorrect zero-padding logic,
- implements sampling-rate comparison as an actual loop over multiple sample rates,
- keeps the signal definition controlled when comparing observation durations,
- includes the Hann window explicitly in the window comparison,
- replaces the original lab's mislabeled FIR code with a real Butterworth IIR implementation,
- uses longer observations and appropriate FFT lengths for low-frequency vital-sign analysis,
- uses more realistic FIR orders for very low normalized cutoff frequencies.

## Course-context topics

The original course also covered convolution, Z-transforms, LTI systems, causality and stability. A concise conceptual summary is available in [`docs/concepts.md`](docs/concepts.md); original exam-review documents and personal coursework reports are intentionally not included.

## Notes on provenance

This is a **reconstructed portfolio version** of earlier undergraduate laboratory work. The purpose is to demonstrate DSP concepts and improved implementation practice, not to present the original submitted reports as new work.

## License

MIT License. See [`LICENSE`](LICENSE).
