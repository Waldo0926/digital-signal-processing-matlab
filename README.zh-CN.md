# MATLAB 数字信号处理实验

[![类型](https://img.shields.io/badge/%E7%B1%BB%E5%9E%8B-%E8%AF%BE%E7%A8%8B%E4%BD%9C%E4%B8%9A-2563eb?style=for-the-badge)](#)
[![技术](https://img.shields.io/badge/%E6%8A%80%E6%9C%AF-MATLAB-7c3aed?style=for-the-badge)](#)
[![许可证](https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF%E8%AF%81-MIT-16a34a?style=for-the-badge)](LICENSE)


[English](README.md)

这是一个经过重新整理和修正的 MATLAB 数字信号处理项目，涵盖 **FFT 频谱分析、采样与混叠、补零、频谱泄漏、窗函数、高斯白噪声、FIR/IIR 滤波，以及生命体征仿真信号处理**。

项目来源于早期本科阶段完成的《数字信号处理》课程实验。这里没有直接公开原始实验报告，而是将其中有价值的内容**重新实现为可复现的代码**，修正原实验中的问题，并按照公开 GitHub 技术项目的形式重新组织。

## 项目亮点

- FFT 与单边幅度谱分析
- 使用明确案例展示采样率与混叠现象
- 区分补零带来的频谱采样变密与真实频率分辨率
- 比较不同观察时长对频率分辨率的影响
- Rectangular、Hann、Hamming、Blackman 窗函数对比
- 高斯白噪声对频谱的影响
- 将原 IIR 实验中错误复用的 FIR 代码修正为真正的 **Butterworth IIR**
- 使用 Hamming 窗设计 **FIR** 滤波器
- 在同一呼吸/心跳仿真信号上比较 FIR 与 IIR

## 代表性结果

### 采样率与混叠

![采样率比较](figures/fft_sampling_rates.png)

测试信号中包含 40 Hz 分量：60 Hz 采样时会发生混叠，80 Hz 采样时正好位于 Nyquist 频率，200 Hz 采样时能够正常表示。

### 窗函数与频谱泄漏

![窗函数比较](figures/window_comparison.png)

不同窗函数在主瓣宽度和旁瓣抑制之间存在不同的权衡。

### IIR 生命体征滤波

![IIR生命体征滤波](figures/vital_signal_iir.png)

仿真信号由 0.3 Hz 呼吸基频、呼吸谐波、1.2 Hz 心跳分量以及高斯噪声组成。

### FIR 与 IIR 对比

![FIR与IIR](figures/fir_vs_iir.png)

该实验展示 DSP 中一个典型权衡：IIR 可以用较低阶数实现较陡的滤波特性，而 FIR 往往需要更多系数，但可以提供线性相位结构。

## 项目结构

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

## 实验内容

| 模块 | 脚本 | 主要内容 |
| --- | --- | --- |
| FFT | `fft_basics.m` | FFT 长度与频率采样网格 |
| 采样 | `sampling_rate_comparison.m` | Nyquist 条件与混叠 |
| FFT | `zero_padding.m` | 补零与真实分辨率的区别 |
| FFT | `signal_duration.m` | 观察时长对频率分辨率的影响 |
| 窗函数 | `window_comparison.m` | 频谱泄漏及不同窗函数的权衡 |
| 噪声 | `noise_analysis.m` | 高斯噪声对频谱的影响 |
| IIR | `iir_vital_sign_filtering.m` | Butterworth IIR 提取呼吸/心跳分量 |
| IIR | `iir_order_comparison.m` | IIR 阶数对滤波效果的影响 |
| FIR | `fir_vital_sign_filtering.m` | 窗函数法 FIR 生命体征滤波 |
| 对比 | `fir_vs_iir.m` | FIR/IIR 响应和复杂度比较 |

## 环境要求

- 推荐 MATLAB R2019b 或更新版本。
- 需要 Signal Processing Toolbox，用于 `butter`、`fir1`、`filtfilt` 和相关窗函数。

辅助函数使用了 MATLAB 的 `arguments` 输入验证语法。如果使用更旧版本 MATLAB，可以将其替换为传统的输入检查写法。

## 运行方法

在 MATLAB 中打开项目根目录，然后运行：

```matlab
run_all
```

也可以进入 `experiments/` 中分别运行各个实验脚本。

## 重构时修正的问题

原始课程实验具有学习记录价值，但部分实现不适合作为公开技术作品。因此本项目进行了以下修正：

- 修正原实验中错误的补零长度计算；
- 将不同采样率真正实现为循环比较，而不是只修改单个变量；
- 比较观察时长时保持测试信号定义一致；
- 在窗函数实验中明确加入 Hann 窗；
- 将原 IIR 实验中实际使用的 FIR 代码替换为真正的 Butterworth IIR；
- 使用更长的观察时间和更合适的 FFT 长度处理低频生命体征；
- 针对非常低的归一化截止频率，使用更合理的 FIR 阶数。

## 课程知识背景

原课程还学习了卷积、Z 变换、LTI 系统、因果性和稳定性等知识。项目在 [`docs/concepts.md`](docs/concepts.md) 中保留了一份重新整理的简明说明；原始考试复习文件、实验报告和个人信息不会上传到公开仓库。

## 项目来源说明

本仓库是对早期本科实验的**重新实现与作品集化整理**。目标是展示数字信号处理基础和后续代码改进过程，而不是把原始作业报告包装成新的项目成果。

## 许可证

MIT License，详见 [`LICENSE`](LICENSE)。
