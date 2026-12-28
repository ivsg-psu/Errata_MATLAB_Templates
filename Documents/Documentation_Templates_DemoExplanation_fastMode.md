# Demo: fast mode gives the same answer, in less time

*Script `DemoScripts/script_demo_Templates_fastMode.m`; it shows fast mode (`FigNum=-1`) of `fcn_Templates_calculatePathLength`. Menu option 2 of `script_demo_Templates`. The path is in meters: that unit belongs to this example; the function takes any unit.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_fastMode
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_Templates_fastMode
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: what `FigNum=-1` skips, and what that saves | An empty chart, ready for two bars |
| 2 of 6 | The setup: one 4-point path; each way timed over 1000 calls | The box at the top right says what is timed |
| 3 of 6 | The same answer both ways (12.0 m) | Fast mode changes the speed, not the result |
| 4 of 6 | The time per call with input checks on (a bar) | About half of this time is reading the settings and checking the inputs, not the arithmetic |
| 5 of 6 | The time per call in fast mode (a second bar) | The bar is clearly shorter, about half as tall |
| 6 of 6 | The summary: how many times faster | Use `FigNum=-1` inside loops, once the inputs are known to be good |

The times depend on the computer, so the numbers differ from run to run; the gap between the two bars is what to notice.

## The idea

Every IVSG function checks its inputs and can plot its result. Both take time. Passing `FigNum=-1` tells the function its inputs are already known to be good and that no plot is wanted, so it skips both. Inside a loop that calls a function thousands of times, that saving adds up.

```
pathXY = [0 0; 3 4; 3 8; 0 8];
totalLength = fcn_Templates_calculatePathLength(pathXY);              % checks on
totalLengthFast = fcn_Templates_calculatePathLength(pathXY, FigNum=-1); % fast mode
```

## The last panel

![The last panel of the demo: a bar for the time per call with input checks on, a shorter bar for fast mode, and the same answer both ways](../Images/DemoExplanation_fastMode_lastPanel.png)

## Try this

- Change `numRepeats` at the top of the script to 10000: the times per call settle to steadier values.
- Call the function with a wrong input (one point only) with and without `FigNum=-1`: with checks on it stops with a clear message; in fast mode it may give a wrong answer or a less clear error. That is why fast mode is only for inputs already known to be good.

## Where it is tested

`Functions/script_test_fcn_Templates_calculatePathLength.m` (its FAST mode cases).
