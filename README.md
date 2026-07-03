# Heart Sound (PCG) Analysis — S1/S2 Segmentation & Center-of-Gravity Feature Extraction

A desktop application for phonocardiogram (PCG / heart-sound) processing that segments the first (S1) and second (S2) heart sounds and extracts time–frequency features via a Continuous Wavelet Transform (CWT) **Center of Gravity (COG)**. Built with Embarcadero Delphi (Object Pascal) with a GUI (uses the MITOV signal-processing component library — see note).

The pipeline: load PCG → crop to a lub–dub region → Butterworth band-pass filter → DWT (Daubechies) denoising → Shannon-energy envelope → threshold-based S1/S2 segmentation → CWT → threshold → COG to locate each sound's centroid in the time–scale plane, converted to a representative time and frequency.

---

## Background

Heart sounds arise from valve closures. **S1** ("lub") ≈ closure of the mitral (M1) and tricuspid (T1) valves, roughly coincident with the ECG QRS. **S2** ("dub") ≈ closure of the aortic (A2) and pulmonary (P2) semilunar valves, near the end of the ECG T-wave.

Reference energy bands cited in the report: S1 ≈ 30–45 Hz, S2 ≈ 50–70 Hz (S2 higher-pitched than S1), S3 mostly < 30 Hz. **This needs verification** against a primary source — published PCG literature commonly quotes broader/higher ranges (S1/S2 energy extending well above 100 Hz), and the report's own conclusion #4 states 20–500 Hz, which contradicts its Chapter 1 figures. Treat the specific band edges as approximate.

---

## Method / Pipeline

```
PCG .wav  ──(convert)──►  .txt
   │
   ▼
Crop to lub–dub region  [sample low : sample high]
   │
   ▼
Butterworth BPF (HPF order 8 @ 30 Hz  +  LPF order 8 @ 330 Hz)
   │
   ▼
DWT denoising (Daubechies mother wavelet, 5 decomposition levels)
   │
   ▼
Shannon-energy envelope (0.02 s frames) → z-score normalize
   │
   ▼
Threshold on envelope  →  S1 / S2 onset & offset (segmentation)
   │
   ▼
CWT (complex Morlet, f0 = 0.849)  →  threshold  →  COG (time centroid, scale centroid)
   │
   ▼
scale → frequency;  report representative (time, frequency) per sound
```

Key equations used (from the report):
- Butterworth HPF/LPF: explicit order-8 difference equations (fixed coefficients, `gain1 = 1.3804`, `gain2 = 1504.30`).
- Average Shannon Energy envelope, then per-frame z-score normalization.
- CWT with complex Morlet, `f0 = 0.849`.
- COG (time/scale centroid) over the thresholded CWT region.

---

## Experiments

Two PhysioNet PCG recordings (normal heart sounds), sampling rate **2000 Hz**.

| | Exp 1 (A0012) | Exp 2 (A0007) |
|---|---|---|
| Source file | A0012.wav | A0007.wav |
| Total samples | 61,719 | 71,332 |
| Crop window (samples) | 3185–6903 | 3185–4380 |
| Cropped samples | 3,718 (~1.86 s) | 1,195 (~0.60 s) |
| CWT scale / translation | 100 / 100 | 100 / 100 |
| CWT a-scale / Δscale | 0.001 / 0.001 | 0.001 / 0.001 |
| CWT threshold | 1,235,295 | 549,020 |

---

## Reported Results

### Experiment 1 (A0012)
| Sound | COG (time-idx, scale-idx) | COG time | COG scale | Frequency |
|---|---|---|---|---|
| S1 | (43.30, 41.41) | 0.80 s | 41 | 20.21 Hz |
| S2 | (58.50, 20.45) | 1.10 s | 20 | 40.42 Hz |

### Experiment 2 (A0007)
| Sound | COG time | COG scale | Frequency |
|---|---|---|---|
| M1 | 0.169 s | 45 | 18.45 Hz |
| T1 | 0.24 s | 70 | 11.95 Hz |
| S2 | 0.43 s | 13 | 60.64 Hz |

---

## Application Features

- Load PCG `.wav`; convert/save to `.txt`
- Manual crop (upper/lower sample bounds) to isolate a lub–dub region
- Butterworth BPF (order-8 HPF @ 30 Hz + order-8 LPF @ 330 Hz)
- DWT denoising (Daubechies, 5 levels) with per-level visualization
- Shannon-energy envelope + threshold segmentation of S1/S2
- CWT (complex Morlet) with configurable scale/translation
- CWT thresholding + COG (time & scale centroid) → representative time/frequency per sound

---

## Repository Structure

```
.
├── src/            # Delphi source (.pas, .dfm forms)
├── data/           # PCG .txt samples
├── docs/           # Report and reference figures
└── README.md
```

---

## Author

**Windy Deftia M**  
Created in: 2019

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)

Course: Non-Stationary Signal Analysis

---

## Disclaimer

Academic signal-processing exercise. Outputs are not a clinical assessment and must not be used for diagnosis.
