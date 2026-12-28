# Demo: smooth a noisy signal with a moving average

*Script `DemoScripts/script_demo_Templates_smoothSignal.m`; it shows a moving average (MATLAB's `movmean`). Menu option 5 of `script_demo_Templates`. The template's example of a panel with many steps: panel 5 is an animation. The signal is in volts: that unit belongs to this example; `movmean` takes any unit.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_smoothSignal
```
To open it at the animation, panel 5:
```
demoStartPanel = 5; script_demo_Templates_smoothSignal
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal: recover a signal from noisy measurements | An empty plot of signal against time |
| 2 of 7 | The setup: the true signal, sin(t), every 0.1 s (a wide light gray line) | 101 samples, from t = 0 s to 10 s |
| 3 of 7 | The measurements: the true value plus random noise (dots) | The same noise every run: the demo uses its own random stream |
| 4 of 7 | One window of 7 points around t = 2 s (shaded) and its average (a star) | The average is close to the true value, much closer than most single dots |
| 5 of 7 (21 steps) | The window sliding along the signal, the moving average drawn behind it | An animation: each step moves the window 5 samples; the step buttons go frame by frame |
| 6 of 7 | The RMS error of the measurements and of the moving average (a box) | The error drops from 0.30 V to 0.11 V |
| 7 of 7 | The summary | A wider window smooths more, but also flattens the peaks |

## The idea

Noise moves each measurement up or down at random; the true signal changes slowly. Averaging neighbouring points cancels much of the noise while keeping the slow change. Doing it with the window centered on every point in turn gives the moving average.

```
measuredSignal = sin(timeValues) + 0.3*randn(noiseStream, size(timeValues));
smoothedSignal = movmean(measuredSignal, 7);
smoothedError = sqrt(mean((smoothedSignal - sin(timeValues)).^2));
```

## The last panel

![The last panel of the demo: the true signal as a wide gray line, the noisy measurements as dots, the moving average in red, and the RMS errors before and after smoothing](../Images/DemoExplanation_smoothSignal_lastPanel.png)

## Try this

- Change `windowSize` to 21: the curve gets smoother, and its peaks fall below 1 V.
- Change `frameStride` to 1: the animation steps one sample at a time (101 frames); use the faster button to watch it.

## Where it is tested

This demo shows MATLAB's own `movmean`; it has no repo function of its own to test.
