# Demo: slide along a changing sine wave, and jump to its changes

*Script `DemoScripts/script_demo_Templates_slidingWindow.m`. Menu option 7 of `script_demo_Templates`. The template's example of a **continuous animation that a reader can still jump into**: panel 2 plays smoothly at every speed, can be zoomed, and the moments worth jumping to are marks on the progress bar. The signal is in volts: that unit belongs to this example.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_slidingWindow
```
To open it at the animation, panel 2:
```
demoStartPanel = 2; script_demo_Templates_slidingWindow
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 3 | The whole signal, 24 s long, with its 4 changes (thin purple lines) and the window's size (shaded) | Each change alters both the amplitude and the frequency; the y axis stays -2 V to 2 V throughout |
| 2 of 3 (91 steps) | A window 6 s wide slides along the signal; the time axis moves and the changes pass through the view | The progress bar shows no dot per step, just a smooth bar, and a **blue tick for each change**. Click a tick: the window jumps to put that change in the middle, paused. Press Play to go on from there. The narration names the change in view, with its values before and after. The small minus and plus at the plot's top right corner zoom out and in, and the zoom stays while the window slides |
| 3 of 3 | The amplitude (left axis, wide blue) and frequency (right axis, narrow orange) of each segment over time | They hold steady between changes; the summary |

## The idea

A continuous animation has no natural "steps". Here the panel has a step for every 0.2 s of signal, so play, pause, speed and the step buttons work as in every other demo, and a second function moves the window through the moments between one step and the next while it plays. A few steps matter more than the rest, here the ones that put a change in the middle of the window. The panel's fields say all this:

```
% the step that puts each change at the middle of the window
[~, changeFrames] = min(abs(windowStarts - (changeTimes - windowWidth/2)), [], 1);
panel.Nsteps = numel(windowStarts);   % one step per 0.2 s of signal
panel.Seconds = 0.1;                  % from one step to the next, at 1.0x
panel.Marks = changeFrames;           % ticks on the progress bar; a click near one lands on it
panel.FrameFcn = @(ax, k, fraction) moveWindow(ax, k + fraction);  % the moments between step k and k+1
panel.AnimationControls = true;       % the zoom controls
```

(`moveWindow` stands for the script's own `fcn_INTERNAL_moveWindow`, which only calls `xlim`.)

A click within 8 pixels of a tick lands exactly on it, so a reader never has to aim for a single frame. The same pattern serves a simulation played in time, with its events as marks.

Three details keep the animation smooth:
- **Frames by the clock.** The navigator calls `FrameFcn` again and again with how far its clock has gone toward the next step, as fast as the frames draw. At 0.25x the window moves in smaller moves, not in the same jumps further apart.
- **Between steps, only the time axis moves.** The whole signal is drawn once per step; `FrameFcn` draws nothing.
- **No legend in the animation.** Building a legend takes about 60 ms, far longer than the rest of the drawing (about 12 ms; both measured in hidden runs). Panel 1's legend names the lines, and each change is labelled in the plot.

While playing, the navigator counts the time spent drawing toward each step's `Seconds`. In a hidden run, panels 2 and 3 took 17 s, opening the figure included, against the 12 s their `Seconds` add up to, with 240 frames drawn between the 91 steps.

The signal itself is built so that the wave never jumps. Its phase counts cycles from the start, so the frequency can change without a break. Each segment before the last holds a whole number of half-cycles, so every change falls where the wave crosses zero, and the step in amplitude makes no jump.

## The pictures

The whole signal (panel 1):

![Panel 1: a sine wave 24 s long whose amplitude and frequency change at 5, 10, 14 and 19 s (thin purple lines), with the first 6 s shaded to show the window's size](../Images/DemoExplanation_slidingWindow_wholeSignal.png)

The window at change 2, where a click on the second blue tick lands (panel 2, step 36):

![Panel 2 at step 36: the window shows 7 s to 13 s, with change 2 at 10 s in the middle; the wave changes from amplitude 1.6 V at 0.9 Hz to amplitude 0.7 V at 0.75 Hz](../Images/DemoExplanation_slidingWindow_windowAtChange2.png)

The amplitude and frequency over time (panel 3):

![Panel 3: the amplitude of each segment as a wide blue step line on the left axis, the frequency as a narrow orange step line on the right axis, with the four changes as thin purple lines](../Images/DemoExplanation_slidingWindow_amplitudeFrequency.png)

## Try this

- Give the animation no `FrameFcn` (`[]` in place of `moveWindow`), then play it at 0.25x: it now jumps from step to step.
- Change `frameStepTime` to 0.1: twice the steps (181), so the step buttons move half as far; the slide takes twice as long.
- Add a fifth change: one more entry in `changeTimes`, `segmentAmplitudes` and `segmentFrequencies` (keeping whole half-cycles per segment). A fifth tick appears on the progress bar by itself.
- Put `legend(demoAxes);` back in panel 2's drawing and watch the slide slow down.

## Where it is tested

The marks, the smooth bar and the click that lands on a mark are tested in `script_test_fcn_Templates_demoPanels` (TEST 20014), and so are the frames by the clock (20017, 20022) and the zoom controls (20020). This demo has no repo function of its own to test.
