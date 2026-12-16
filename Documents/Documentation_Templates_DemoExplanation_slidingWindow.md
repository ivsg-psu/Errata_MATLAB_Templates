# Demo: slide along a changing sine wave, and jump to its changes

*Script `DemoScripts/script_demo_Templates_slidingWindow.m`. Menu option 7 of `script_demo_Templates`. The template's example of a **continuous animation that a reader can still jump into**: panel 2 plays smoothly, one step per frame, and the moments worth jumping to are marks on the progress bar.*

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
| 1 of 3 | The whole signal, 24 s long, with its 4 changes (dashed) and the window's size (shaded) | Each change alters both the amplitude and the frequency; the y axis stays -2 to 2 throughout |
| 2 of 3 (181 steps) | A window 6 s wide slides along the signal; the time axis moves and the changes pass through the view | The progress bar shows no dot per step, just a smooth bar, and a **blue tick for each change**. Click a tick: the window jumps to put that change in the middle, paused. Press Play to go on from there. The narration names the change in view, with its values before and after |
| 3 of 3 | The amplitude (left axis, solid) and frequency (right axis, dashed) of each segment over time | They hold steady between changes; the summary |

## The idea

A continuous animation has no natural "steps": the frames are just small moves in time. The navigator still treats each frame as a step, so play, pause, speed and the step buttons work as in every other demo. A few frames matter more than the rest, here the frames that put a change in the middle of the window. The panel lists them in its `Marks` field:

```
% the frame that puts each change at the middle of the window
[~, changeFrames] = min(abs(windowStarts - (changeTimes - windowWidth/2)), [], 1);
panel.Nsteps = numel(windowStarts);   % one step per frame
panel.Seconds = 0.05;                 % 20 frames a second at 1.0x
panel.Marks = changeFrames;           % ticks on the progress bar; a click near one lands on it
```

A click within 8 pixels of a tick lands exactly on it, so a reader never has to aim for a single frame. The same pattern serves a simulation played in time, with its events as marks.

Two details keep the animation smooth:
- **No legend in the animation's frames.** Building a legend takes about 60 ms, far longer than the rest of a frame (about 10 ms to draw; both measured in a hidden run). Panel 1's legend names the lines, and each change is labelled in the plot.
- **Only the samples in view are drawn** in each frame.

While playing, the navigator counts the time spent drawing toward each step's `Seconds`. So the animation keeps its pace as long as a frame draws faster than `Seconds`: 181 frames at 0.05 s, 9.05 s of playing, took 11 s in a hidden run.

The signal itself is built so that the wave never jumps. Its phase counts cycles from the start, so the frequency can change without a break. Each segment before the last holds a whole number of half-cycles, so every change falls where the wave crosses zero, and the step in amplitude makes no jump.

## The pictures

The whole signal (panel 1):

![Panel 1: a sine wave 24 s long whose amplitude and frequency change at 5, 10, 14 and 19 s (dashed orange lines), with the first 6 s shaded to show the window's size](../Images/DemoExplanation_slidingWindow_wholeSignal.png)

The window at change 2, where a click on the second blue tick lands (panel 2, step 71):

![Panel 2 at step 71: the window shows 7 s to 13 s, with change 2 at 10 s in the middle; the wave changes from amplitude 1.6 at 0.9 Hz to amplitude 0.7 at 0.75 Hz](../Images/DemoExplanation_slidingWindow_windowAtChange2.png)

The amplitude and frequency over time (panel 3):

![Panel 3: the amplitude of each segment as a solid blue step line on the left axis, the frequency as a dashed orange step line on the right axis, with the four changes dashed](../Images/DemoExplanation_slidingWindow_amplitudeFrequency.png)

## Try this

- Change `frameStepTime` to 0.05: twice the frames (361), each moving half as far; the slide is smoother and takes twice as long.
- Add a fifth change: one more entry in `changeTimes`, `segmentAmplitudes` and `segmentFrequencies` (keeping whole half-cycles per segment). A fifth tick appears on the progress bar by itself.
- Put `legend(demoAxes);` back in panel 2's drawing and watch the slide slow down.

## Where it is tested

The marks, the smooth bar and the click that lands on a mark are tested in `script_test_fcn_Templates_demoPanels` (TEST 20014). This demo has no repo function of its own to test.
